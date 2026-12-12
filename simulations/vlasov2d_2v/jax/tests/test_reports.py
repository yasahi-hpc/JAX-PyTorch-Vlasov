import re

import jax
import jax.numpy as jnp
import pytest

import src.vlasov2D2V as m


class TestPeakBandwidth:
    @pytest.mark.parametrize("label,peak", [
        ("NVIDIA H200 (gpu:0)", 4000.0),
        ("AMD Instinct MI250X (rocm:0)", 1600.0),
        ("Intel(R) Data Center GPU Max 1550 (sycl:0)", 1638.4),
        ("TPU v5 lite (tpu:0)", 859.0),
    ])
    def test_known_devices(self, label, peak):
        assert m.peak_bandwidth_gbs(label) == pytest.approx(peak)

    def test_unknown_device(self):
        assert m.peak_bandwidth_gbs("cpu (cpu:0)") is None


class TestPlausibilityReport:
    def test_below_peak_is_ok(self):
        line = m.plausibility_report("Triad", 400.0, "TPU v5 lite (tpu:0)")
        assert line.startswith("Plausibility (Triad): 400.00 GB/s = 46.6% ")
        assert "OK" in line and line.endswith("\n")

    def test_above_peak_is_invalid(self):
        line = m.plausibility_report("modelled", 5000.0, "NVIDIA H200 (gpu:0)")
        assert "INVALID (above the device peak)" in line

    def test_unknown_device(self):
        line = m.plausibility_report("best", 12.5, "cpu (cpu:0)")
        assert line == "Plausibility (best): 12.50 GB/s, no peak known for this device\n"


class TestTimingReport:
    def test_best_median_per_step(self):
        text = m.timing_report([0.4, 0.2, 0.3], 10)
        assert "best=0.200000 s, median=0.300000 s over 3 repeats of 10 steps (20.0000 ms/step)" in text
        assert "Device event time: n/a" in text


class TestDeviceInfo:
    def test_device_label(self):
        dev = jax.devices("cpu")[0]
        assert m.get_device_label(dev) == f"{dev.device_kind} (cpu:{dev.id})"

    def test_backend_info(self):
        line = m.backend_info(jax.devices("cpu")[0])
        assert line.startswith(f"Backend: JAX {jax.__version__}, jaxlib ")
        assert ", cpu (" in line and line.endswith("\n")


class TestCorrectnessReport:
    def test_changed_finite_is_ok(self):
        f0 = jnp.ones((4, 4))
        f1 = f0.at[0, 0].set(1.5)
        line = m.correctness_report(f0, f1)
        assert line.startswith("Correctness: OK (finite=True, max|f-f0|=5.000e-01, ")
        assert "relative mass change=3.125e-02" in line

    def test_unchanged_fails(self):
        f0 = jnp.ones((4, 4))
        assert m.correctness_report(f0, f0).startswith("Correctness: FAILED")

    def test_nonfinite_fails(self):
        f0 = jnp.ones((4, 4))
        line = m.correctness_report(f0, f0.at[1, 1].set(jnp.nan))
        assert line.startswith("Correctness: FAILED (finite=False")


def check_report(report, nrepeats, nbiter):
    assert re.search(r"Elapsed time:\s*[\d.eE+\-]+\s*\[s\]", report)
    assert f"over {nrepeats} repeats of {nbiter} steps" in report
    assert "Device event time: n/a" in report
    assert "Backend: JAX " in report
    assert re.search(r"^Plausibility \(\w+\): ", report, re.M)
    assert "Correctness: OK" in report


def test_run_vlp2d2v_repeats_and_checks(tmp_path, monkeypatch):
    monkeypatch.chdir(tmp_path)
    m.run_vlp2d2v(nx=8, ny=8, nvx=8, nvy=8, lx=4.0 * jnp.pi, ly=4.0 * jnp.pi,
                  Vx_max=5.0, Vy_max=5.0, nbiter=3, diag_steps=1000, dt=0.05,
                  out_dir=str(tmp_path / "out"), physics_mode=False, epsilon=0.001,
                  solver_type=2, dtype="float32", nrepeats=2)
    report = (tmp_path / "vlp2d_2v_float32.txt").read_text()
    check_report(report, 2, 3)
    assert "Plausibility (modelled): " in report


class TestReservedMemoryLines:
    """J1 (torch-tpu-testing.md §14.1): TPU program temporaries live in bytes_reserved."""

    def test_both_keys(self):
        text = m.reserved_memory_lines({"bytes_reserved": 416 * 2**20,
                                        "peak_bytes_reserved": 512 * 2**20})
        assert text == ("Device reserved memory         : 416.00 MiB\n"
                        "Device peak reserved memory    : 512.00 MiB\n")

    def test_missing_keys_or_cpu(self):
        assert m.reserved_memory_lines({"bytes_in_use": 1}) == ""
        assert m.reserved_memory_lines(None) == ""

    def test_parser_regexes_unaffected(self):
        # The cross-platform parsers read "Device peak memory" and the compiler's
        # "Peak memory": neither may match the new lines.
        text = m.reserved_memory_lines({"bytes_reserved": 1, "peak_bytes_reserved": 2})
        assert not re.search(r"Device peak memory\s*:", text)
        assert not re.search(r"Peak memory\s*:", text)


class TestPeakSourceLine:
    """J2c (torch-tpu-testing.md §14.2): did a run of the timed program set the process peak?"""

    MiB = 2 ** 20

    def test_run_raised_the_peak(self):
        line = m.peak_source_line({"peak_bytes_in_use": 64 * self.MiB},
                                  {"peak_bytes_in_use": 128 * self.MiB})
        assert line == ("Peak source                    : run (setup peak 64.00 MiB, "
                        "process peak 128.00 MiB)\n")

    def test_setup_kept_the_peak(self):
        # equal = nothing after the setup sample exceeded it -> the peak is not the run's
        for end in (512, 384):
            line = m.peak_source_line({"peak_bytes_in_use": 512 * self.MiB},
                                      {"peak_bytes_in_use": end * self.MiB})
            assert line.startswith("Peak source                    : setup (")

    def test_no_stats(self):
        assert m.peak_source_line(None, {"peak_bytes_in_use": 1}) == ""
        assert m.peak_source_line({"bytes_in_use": 1}, {"peak_bytes_in_use": 1}) == ""

    def test_parser_regexes_unaffected(self):
        line = m.peak_source_line({"peak_bytes_in_use": 1}, {"peak_bytes_in_use": 2})
        assert not re.search(r"Device peak memory\s*:", line)
        assert not re.search(r"Peak memory\s*:", line)

    def test_setup_memory_stats_waits_and_samples(self):
        x = jnp.ones((8, 8))
        assert m.setup_memory_stats(x) == m.get_memory_stats()   # None on CPU
