import os
# Workaround for Triton compilation on aarch64 with CC=nvc
if os.environ.get("CC") and "nvc" in os.environ["CC"]:
    os.environ["CC"] = "gcc"

import platform
import gc
import torch
import torch._dynamo as dynamo
import math
import argparse
import time
import statistics
import pathlib
import xarray as xr
import numpy as np
from dataclasses import dataclass

def get_device() -> torch.device:
    if torch.cuda.is_available():
        return torch.device('cuda')
    elif hasattr(torch, 'xpu') and torch.xpu.is_available():
        return torch.device('xpu')
    elif hasattr(torch, 'tpu') and torch.accelerator.is_available():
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
    elif device.type == 'xpu':
        idx = device.index if device.index is not None else torch.xpu.current_device()
        return f"{torch.xpu.get_device_name(idx)} (xpu:{idx})"
    elif device.type == 'mps':
        return "Apple Silicon (mps)"
    elif device.type == 'tpu':
        idx = device.index if device.index is not None else torch.accelerator.current_device_index()
        return f"{tpu_device_name(idx)} (tpu:{idx})"
    else:
        cpu_name = platform.processor() or platform.machine()
        return f"{cpu_name} (cpu)"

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
    """Live bytes before, and the
    working set of, `steps` calls of step(), each followed by synchronize() so
    that no call runs ahead of the device (=TorchTPU keeps ~1 f per queued
    step alive), after synchronize() + gc.collect(). The same on every
    backend: 'allocated' / 'peak_allocated' are live tensor bytes on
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
        # meaning can be checked (investigation/torch-tpu-testing.md, S6)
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

@dataclass
class Grid:
    Nx: int
    Ny: int
    Nz: int
    Lx: float
    Ly: float
    Lz: float
    dx: float
    dy: float
    dz: float
    x: torch.Tensor
    y: torch.Tensor
    z: torch.Tensor

    @classmethod
    def create(cls, Nx, Ny, Nz, Lx, Ly, Lz, device='cpu', dtype=torch.float32):
        dx = Lx / Nx
        dy = Ly / Ny
        dz = Lz / Nz

        # Endpoint=False for periodic in X, Y, Z
        x = torch.linspace(0, Lx, Nx+1, device=device, dtype=dtype)[:-1]
        y = torch.linspace(0, Ly, Ny+1, device=device, dtype=dtype)[:-1]
        z = torch.linspace(0, Lz, Nz+1, device=device, dtype=dtype)[:-1]

        return Grid(Nx, Ny, Nz, Lx, Ly, Lz, dx, dy, dz, x, y, z)

    def to(self, device) -> "Grid":
        self.x = self.x.to(device)
        self.y = self.y.to(device)
        self.z = self.z.to(device)
        return self

@dataclass
class Variables:
    """
    Holds the physical field data
    """
    u: torch.Tensor

@dataclass
class SimulationState:
    variables: Variables
    t: float
    step: int

@torch.compile
def step(u: torch.Tensor, coeff: float):
    # Periodic boundary conditions via torch.roll.
    # Each roll is a cyclic shift along one axis.
    # With @torch.compile, the rolls and arithmetic are fused
    # into a single Triton kernel (index transformation, no copies).
    left   = torch.roll(u, -1, 0)
    right  = torch.roll(u,  1, 0)
    up     = torch.roll(u, -1, 1)
    down   = torch.roll(u,  1, 1)
    front  = torch.roll(u, -1, 2)
    back   = torch.roll(u,  1, 2)

    # Laplacian: Sum of neighbors - 6 * center
    laplacian = (left + right + up + down + front + back) - (6.0 * u)

    return u + coeff * laplacian

def export_heat_step_dynamo_report(
    state: SimulationState,
    coeff: float,
    output_path: pathlib.Path,
) -> None:
    dynamo.reset()
    explain_target = getattr(step, "_torchdynamo_orig_callable", step)
    explain_output = dynamo.explain(explain_target)(state.variables.u, coeff)
    dynamo_report = str(explain_output)
    output_path.write_text(dynamo_report)


def export_heat_step_fx_graph(
    state: SimulationState,
    coeff: float,
    output_path: pathlib.Path,
) -> None:
    """Capture the FX graph(s) TorchDynamo traces for `step`, before any lowering."""
    dynamo.reset()
    step_fn = getattr(step, "_torchdynamo_orig_callable", step)
    graphs = []

    def capture_backend(gm: torch.fx.GraphModule, example_inputs):
        graphs.append(gm)
        return gm.forward  # run eagerly, no lowering

    compiled = torch.compile(step_fn, backend=capture_backend)
    with torch.no_grad():
        compiled(state.variables.u, coeff)

    text = []
    for i, gm in enumerate(graphs):
        text.append(f"# ===== Dynamo FX graph {i} (readable) =====\n")
        text.append(gm.print_readable(print_output=False))
        text.append(f"\n# ===== Dynamo FX graph {i} (node table) =====\n")
        text.append(str(gm.graph))
        text.append("\n")
    output_path.write_text("".join(text))
    dynamo.reset()

class Heat:
    dt: float = 0.001
    nbiter: int = 10
    diag_steps: int = 10
    kappa: float = 1.0
    k: float = 1.0

    def __init__(self, N: int = 256, L: float = 2.0*torch.pi,
                 nbiter:int = 10, diag_steps:int = 10, dt: float = 0.001,
                 kappa: float = 1.0, dtype: str = "float32") -> None:
        # Resolved per instance (not at import) so PJRT_DEVICE can be set
        # after the module is imported
        self.device = get_device()
        self._step = step
        self.dtype = torch.float32 if dtype == "float32" else torch.float64
        self.grid       = Grid.create(N, N, N, L, L, L, device=self.device, dtype=self.dtype)
        self.nbiter     = nbiter
        self.diag_steps = diag_steps
        self.dt         = dt
        self.kappa      = kappa

    def initialize(self) -> SimulationState:
        """
        Creates the initial simulation state
        """

        g = self.grid

        # Initial condition
        x, y, z = torch.meshgrid(g.x, g.y, g.z, indexing='ij')
        kx, ky, kz = self.k, self.k, self.k
        u = torch.cos(kx * x) * torch.cos(ky * y) * torch.cos(kz * z)

        state = SimulationState(
            variables=Variables(u=u),
            t=0.0,
            step=0
        )
        return state

    def analytical(self) -> torch.Tensor:
        """
        Creates the analytical solution
        """
        kx, ky, kz = self.k, self.k, self.k
        ksq = kx**2 + ky**2 + kz**2

        # Initial condition
        g = self.grid
        x, y, z = torch.meshgrid(g.x, g.y, g.z, indexing='ij')
        u = torch.cos(kx * x) * torch.cos(ky * y) * torch.cos(kz * z)

        # Analytical solution at time t
        time = self.nbiter * self.dt
        u_analytical = u * math.exp(-self.kappa * ksq * time)

        return u_analytical

    def run(self, state: SimulationState) -> SimulationState:
        g = self.grid
        variables = state.variables
        u = variables.u

        # Main Loop
        coeff = self.kappa * self.dt / (g.dx**2)
        for i in range(1, self.nbiter + 1):
            u = self._step(u, coeff)

            state.t += self.dt
            state.step += 1

        synchronize(self.device)

        state = SimulationState(
            variables=Variables(u=u),
            t=state.t,
            step=state.step,
        )
        return state

def run_heat3d(
    nx: int,
    lx: float,
    nbiter: int,
    nrepeats: int,
    diag_steps: int,
    dt: float,
    out_dir: str,
    kappa: float,
    dtype: str,
    profile: bool = False,
    log_dir: str = "profile",
    warmup_steps=None,
    memory_steps: int = 3,
) -> None:
    # Initialize solver
    solver = Heat(
        N=nx, L=lx,
        nbiter=nbiter, diag_steps=diag_steps,
        dt=dt,
        kappa=kappa,
        dtype=dtype,
    )

    dynamo_dir = pathlib.Path("dynamo_graphs")
    dynamo_dir.mkdir(parents=True, exist_ok=True)
    dynamo_export_path = dynamo_dir / "heat_step.txt"
    fx_graph_export_path = dynamo_dir / "heat_step_fx_graph.txt"

    # Create initial state
    initial_state = solver.initialize()
    coeff = solver.kappa * solver.dt / (solver.grid.dx**2)
    export_heat_step_dynamo_report(initial_state, coeff, dynamo_export_path)
    export_heat_step_fx_graph(initial_state, coeff, fx_graph_export_path)

    # Warm-up JIT compilation
    output = ""
    # only compiles the step.
    # The first two calls can compile different programs (layout of the
    # initial state), so 2 steps suffice; the default (None) keeps the
    # previous behaviour, a full nbiter-step run.
    warmup = nbiter if warmup_steps is None else max(1, min(int(warmup_steps), nbiter))
    output += "Warming up JIT compilation...\n"
    output += f"Warm-up steps: {warmup}\n"
    solver.nbiter = warmup
    # The warm-up output is not kept: a reference to it would stay live through
    # the timed runs and the memory pass and count one dead field in
    # 'Allocated before', 'Peak allocated' and the pass baseline.
    solver.run(initial_state)
    synchronize(solver.device)
    solver.nbiter = nbiter
    output += "JIT compilation done. Starting timed run...\n"

    initial_state = solver.initialize()

    # Reset peak memory statistics so the compilation phase is excluded
    reset_peak_memory(solver.device)

    # Memory before benchmark
    mem_before = get_memory_stats(solver.device)

    # Timed runs, each bracketed by synchronize() and cross-checked with
    # device timing events around the same region. The warm-up output is not
    # held (above), so 'before' contains no dead field; each repeat's output is
    # dropped before the next repeat starts, so no earlier output is live during
    # a later repeat.
    times, event_times = [], []
    timed_output = None
    for repeat in range(nrepeats):
        timed_output = None
        synchronize(solver.device)
        events = create_timing_events(solver.device)
        record_event(events, 0)
        start = time.perf_counter()
        timed_output = solver.run(initial_state)
        synchronize(solver.device)
        times.append(time.perf_counter() - start)
        record_event(events, 1)
        event_times.append(event_seconds(events))

    best = min(times)
    avg = sum(times) / len(times)

    # Memory after benchmark
    mem_after = get_memory_stats(solver.device)
    del timed_output

    # M-a memory pass (after mem_after: it resets the peak). It continues from
    # the timed runs' initial state, and the timed output is released above, so
    # the same tensors are live as at 'before' (baseline == Allocated before).
    pass_state = [initial_state]
    def _memory_step():
        pass_state[0] = solver.run(pass_state[0])
    solver.nbiter = 1
    mem_pass = memory_pass(solver.device, _memory_step, memory_steps)
    solver.nbiter = nbiter
    del pass_state
    field_bytes = initial_state.variables.u.numel() * initial_state.variables.u.element_size()

    # Sanity check
    initial_state = solver.initialize()
    final_state = solver.run(initial_state)
    synchronize(solver.device)

    u_final = final_state.variables.u
    u_ref = solver.analytical()
    err_l2 = torch.linalg.norm((u_final - u_ref).reshape(-1)) / torch.linalg.norm((u_ref).reshape(-1))
    err_linf = torch.max(torch.abs(u_final - u_ref))

    # Estimate memory bandwidth
    # 7-point stencil: read 6 neighbors + center = 1 reads, 1 write => 8 * sizeof(dtype) bytes/point
    # We do this once per step; total bytes = n^3 * 2 * itemsize * nbiter
    n = nx
    dtype = u_ref.dtype
    elem_size = u_ref.itemsize
    points = n ** 3
    bytes_per_point = 2 * elem_size
    total_bytes = points * bytes_per_point * nbiter
    gbps_best = (total_bytes / best) / 1e9
    gbps_avg = (total_bytes / avg) / 1e9

    # Report
    t_final = final_state.t
    dtype_name = str(dtype).split('.')[-1]
    output += f"PyTorch version: {torch.__version__}\n"
    output += backend_info(solver.device)
    output += f"Device: {get_device_label(solver.device)}\n"
    output += f"Grid: {n} x {n} x {n} (N={points:,} points), dtype={dtype}\n"
    output += (
        f"Configuration: lx={lx:.6g}, dt={solver.dt:.6g}, kappa={solver.kappa:.6g}, "
        f"nbiter={nbiter}, coeff=kappa*dt/dx^2={coeff:.6g}\n"
    )
    if coeff > 1.0 / 6.0:
        output += "WARNING: coeff > 1/6, the explicit scheme is unstable and the solution diverges\n"
    output += f"Times (s): best={best:.6f}, avg={avg:.6f} over {nrepeats} runs\n"
    output += f"Estimated bandwidth (GB/s): best={gbps_best:.2f}, avg={gbps_avg:.2f}\n"
    output += timing_report(times, event_times, nbiter)
    output += plausibility_report("best", gbps_best, get_device_label(solver.device))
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
        output += memory_pass_lines(mem_pass, field_bytes)
        output += memory_notes(solver.device, mem_after, mem_before)

    output += (
        f"\nErrors vs analytical PDE at t={t_final:.6e}: "
        f"L2rel={float(err_l2):.3e}, Linf={float(err_linf):.3e}\n"
    )
    # Correctness gate against divergence: the error must stay finite and
    # below the solution itself. The explicit scheme is unstable for
    # coeff = kappa*dt/dx^2 > 1/6, which is flagged as the likely cause.
    correct = bool(torch.isfinite(err_l2)) and float(err_l2) < 1.0
    stability = "stable" if coeff <= 1.0 / 6.0 else "UNSTABLE, coeff > 1/6"
    output += (
        f"Correctness: {'OK' if correct else 'FAILED'} "
        f"(finite and L2rel < 1; coeff={coeff:.4f}, {stability})\n"
    )

    # Allocator summary of the measured run, before the profiled run below
    print_memory_summary(solver.device, f"heat3d_{dtype_name}_memory.txt")

    if profile:
        # One extra, untimed run under the profiler
        profile_state = solver.initialize()
        synchronize(solver.device)
        with profiler_context(solver.device, log_dir):
            solver.run(profile_state)
            synchronize(solver.device)
        output += f"Profiler trace written to {log_dir}\n"
    pathlib.Path(f"heat3d_{dtype_name}.txt").write_text(output)


if __name__ == '__main__':
    parser = argparse.ArgumentParser(add_help=True)
    parser.add_argument('-nx', nargs='?', type=int, default=256,
                        help="Number of grid points in each spatial dimension")
    parser.add_argument('-lx', nargs='?', type=float, default=2.0*torch.pi,
                        help="Physical domain length in one spatial direction")
    parser.add_argument('-nbiter', nargs='?', type=int, default=1000,
                        help="Total number of simulation iterations")
    parser.add_argument('-warmup_steps', nargs='?', type=int, default=None,
                        help="Steps of the untimed warm-up run (default: nbiter)")
    parser.add_argument('-nrepeats', nargs='?', type=int, default=10,
                        help="How many times to repeat")
    parser.add_argument('-diag_steps', nargs='?', type=int, default=10,
                        help="Number of steps between diagnostics output")
    parser.add_argument('-dt', nargs='?', type=float, default=0.05,
                        help="Time step size for the integration scheme")
    parser.add_argument('-out_dir', nargs='?', type=str, default='data_python',
                        help="Directory where diagnostic output files will be saved")
    parser.add_argument('-kappa', nargs='?', type=float, default=0.001,
                        help="Thermal diffusivity")
    parser.add_argument('-dtype', type=str, default='float64',
                        choices=['float32', 'float64'], help='Data type')
    parser.add_argument('-profile', action='store_true', default=False,
                        help="Write a profiler trace of one extra, untimed run")
    parser.add_argument('-memory_steps', nargs='?', type=int, default=3,
                        help="Synchronized steps of the memory pass (0: no pass)")
    parser.add_argument('-log_dir', nargs='?', type=str, default='profile',
                        help="Directory for the profiler trace")
    args = parser.parse_args()

    run_heat3d(
        nx=args.nx,
        lx=args.lx,
        nbiter=args.nbiter,
        nrepeats=args.nrepeats,
        warmup_steps=args.warmup_steps,
        memory_steps=args.memory_steps,
        diag_steps=args.diag_steps,
        dt=args.dt,
        out_dir=args.out_dir,
        kappa=args.kappa,
        dtype=args.dtype,
        profile=args.profile,
        log_dir=args.log_dir,
    )
