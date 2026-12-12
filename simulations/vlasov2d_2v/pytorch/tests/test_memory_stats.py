"""M-b (investigation/torch-tpu-testing.md §13.8): TorchTPU branch of get_memory_stats / memory_notes.

The TPU is faked with the counters measured by the memory probe (TPU v5e, compiled heat3d step at
256^3): memory_allocated = active_bytes + memory_reserved, memory_reserved = program HBM temp.
"""
import types

import pytest
import torch

import src.vlasov2D2V as mod

MiB = 1 << 20
ACTIVE, RESERVED = 135_495_168, 436_469_760          # 129.22 MiB tensors, 416.25 MiB program temp
RAW = ACTIVE + RESERVED
ACTIVE_PEAK = 2 * ACTIVE


@pytest.fixture
def fake_tpu(monkeypatch):
    stats = {"active_bytes.all.current": ACTIVE, "active_bytes.all.peak": ACTIVE_PEAK}
    acc = torch.accelerator
    monkeypatch.setattr(acc, "memory_allocated", lambda d=None: RAW, raising=False)
    monkeypatch.setattr(acc, "memory_reserved", lambda d=None: RESERVED, raising=False)
    monkeypatch.setattr(acc, "max_memory_allocated", lambda d=None: RAW + ACTIVE, raising=False)
    monkeypatch.setattr(acc, "max_memory_reserved", lambda d=None: RESERVED, raising=False)
    monkeypatch.setattr(acc, "memory_stats", lambda d=None: stats, raising=False)
    monkeypatch.setattr(mod, "synchronize", lambda d: None)
    monkeypatch.setattr(mod, "device_memory_capacity", lambda d: 16 * 1024 * MiB)
    return types.SimpleNamespace(type="tpu", index=0), stats


def test_tpu_allocated_is_tensor_bytes(fake_tpu):
    dev, _ = fake_tpu
    m = mod.get_memory_stats(dev)
    assert m["allocated"] == ACTIVE
    assert m["reserved"] == RESERVED
    assert m["peak_allocated"] == ACTIVE_PEAK
    assert m["raw_allocated"] == RAW
    assert m["raw_peak_allocated"] == RAW + ACTIVE


def test_tpu_fallback_without_active_bytes(fake_tpu):
    dev, stats = fake_tpu
    stats.clear()
    m = mod.get_memory_stats(dev)
    assert m["allocated"] == RAW - RESERVED == ACTIVE
    assert m["peak_allocated"] == RAW + ACTIVE - RESERVED


def test_tpu_notes_raw_lines_and_device_share(fake_tpu):
    dev, _ = fake_tpu
    before = mod.get_memory_stats(dev)
    after = mod.get_memory_stats(dev)
    text = mod.memory_notes(dev, after, before)
    assert f"TPU raw memory_allocated before: {RAW / MiB:.2f} MiB" in text
    assert f"(peak device use = {100.0 * (RAW + ACTIVE) / (16 * 1024 * MiB):.1f}%)" in text
    # the new lines must not be picked up by the parsers' regexes
    for pattern in (r"Allocated before benchmark\s*:", r"Peak allocated\s*:",
                    r"Reserved before benchmark\s*:", r"Peak reserved\s*:"):
        import re
        assert re.search(pattern, text) is None


def test_cpu_has_no_memory_block():
    assert mod.get_memory_stats(torch.device("cpu")) is None


def test_memory_pass_syncs_every_step(monkeypatch):
    """M-a: gc + peak reset before 'before', a synchronize() after every step, working set = peak - before."""
    import re
    events = []
    reads = iter([{"allocated": 2 * MiB, "peak_allocated": 2 * MiB},
                  {"allocated": 2 * MiB, "peak_allocated": 5 * MiB}])
    monkeypatch.setattr(mod, "synchronize", lambda d: events.append("sync"))
    monkeypatch.setattr(mod, "reset_peak_memory", lambda d: events.append("reset"))
    monkeypatch.setattr(mod.gc, "collect", lambda: events.append("gc"))
    monkeypatch.setattr(mod, "get_memory_stats", lambda d: (events.append("read"), next(reads))[1])
    dev = types.SimpleNamespace(type="tpu", index=0)
    r = mod.memory_pass(dev, lambda: events.append("step"), 3)
    assert r == {"steps": 3, "baseline": 2 * MiB, "working_set": 3 * MiB}
    assert events == ["sync", "gc", "reset", "read",
                      "step", "sync", "step", "sync", "step", "sync", "read"]
    text = mod.memory_pass_lines(r, MiB)
    assert "Baseline (memory pass)     : 2.00 MiB (2.00 f, f = 1.00 MiB)" in text
    assert "3.00 MiB (3.00 f, 3 synchronized steps)" in text
    assert "(Add)" in mod.memory_pass_lines(r, MiB, "Add") and "Baseline" not in mod.memory_pass_lines(r, MiB, "Add")
    for pattern in (r"Allocated before benchmark\s*:", r"Peak allocated\s*:",
                    r"Reserved before benchmark\s*:", r"Peak reserved\s*:"):
        assert re.search(pattern, text) is None


def test_memory_pass_disabled_and_cpu():
    assert mod.memory_pass(torch.device("cpu"), lambda: None, 3) is None
    assert mod.memory_pass(torch.device("cpu"), lambda: None, 0) is None
    assert mod.memory_pass_lines(None, MiB) == ""
