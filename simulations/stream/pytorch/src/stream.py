import os
# Workaround for Triton compilation on aarch64 with CC=nvc
if os.environ.get("CC") and "nvc" in os.environ["CC"]:
    os.environ["CC"] = "gcc"


import platform
import gc
import torch
import torch._dynamo as dynamo
import time
import statistics
import argparse
from pathlib import Path

def get_device(device_arg: str) -> torch.device:
    if device_arg == 'cuda' and torch.cuda.is_available():
        return torch.device('cuda')
    elif device_arg == 'xpu' and hasattr(torch, 'xpu') and torch.xpu.is_available():
        return torch.device('xpu')
    elif device_arg == 'mps' and hasattr(torch.backends, 'mps') and torch.backends.mps.is_available():
        return torch.device('mps')
    elif device_arg == 'tpu' and hasattr(torch, 'tpu') and torch.accelerator.is_available():
        return torch.device('tpu')
    return torch.device('cpu')

def tpu_device_name(idx: int) -> str:
    """TorchTPU device name, e.g. 'TPU v5e'. torch.tpu.get_device_name is
    deprecated in TorchTPU 0.2.1, so the device properties come first."""
    try:
        return str(torch.tpu.get_device_properties(idx).name)
    except Exception:
        pass
    try:
        return str(torch.tpu.get_device_name(idx))
    except Exception:
        return "TPU"

def device_file_tag(device: torch.device) -> str:
    """Device tag for output file names, without spaces: 'TPUv5e' on a TPU
    v5e whichever name TorchTPU reports ('TPU v5e' or, as JAX does,
    'TPU v5 lite'), else the device name without spaces (e.g. 'NVIDIAH200')."""
    if device.type == 'tpu':
        idx = device.index if device.index is not None else torch.accelerator.current_device_index()
        name = tpu_device_name(idx).replace(" ", "")
        if "v5lite" in name.lower() or "v5e" in name.lower():
            return "TPUv5e"
        return name
    return get_device_label(device).split(" (")[0].replace(" ", "")

def backend_info(device: torch.device) -> str:
    """Log line with the TorchTPU version and execution mode (empty off TPU):
    both change the timings, and the PyTorch version alone does not identify
    the TPU stack."""
    if device.type != 'tpu':
        return ""
    import importlib.metadata
    version = getattr(torch.tpu, '__version__', None)
    for dist in ('torch_tpu', 'torch-tpu', 'torchtpu'):
        if version is not None:
            break
        try:
            version = importlib.metadata.version(dist)
        except Exception:
            pass
    try:
        mode = torch.tpu.eager_mode
        mode = mode() if callable(mode) else mode
        mode = getattr(mode, 'name', mode)
    except Exception:
        mode = "unknown"
    env = ", ".join(f"{k}={os.environ[k]}" for k in
                    ('TORCH_TPU_DEFER_AND_FUSE', 'TORCH_TPU_LAUNCH_BLOCKING') if k in os.environ)
    return (f"Backend: TorchTPU {version or 'unknown'}, eager mode {mode}"
            + (f" ({env})" if env else "") + "\n")

def get_device_label(device: torch.device) -> str:
    if device.type == 'cuda':
        idx = device.index if device.index is not None else torch.cuda.current_device()
        return f"{torch.cuda.get_device_name(idx)} (cuda:{idx})"
    elif device.type == 'mps':
        return "Apple Silicon (mps)"
    elif device.type == 'xpu':
        return "Intel XPU (xpu)"
    elif device.type == 'tpu':
        idx = device.index if device.index is not None else torch.accelerator.current_device_index()
        return f"{tpu_device_name(idx)} (tpu:{idx})"
    else:
        cpu_name = platform.processor() or platform.machine()
        return f"{cpu_name} (cpu)"

# Helper for synchronization
def synchronize(device: torch.device):
    if device.type == 'cuda':
        torch.cuda.synchronize()
    elif device.type == 'mps':
        torch.mps.synchronize()
    elif device.type == 'xpu':
        torch.xpu.synchronize()
    elif device.type == 'tpu':
        torch.accelerator.synchronize()

