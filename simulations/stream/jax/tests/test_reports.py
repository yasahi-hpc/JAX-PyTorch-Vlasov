import re

import jax
import jax.numpy as jnp
import pytest

import src.stream as m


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


def test_run_stream_plausibility_and_validation(tmp_path, monkeypatch):
    monkeypatch.chdir(tmp_path)
    m.run_stream(size=1024, iterations=2, device_name="cpu", dtype_name="float32")
    report = (tmp_path / "stream_float32.txt").read_text()
    assert "Backend: JAX " in report
    for name in ["Set", "Copy", "Scale", "Add", "Triad"]:
        assert f"Plausibility ({name}): " in report
    assert re.search(r"^Validation: OK \(max \|Set-4\|=0\.000e\+00, .*\|Triad-14\|=0\.000e\+00\)$",
                     report, re.M)
    # The rate rows the parsers read are still there
    assert re.search(r"^Triad\s+[0-9.]+", report, re.M)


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
