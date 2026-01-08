# Common Pitfalls

This document lists **common mistakes and failure modes** encountered while setting up
and validating the system described in this repository.

These are not theoretical issues — each pitfall reflects something that either
failed outright or caused subtle performance or stability problems.

---

## 1. Assuming GPU Availability Means GPU Usage

**Symptom**  
`nvidia-smi` shows a GPU, but workloads still run on CPU.

**Cause**  
PRIME (Optimus) defaults to integrated graphics unless explicitly offloaded.

**Avoidance**
- Verify GPU usage with a real CUDA-backed workload
- Use explicit offloading when required

---

## 2. Installing Python Packages System-Wide with pip

**Symptom**  
Random import errors or broken system tools after `pip install`.

**Cause**  
Mixing system Python packages with pip-installed dependencies.

**Avoidance**
- Use Python virtual environments
- Treat PEP 668 warnings as guardrails, not obstacles

---

## 3. Chasing Benchmarks Before Verifying Correctness

**Symptom**  
Time spent tuning performance without measurable improvement.

**Cause**  
Lack of baseline verification (CPU state, GPU usage, memory behavior).

**Avoidance**
- Confirm correctness first
- Measure simple, observable behavior before optimizing

---

## 4. Disabling Swap to “Improve Performance”

**Symptom**  
Sudden application crashes or system freezes under load.

**Cause**  
Memory spikes causing out-of-memory (OOM) conditions.

**Avoidance**
- Keep swap enabled with low swappiness
- Treat swap as a safety mechanism, not primary memory

---

## 5. Forcing CPU Governors Permanently

**Symptom**  
Excess heat, fan noise, or reduced battery life.

**Cause**  
Hard-coding CPU governor settings instead of using power profiles.

**Avoidance**
- Use OS-supported power profiles
- Adjust performance based on workload and power state

---

## 6. Installing the Full CUDA Toolkit Unnecessarily

**Symptom**  
Version conflicts or unexpected CUDA errors.

**Cause**  
System-wide CUDA toolkit installation when only runtime support is needed.

**Avoidance**
- Rely on the NVIDIA driver-provided CUDA runtime for most workflows
- Install full CUDA only when developing custom kernels

---

## 7. Ignoring Memory Pressure During Development

**Symptom**  
System becomes sluggish without obvious CPU or GPU bottlenecks.

**Cause**  
Silent memory pressure and background swapping.

**Avoidance**
- Monitor RAM and swap usage during workloads
- Tune swappiness conservatively

---

## 8. Treating Setup Scripts as One-Time Artifacts

**Symptom**  
System becomes hard to reproduce or debug over time.

**Cause**  
Manual changes not captured in scripts or documentation.

**Avoidance**
- Treat scripts as living documentation
- Keep setup steps explicit and version-controlled

---

## Closing Note

Most of these pitfalls stem from **implicit assumptions** about how the system behaves.

Making system state explicit — and verifying it — is the most reliable way to avoid
subtle performance and stability issues.