def reset_peak_memory(device: torch.device):
    # Let queued work (e.g. the warm-up) finish first, so none of its
    # allocations land after the reset and count towards the timed peak
    synchronize(device)
    if device.type == 'cuda':
        torch.cuda.reset_peak_memory_stats(device)
    elif device.type == 'xpu':
        torch.xpu.reset_peak_memory_stats(device)
    elif device.type == 'tpu':
        if hasattr(torch, 'accelerator') and hasattr(torch.accelerator, 'reset_peak_memory_stats'):
            torch.accelerator.reset_peak_memory_stats(device)

def _tpu_stat(device, key):
    """One TorchTPU memory_stats() entry, or None."""
    try:
        value = torch.accelerator.memory_stats(device).get(key)
        return int(value) if isinstance(value, (int, float)) else None
    except Exception:
        return None

def get_memory_stats(device: torch.device):
    synchronize(device)

    if device.type == 'cuda':
        return {
            'allocated': torch.cuda.memory_allocated(device),
            'reserved': torch.cuda.memory_reserved(device),
            'peak_allocated': torch.cuda.max_memory_allocated(device),
            'peak_reserved': torch.cuda.max_memory_reserved(device),
        }

    elif device.type == 'xpu':
        return {
            'allocated': torch.xpu.memory_allocated(device),
            'reserved': torch.xpu.memory_reserved(device),
            'peak_allocated': torch.xpu.max_memory_allocated(device),
            'peak_reserved': torch.xpu.max_memory_reserved(device),
        }

    elif device.type == 'tpu':
        # TorchTPU's memory_allocated = live tensor bytes (active_bytes) + memory_reserved,
        # and memory_reserved is the HBM preallocated temp of the loaded XLA
        # programs, not a caching pool. 'allocated' / 'peak_allocated' are the
        # tensor bytes (the counterpart of CUDA's memory_allocated); the raw
        # counters are kept as 'raw_allocated' / 'raw_peak_allocated'.
        if hasattr(torch, 'accelerator') and hasattr(torch.accelerator, 'memory_allocated'):
            raw = torch.accelerator.memory_allocated(device)
            reserved = torch.accelerator.memory_reserved(device)
            raw_peak = torch.accelerator.max_memory_allocated(device)
            active = _tpu_stat(device, 'active_bytes.all.current')
            active_peak = _tpu_stat(device, 'active_bytes.all.peak')
            return {
                'allocated': active if active is not None else raw - reserved,
                'reserved': reserved,
                'peak_allocated': active_peak if active_peak is not None else raw_peak - reserved,
                'peak_reserved': torch.accelerator.max_memory_reserved(device),
                'raw_allocated': raw,
                'raw_peak_allocated': raw_peak,
            }

    return None

def device_memory_capacity(device: torch.device):
    """Total device memory in bytes, or None where it is not exposed."""
    try:
        if device.type == 'cuda':
            return torch.cuda.get_device_properties(device).total_memory
        if device.type == 'xpu':
            return torch.xpu.get_device_properties(device).total_memory
        if device.type == 'tpu':
            if hasattr(torch.accelerator, 'get_memory_info'):
                return int(torch.accelerator.get_memory_info(device)[1])
            idx = device.index if device.index is not None else torch.accelerator.current_device_index()
            return int(torch.tpu.get_device_properties(idx).hbm_bytes_per_device)
    except Exception:
        pass
    return None

def memory_notes(device: torch.device, mem_after, mem_before=None) -> str:
    """Lines appended to the memory statistics: the device capacity and the
    peak as a share of it, and on TPU the raw counters and their meaning."""
    out = ""
    # Share of the device: the raw peak where tensors and program temp differ (TPU)
    peak_device = mem_after.get('raw_peak_allocated', mem_after.get('peak_allocated'))
    capacity = device_memory_capacity(device)
    if capacity:
        out += f"Device memory capacity     : {format_memory(capacity)}"
        if peak_device is not None:
            out += f" (peak device use = {100.0 * peak_device / capacity:.1f}%)"
        out += "\n"
    if device.type == 'tpu' and 'raw_allocated' in mem_after:
        if mem_before is not None and 'raw_allocated' in mem_before:
            out += f"TPU raw memory_allocated before: {format_memory(mem_before['raw_allocated'])}\n"
        out += f"TPU raw max_memory_allocated   : {format_memory(mem_after['raw_peak_allocated'])}\n"
        out += ("Note (TPU)                 : allocated = live tensors (active_bytes = memory_allocated "
                "- memory_reserved, comparable with CUDA); reserved = HBM temp of the loaded XLA "
                "programs, not a caching pool; raw = tensors + program temp \n")
    return out

