"""J3 (investigation/torch-tpu-testing.md §14.1): the JAX memory figure compared with
PyTorch is the loop footprint (after-loop arrays + program temporaries), never the
lifetime 'Device peak memory'."""
from __future__ import annotations

import pytest

import parse_cross_platform_heat3d
import parse_cross_platform_vlp1d
import parse_cross_platform_vlp2d

PARSERS = [parse_cross_platform_heat3d, parse_cross_platform_vlp1d, parse_cross_platform_vlp2d]

BLOCK = """Memory statistics
Device memory before main loop : 128.00 MiB
Device memory after main loop  : 192.00 MiB
Device peak memory             : 640.00 MiB
{reserved}Device memory limit            : 16126.00 MiB
Host peak RSS                  : 900.00 MiB

Compiled memory analysis (per chunk, compiler-reported)
Argument size                  : 64.00 MiB
Output size                    : 64.00 MiB
Temp size                      : 320.00 MiB
Peak memory                    : 448.00 MiB
"""
TPU_RESERVED = ("Device reserved memory         : 416.25 MiB\n"
                "Device peak reserved memory    : 416.25 MiB\n")
GPU_RESERVED = ("Device reserved memory         : 0.00 MiB\n"
                "Device peak reserved memory    : 0.00 MiB\n")


@pytest.mark.parametrize("mod", PARSERS, ids=lambda m: m.__name__)
@pytest.mark.parametrize("reserved,footprint,src", [
    (TPU_RESERVED, 192.0 + 416.25, "reserved"),       # TPU: temps live in bytes_reserved
    (GPU_RESERVED, 192.0 + 320.0, "compiler_temp"),   # GPU: reserved 0 -> compiler Temp size
    ("", 192.0 + 320.0, "compiler_temp"),             # logs older than J1
])
def test_loop_footprint(tmp_path, mod, reserved, footprint, src):
    log = tmp_path / "run.txt"
    log.write_text(BLOCK.format(reserved=reserved))
    mem = mod.parse_jax_mem(log)
    assert mem["dev_peak_MiB"] == 640.0               # still parsed, for reference only
    assert mem["compiled_peak_MiB"] == 448.0          # not confused with the new lines
    assert mem["loop_footprint_MiB"] == pytest.approx(footprint)
    assert mem["loop_footprint_src"] == src
    assert mem["loop_footprint_MiB"] != mem["dev_peak_MiB"]


@pytest.mark.parametrize("mod", PARSERS, ids=lambda m: m.__name__)
def test_no_after_line(mod):
    assert mod.jax_loop_footprint({"temp_MiB": 1.0}) == (None, None)
