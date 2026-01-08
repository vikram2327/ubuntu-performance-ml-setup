# Design Decisions

This document records the **key design decisions** made while building the Ubuntu
performance and AI/ML system setup in this repository.

Each decision is documented with:
- Context
- Options considered
- Final choice
- Rationale and trade-offs

The goal is transparency and long-term maintainability, not maximal tuning.

---

## 1. Use OS-Supported Power Profiles Instead of Forcing CPU Governors

**Context**  
CPU performance was inconsistent due to aggressive power-saving defaults.

**Options Considered**
- Force `performance` governor via `cpupower`
- Tune kernel parameters manually
- Use OS-supported power profiles

**Decision**  
Use `power-profiles-daemon` and `powerprofilesctl`.

**Rationale**
- Integrates cleanly with Ubuntu’s power management
- Respects AC/battery state transitions
- Survives OS upgrades without manual intervention

**Trade-off**
- Slightly less granular control than manual governor tuning

---

## 2. Treat PRIME (Optimus) as a Feature, Not a Problem

**Context**  
The system includes both integrated and discrete GPUs.

**Options Considered**
- Force NVIDIA GPU globally
- Disable iGPU
- Use PRIME on-demand offloading

**Decision**  
Keep PRIME in `on-demand` mode and explicitly offload GPU workloads.

**Rationale**
- Preserves battery life for everyday tasks
- Allows explicit GPU usage for ML workloads
- Avoids unnecessary thermal and power overhead

**Trade-off**
- Requires explicit offload for some workloads

---

## 3. Avoid System-Wide Python Package Installation

**Context**  
Ubuntu enforces PEP 668, restricting system-wide `pip` installs.

**Options Considered**
- Override with `--break-system-packages`
- Install Python dependencies via apt
- Use Python virtual environments

**Decision**  
Use project-scoped virtual environments (`venv`).

**Rationale**
- Prevents system Python breakage
- Makes dependencies explicit
- Improves reproducibility and debuggability

**Trade-off**
- Requires explicit environment activation

---

## 4. Prefer CUDA Runtime via Driver Over Full CUDA Toolkit

**Context**  
CUDA-enabled frameworks require a compatible runtime.

**Options Considered**
- Install full CUDA toolkit system-wide
- Rely on NVIDIA driver-provided runtime
- Use containerized CUDA exclusively

**Decision**  
Use driver-provided CUDA runtime for host workflows.

**Rationale**
- Reduces system complexity
- Avoids version conflicts
- Sufficient for PyTorch and most ML workloads

**Trade-off**
- Less flexibility for custom CUDA development

---

## 5. Configure Swap as a Stability Mechanism

**Context**  
ML workloads can create memory spikes that exceed physical RAM.

**Options Considered**
- Disable swap entirely
- Leave default swap configuration
- Configure explicit swap with tuned swappiness

**Decision**  
Enable swap with low swappiness.

**Rationale**
- Prevents sudden OOM failures
- Keeps memory behavior predictable
- Improves system resilience under load

**Trade-off**
- Swap is slower than RAM under extreme pressure

---

## 6. Favor Simple Verification Over Complex Benchmarks

**Context**  
Performance claims are meaningless without verification.

**Options Considered**
- Large synthetic benchmarks
- Framework-provided benchmarks
- Minimal, observable test scripts

**Decision**  
Use small GPU-backed computations and system checks.

**Rationale**
- Easy to reproduce
- Clearly demonstrates correctness
- Low maintenance overhead

**Trade-off**
- Does not provide peak performance metrics

---

## 7. Keep Host Setup Separate From Containerized Workflows

**Context**  
Docker + GPU introduces an additional abstraction layer.

**Options Considered**
- Combine host and container setup in one repo
- Document containers only
- Separate host setup from container workflows

**Decision**  
Limit this repository to host-level system correctness.

**Rationale**
- Clear separation of concerns
- Easier debugging
- Better conceptual layering

**Trade-off**
- Requires a separate repository for container workflows

---

## 8. Clean Up Setup-Only Dependencies

**Context**  
Temporary tools are often left behind after setup.

**Options Considered**
- Leave all tools installed
- Remove aggressively
- Remove only setup-specific dependencies

**Decision**  
Provide a cleanup script for setup-only components.

**Rationale**
- Reduces maintenance surface
- Keeps system state understandable
- Encourages intentional dependency management

**Trade-off**
- Requires users to reinstall tools if needed later

---

## Closing Notes

These decisions prioritize:
- Predictability
- Maintainability
- Debuggability

The intent is not to achieve maximal performance at all costs, but to build a system
that behaves consistently and can be reasoned about over time.