def memory_pass(device: torch.device, step, steps: int):
    """live bytes before, and the working set of, `steps` calls of step(),
    each followed by synchronize() so that no call runs ahead of the device
    (TorchTPU keeps ~1 f per queued step alive), after synchronize() + gc.collect().
    The same on every backend: 'allocated' / 'peak_allocated' are live tensor bytes on
    CUDA, XPU and TPU alike. None where the device has no counters or steps <= 0."""
    if steps <= 0:
        return None
    synchronize(device)
    gc.collect()
    reset_peak_memory(device)                       # synchronizes first
    before = get_memory_stats(device)
    if before is None:
        return None
    for _ in range(steps):
        step()
        synchronize(device)
    after = get_memory_stats(device)
    return {'steps': steps, 'baseline': before['allocated'],
            'working_set': after['peak_allocated'] - before['allocated']}

def memory_pass_lines(result, field_bytes: int, label: str = "") -> str:
    """'Baseline' / 'Working set' lines of the memory statistics, in bytes and as
    a multiple k of one field f (names chosen so the existing parsers' patterns
    for 'Allocated before benchmark' / 'Peak allocated' do not match them)."""
    if result is None:
        return ""
    def k(nbytes):
        return f"{nbytes / field_bytes:.2f} f" if field_bytes else "n/a"
    tag = f" ({label})" if label else ""
    out = ""
    if not label:
        out += (f"Baseline (memory pass)     : {format_memory(result['baseline'])} "
                f"({k(result['baseline'])}, f = {format_memory(field_bytes)})\n")
    out += (f"Working set (memory pass){tag:<2}: {format_memory(result['working_set'])} "
            f"({k(result['working_set'])}, {result['steps']} synchronized steps)\n")
    return out

def print_memory_summary(device: torch.device, filename: str) -> None:
    if device.type == 'cuda':
        summary = torch.cuda.memory_summary(abbreviated=False)
        with open(filename, 'w') as f:
            f.write(summary)
    elif device.type == 'tpu':
        # No memory_summary() on TorchTPU: dump the raw allocator statistics
        # behind memory_allocated/reserved and the HBM figures, so their
        # meaning can be checked
        synchronize(device)
        lines = ["TorchTPU memory statistics (torch.accelerator.memory_stats)\n"]
        try:
            for key, value in sorted(torch.accelerator.memory_stats(device).items()):
                lines.append(f"{key}: {value}\n")
        except Exception as exc:
            lines.append(f"memory_stats() failed: {exc!r}\n")
        lines.append("\nDerived\n")
        for name in ('memory_allocated', 'memory_reserved',
                     'max_memory_allocated', 'max_memory_reserved'):
            try:
                lines.append(f"{name}: {getattr(torch.accelerator, name)(device)}\n")
            except Exception as exc:
                lines.append(f"{name}: failed ({exc!r})\n")
        try:
            if hasattr(torch.accelerator, 'get_memory_info'):
                free, total = torch.accelerator.get_memory_info(device)
                lines.append(f"get_memory_info: free={free}, total={total}\n")
        except Exception as exc:
            lines.append(f"get_memory_info: failed ({exc!r})\n")
        try:
            idx = device.index if device.index is not None else torch.accelerator.current_device_index()
            props = torch.tpu.get_device_properties(idx)
            for attr in ('hbm_bytes_per_chip', 'hbm_bytes_per_device'):
                lines.append(f"{attr}: {getattr(props, attr, 'n/a')}\n")
        except Exception as exc:
            lines.append(f"get_device_properties: failed ({exc!r})\n")
        with open(filename, 'w') as f:
            f.write("".join(lines))

