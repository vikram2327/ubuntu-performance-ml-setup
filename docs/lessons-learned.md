# Lessons Learned

This document captures the **practical lessons and engineering insights** gained
while building and validating the system setup documented in this repository.

The focus is not on tools, but on **how systems behave under real workloads**.

---

## 1. Most Performance Problems Are System Problems

Many slow or unstable AI/ML workflows are blamed on frameworks or models.

In practice, the root causes are often:
- CPU power states locked to `powersave`
- GPU not actually being used (PRIME misconfiguration)
- Memory pressure causing hidden swapping
- Python environments bleeding into system packages

Until these system-level issues are addressed, higher-level optimizations rarely help.

---

## 2. Verifying Behavior Matters More Than Installing Software

Installing CUDA or PyTorch does not guarantee GPU acceleration.

Explicit verification is essential:
- `nvidia-smi` to confirm GPU visibility
- Simple GPU-backed computations to validate offload
- Monitoring memory usage and utilization under load

A small, reliable verification script is often more valuable than complex benchmarks.

---

## 3. OS-Supported Mechanisms Are Safer Than Manual Tweaks

It is tempting to force performance via:
- Manual governor overrides
- Kernel parameter hacks
- Third-party tuning tools

Using OS-supported tools (such as power profiles) leads to:
- Better long-term stability
- Predictable behavior across updates
- Easier debugging when issues arise

Performance tuning should reduce uncertainty, not introduce it.

---

## 4. Python Packaging Boundaries Exist for a Reason

Ubuntu’s enforcement of PEP 668 (externally managed environments) is often seen as an inconvenience.

In practice, it encourages:
- Cleaner separation between system and project dependencies
- Fewer broken system upgrades
- Reproducible Python environments

Virtual environments are not overhead — they are a form of documentation.

---

## 5. Swap Is a Stability Tool, Not a Performance Hack

Swap is frequently misunderstood as a sign of insufficient RAM.

In reality:
- Swap provides a safety margin under memory pressure
- Low swappiness prevents performance degradation
- Predictable swap behavior improves system resilience

For ML workloads, swap is best treated as an insurance policy, not primary memory.

---

## 6. Small GPUs Benefit More from Stability Than Raw Throughput

On GPUs with limited VRAM:
- Memory fragmentation hurts more than compute limits
- Correct offloading matters more than peak FLOPS
- CPU and GPU must cooperate efficiently

A stable system with modest hardware often outperforms an unstable system with stronger specs.

---

## 7. Reproducibility Forces Better Engineering Decisions

Writing everything down revealed:
- Implicit assumptions
- Unnecessary steps
- Fragile configurations

Reproducibility is not just about helping others — it improves the quality of the original system.

---

## 8. Cleanup Is Part of Setup

Leaving setup-only dependencies behind:
- Increases maintenance cost
- Obscures system state
- Makes future debugging harder

A clean system is easier to reason about and easier to trust.

---

## 9. Performance Is a Trade-Off, Not a Single Setting

There is no single “best” configuration.

Every tuning decision balances:
- Performance vs battery life
- Simplicity vs control
- Stability vs aggressiveness

Making these trade-offs explicit is more valuable than chasing maximum benchmarks.

---

## 10. The Operating System Is Part of the Stack

Treating the OS as a black box leads to brittle systems.

Understanding:
- Power management
- Memory behavior
- Device offloading
- Packaging boundaries

is essential for building reliable development and ML environments.

---

## Closing Thoughts

This setup reinforced a simple idea:

> **Good systems are not fast by accident. They are fast because they are understood.**

The goal of this repository is not to claim optimal performance, but to provide a
clear, explainable baseline that can be adapted and extended with confidence.