def format_memory(num_bytes: int) -> str:
    if num_bytes is None:
        return "n/a"
    return f"{num_bytes / (1024 ** 2):.2f} MiB"

# Peak memory bandwidth in GB/s (1 GB = 1e9 B), keyed by a fragment of the
# device label;
PEAK_BANDWIDTH_GBS = {
    "H200": 4000.0,
    "MI250X": 1600.0,
    "Max 1550": 1638.4,
    "TPU v5": 859.0,
}

def peak_bandwidth_gbs(device_label: str):
    for key, peak in PEAK_BANDWIDTH_GBS.items():
        if key in device_label:
            return peak
    return None

def plausibility_report(name: str, bandwidth_gbs: float, device_label: str) -> str:
    """One log line comparing a modelled bandwidth with the device peak. Above
    the peak the timed region cannot have waited for the device (e.g. a missing
    synchronize, or an operation the framework elided), so the result is
    marked INVALID."""
    peak = peak_bandwidth_gbs(device_label)
    if peak is None:
        return f"Plausibility ({name}): {bandwidth_gbs:.2f} GB/s, no peak known for this device\n"
    ratio = bandwidth_gbs / peak
    status = "OK" if ratio <= 1.0 else "INVALID (above the device peak)"
    return (f"Plausibility ({name}): {bandwidth_gbs:.2f} GB/s = {100.0 * ratio:.1f}% "
            f"of the {peak:.1f} GB/s peak -> {status}\n")

def create_timing_events(device: torch.device):
    """A (start, end) pair of device timing events, or None where the backend
    has none (CPU, MPS) or creating them fails."""
    if device.type not in ('cuda', 'xpu', 'tpu'):
        return None
    try:
        return (torch.Event(device=device, enable_timing=True),
                torch.Event(device=device, enable_timing=True))
    except Exception:
        return None

def record_event(events, index: int) -> None:
    if events is not None:
        try:
            events[index].record()
        except Exception:
            pass

def event_seconds(events):
    """Device time between the two recorded events in seconds, or None."""
    if events is None:
        return None
    try:
        events[1].synchronize()
        return events[0].elapsed_time(events[1]) / 1e3
    except Exception:
        return None

def timing_report(times, event_times, nbiter: int) -> str:
    """Best/median wall time over the repeats, cross-checked with the device
    events: a wall time shorter than the device time means the timed region
    returned before the device finished."""
    best = min(times)
    median = statistics.median(times)
    out = (f"Timing: best={best:.6f} s, median={median:.6f} s over {len(times)} repeats "
           f"of {nbiter} steps ({1e3 * best / nbiter:.4f} ms/step)\n")
    valid = [t for t in event_times if t is not None]
    if valid:
        device_median = statistics.median(valid)
        out += (f"Device event time: median={device_median:.6f} s "
                f"(wall/device = {median / device_median:.3f})\n")
        if median < 0.9 * device_median:
            out += "WARNING: wall time below device time, the timed region did not wait for the device\n"
    else:
        out += "Device event time: n/a\n"
    return out

def profiler_context(device: torch.device, log_dir: str):
    """torch.profiler over CPU and the device; on TPU with TorchTPU's XProf
    config. The trace goes to log_dir (TensorBoard / XProf format)."""
    activities = [torch.profiler.ProfilerActivity.CPU]
    kwargs = {}
    if device.type == 'cuda':
        activities.append(torch.profiler.ProfilerActivity.CUDA)
    elif device.type == 'xpu':
        activities.append(torch.profiler.ProfilerActivity.XPU)
    elif device.type == 'tpu':
        from torch.tpu.profiler import TpuProfilerConfig
        activities.append(torch.profiler.ProfilerActivity.TPU)
        kwargs['experimental_config'] = TpuProfilerConfig()
    return torch.profiler.profile(
        activities=activities,
        on_trace_ready=torch.profiler.tensorboard_trace_handler(log_dir),
        **kwargs,
    )

def time_kernel(fn, nbiter: int, device: torch.device):
    times = []
    synchronize(device)
    for _ in range(nbiter):
        start = time.perf_counter()
        fn()
        synchronize(device)
        times.append(time.perf_counter() - start)

    best = min(times)
    avg = sum(times) / len(times)
    return best, avg

def stream_set(a: torch.Tensor, scalar: float) -> None:
    a.fill_(scalar)

def stream_copy(c: torch.Tensor, a: torch.Tensor) -> None:
    c.copy_(a)

def stream_scale(b: torch.Tensor, c: torch.Tensor, scalar: float) -> None:
    torch.mul(c, scalar, out=b)

def stream_add(a: torch.Tensor, b: torch.Tensor, c: torch.Tensor) -> None:
    torch.add(a, b, out=c)

def stream_triad(a: torch.Tensor, b: torch.Tensor, c: torch.Tensor, scalar: float) -> None:
    torch.add(b, c, alpha=scalar, out=a)

def export_stream_dynamo_report(name: str, fn, output_path: Path, *args) -> None:
    dynamo.reset()
    explain_output = dynamo.explain(fn)(*args)
    dynamo_report = str(explain_output)
    output_path.write_text(dynamo_report)

def export_stream_fx_graph(name: str, fn, output_path: Path, *args) -> None:
    """Capture the FX graph(s) TorchDynamo traces for `fn`, before any lowering."""
    dynamo.reset()
    graphs = []

    def capture_backend(gm: torch.fx.GraphModule, example_inputs):
        graphs.append(gm)
        return gm.forward  # run eagerly, no lowering

    compiled = torch.compile(fn, backend=capture_backend)
    with torch.no_grad():
        compiled(*args)

    text = []
    for i, gm in enumerate(graphs):
        text.append(f"# ===== Dynamo FX graph {i} (readable) =====\n")
        text.append(gm.print_readable(print_output=False))
        text.append(f"\n# ===== Dynamo FX graph {i} (node table) =====\n")
        text.append(str(gm.graph))
        text.append("\n")
    output_path.write_text("".join(text))
    dynamo.reset()

def run_stream(size, iterations, device_name, dtype_name, profile=False, log_dir="profile",
               memory_steps=3):
    # Setup Device and Data Type
    device = get_device(device_name)
    dtype = getattr(torch, dtype_name)

    element_size = torch.tensor([], dtype=dtype).element_size()
    array_size_mb = (size * element_size) / 1024**2
    total_mem_mb = 3 * array_size_mb

    output = f"PyTorch version: {torch.__version__}\n"
    output += backend_info(device)
    output += f"Running STREAM Benchmark on {get_device_label(device)}\n"
    output += f"Array Size: {size} elements ({array_size_mb:.2f} MB)\n"
    output += f"Total Memory: {total_mem_mb:.2f} MB\n"
    output += f"Data Type: {dtype}\n"
    output += f"Iterations: {iterations}\n"
    output += "-" * 60 + "\n"

    # Allocation (Phase 1: Setup)
    # We allocate tensors once. No new memory is allocated inside the loop.
    a = torch.full((size,), 1.0, dtype=dtype, device=device)
    b = torch.full((size,), 2.0, dtype=dtype, device=device)
    c = torch.full((size,), 3.0, dtype=dtype, device=device)
    scalar = 4.0

    dynamo_dir = Path("dynamo_graphs")
    dynamo_dir.mkdir(parents=True, exist_ok=True)

    # Kernels use raw PyTorch ops (no torch.compile).
    # For single-op kernels, torch.compile adds overhead (guard checks,
    # Triton codegen) without benefit — there are no ops to fuse.
    # 0. Set:   a = scalar
    # 1. Copy:  c = a
    # 2. Scale: b = scalar * c
    # 3. Add:   c = a + b
    # 4. Triad: a = b + scalar * c

    # Disable autograd — pure memory bandwidth test, no gradients needed
    with torch.no_grad():
        export_stream_dynamo_report("stream_set", stream_set, dynamo_dir / "stream_set.txt", a, scalar)
        export_stream_dynamo_report("stream_copy", stream_copy, dynamo_dir / "stream_copy.txt", c, a)
        export_stream_dynamo_report("stream_scale", stream_scale, dynamo_dir / "stream_scale.txt", b, c, scalar)
        export_stream_dynamo_report("stream_add", stream_add, dynamo_dir / "stream_add.txt", a, b, c)
        export_stream_dynamo_report("stream_triad", stream_triad, dynamo_dir / "stream_triad.txt", a, b, c, scalar)

        export_stream_fx_graph("stream_set", stream_set, dynamo_dir / "stream_set_fx_graph.txt", a, scalar)
        export_stream_fx_graph("stream_copy", stream_copy, dynamo_dir / "stream_copy_fx_graph.txt", c, a)
        export_stream_fx_graph("stream_scale", stream_scale, dynamo_dir / "stream_scale_fx_graph.txt", b, c, scalar)
        export_stream_fx_graph("stream_add", stream_add, dynamo_dir / "stream_add_fx_graph.txt", a, b, c)
        export_stream_fx_graph("stream_triad", stream_triad, dynamo_dir / "stream_triad_fx_graph.txt", a, b, c, scalar)

        # Warmup
        output += "Warming up...\n"
        _ = time_kernel(lambda: stream_set(a, scalar), 5, device)
        _ = time_kernel(lambda: stream_copy(c, a), 5, device)
        _ = time_kernel(lambda: stream_scale(b, c, scalar), 5, device)
        _ = time_kernel(lambda: stream_add(a, b, c), 5, device)
        _ = time_kernel(lambda: stream_triad(a, b, c, scalar), 5, device)
        output += "Warmup done. Starting timed run...\n"

        # Reset peak memory statistics here, after the graph exports and the
        # warm-up, so that neither counts towards the timed peak (before this
        # fix the reset came first and the exports added 2 f to the peak)
        synchronize(device)
        reset_peak_memory(device)

        # Memory before benchmark
        mem_before = get_memory_stats(device)

        # Run
        timing_map = {}
        synchronize(device)
        timing_map['Set'] = time_kernel(lambda: stream_set(a, scalar), iterations, device)
        timing_map['Copy'] = time_kernel(lambda: stream_copy(c, a), iterations, device)
        timing_map['Scale'] = time_kernel(lambda: stream_scale(b, c, scalar), iterations, device)
        timing_map['Add'] = time_kernel(lambda: stream_add(a, b, c), iterations, device)
        timing_map['Triad'] = time_kernel(lambda: stream_triad(a, b, c, scalar), iterations, device)
        synchronize(device)

        # Memory after benchmark, before the validation below: its
        # (t - e).abs() temporaries would add 2 f to the timed peak
        mem_after = get_memory_stats(device)

        # STREAM validation: whatever the iteration count, the kernel sequence
        # leaves a = b + s*c, b = s*s, c = s + s*s (exact in fp32 for s = 4).
        # It checks values, not whether bytes moved: an elided copy_ passes.
        exp_b = scalar * scalar
        exp_c = scalar + exp_b
        exp_a = exp_b + scalar * exp_c
        errors = [float((t - e).abs().max()) for t, e in ((a, exp_a), (b, exp_b), (c, exp_c))]
        validation = (
            f"Validation: {'OK' if max(errors) == 0.0 else 'FAILED'} "
            f"(max |a-{exp_a:g}|={errors[0]:.3e}, |b-{exp_b:g}|={errors[1]:.3e}, "
            f"|c-{exp_c:g}|={errors[2]:.3e})\n"
        )


    # memory pass (after mem_after: it resets the peak): memory_steps
    # synchronized calls per kernel; the kernels write in place, so f = one array
    mem_passes = {}
    with torch.no_grad():
        for name, kernel in (('Set', lambda: stream_set(a, scalar)),
                             ('Copy', lambda: stream_copy(c, a)),
                             ('Scale', lambda: stream_scale(b, c, scalar)),
                             ('Add', lambda: stream_add(a, b, c)),
                             ('Triad', lambda: stream_triad(a, b, c, scalar))):
            mem_passes[name] = memory_pass(device, kernel, memory_steps)

        # Profiled calls after all memory readings, so they never count in them
        if profile:
            # One untimed call of each kernel under the profiler
            with profiler_context(device, log_dir):
                stream_set(a, scalar)
                stream_copy(c, a)
                stream_scale(b, c, scalar)
                stream_add(a, b, c)
                stream_triad(a, b, c, scalar)
                synchronize(device)

    # Reporting
    output += f"{'Function':<15} {'Best Rate (GB/s)':<20} {'Avg Time (s)':<15} {'Min Time (s)':<15}\n"
    output += "-" * 65 + "\n"

    bytes_map = {
        'Set': 1 * size * element_size,
        'Copy': 2 * size * element_size,
        'Scale': 2 * size * element_size,
        'Add': 3 * size * element_size,
        'Triad': 3 * size * element_size
    }

    for name in ['Set', 'Copy', 'Scale', 'Add', 'Triad']:
        times = timing_map[name]
        min_time, avg_time = times

        # Bandwidth in GB/s = (Bytes / 1e9) / time
        # Standard STREAM uses 1e6 for MB/s, we use 1e9 for GB/s usually,
        # but to match strictly, STREAM often reports MB/s (10^6).
        # We will report GB/s (10^9).
        bw = (bytes_map[name] / 1e9) / min_time

        output += f"{name:<15} {bw:<20.4f} {avg_time:<15.6f} {min_time:<15.6f}\n"

    output += "\n"
    label = get_device_label(device)
    for name in ['Set', 'Copy', 'Scale', 'Add', 'Triad']:
        bw = (bytes_map[name] / 1e9) / timing_map[name][0]
        output += plausibility_report(name, bw, label)
    output += validation
    if profile:
        output += f"Profiler trace written to {log_dir}\n"

    if mem_before is not None:
        output += "\nMemory statistics\n"
        output += (
            f"Allocated before benchmark : "
            f"{format_memory(mem_before['allocated'])}\n"
        )
        output += (
            f"Reserved before benchmark  : "
            f"{format_memory(mem_before['reserved'])}\n"
        )
        output += (
            f"Peak allocated             : "
            f"{format_memory(mem_after['peak_allocated'])}\n"
        )
        output += (
            f"Peak reserved              : "
            f"{format_memory(mem_after['peak_reserved'])}\n"
        )
        if mem_passes.get('Set') is not None:
            output += memory_pass_lines(mem_passes['Set'], size * element_size).splitlines(True)[0]
        for name, result in mem_passes.items():
            if result is None:              # --memory_steps 0 (profiler runs)
                continue
            output += memory_pass_lines(result, size * element_size, name).splitlines(True)[-1]
        output += memory_notes(device, mem_after, mem_before)

    Path(f"stream_{dtype_name}.txt").write_text(output)
    print_memory_summary(device, f"stream_{dtype_name}_memory.txt")

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description='PyTorch STREAM Benchmark')
    parser.add_argument('--size', type=int, default=20_000_000,
                        help='Array size (default: 20M elements, approx 160MB for double)')
    parser.add_argument('--nbiter', type=int, default=10,
                        help='Number of iterations (default: 10)')
    parser.add_argument('--device', type=str, default='cuda',
                        choices=['cpu', 'cuda', 'mps', 'xpu', 'tpu'], help='Device to run on')
    parser.add_argument('--dtype', type=str, default='float64',
                        choices=['float32', 'float64'], help='Data type')
    parser.add_argument('--profile', action='store_true', default=False,
                        help='Write a profiler trace of one untimed call per kernel')
    parser.add_argument('--memory_steps', type=int, default=3,
                        help='Synchronized calls per kernel in the memory pass (0: no pass)')
    parser.add_argument('--log_dir', type=str, default='profile',
                        help='Directory for the profiler trace')

    args = parser.parse_args()
    run_stream(args.size, args.nbiter, args.device, args.dtype,
               profile=args.profile, log_dir=args.log_dir, memory_steps=args.memory_steps)
