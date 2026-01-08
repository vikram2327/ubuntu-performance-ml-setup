# Case Study: Building a Stable Ubuntu Performance & AI/ML Workstation

This case study documents the real-world process of configuring a personal Ubuntu
system for **performance-sensitive development and GPU-backed AI/ML workloads**.

The focus is on **diagnosis, decision-making, and trade-offs**, not on tool installation.

---

## 1. Problem

After setting up Ubuntu on a modern laptop with an NVIDIA GPU, the system showed:

- Inconsistent performance under load
- GPU available but not reliably used by ML workloads
- High memory pressure during development tasks
- Unclear boundaries between system Python and project dependencies

Despite having capable hardware, the system did not behave predictably during
real workloads such as compilation, experimentation, or GPU-backed computation.

---

## 2. Constraints

The setup needed to satisfy the following constraints:

- Remain **stable across OS updates**
- Avoid unsupported kernel or driver hacks
- Respect Ubuntu’s Python packaging policies
- Work on both GPU-enabled and non-GPU systems
- Be reproducible from a clean install

Battery life and portability also mattered, ruling out permanently aggressive tuning.

---

## 3. Symptoms Observed

Initial investigation revealed several issues:

- CPU frequently locked to low-frequency states
- NVIDIA GPU detected but idle during expected workloads
- Swap either absent or configured with defaults unsuitable for ML
- Python package conflicts when mixing system and pip-installed libraries

These issues were subtle and easy to miss without explicit verification.

---

## 4. Investigation & Approach

The system was analyzed layer by layer:

- **CPU**: Verified power profiles and governor behavior
- **GPU**: Confirmed PRIME configuration and CUDA availability
- **Memory**: Observed RAM and swap behavior under pressure
- **Python**: Identified conflicts caused by system-wide pip installs

At each step, changes were validated using simple, observable checks rather than
complex benchmarks.

---

## 5. Decisions & Trade-offs

Several deliberate decisions were made:

- Use OS-supported **power profiles** instead of forcing governors
- Prefer **virtual environments** over system Python modifications
- Configure swap as a **stability mechanism**, not a performance crutch
- Accept modest GPU hardware limits in exchange for predictability

These choices favored long-term maintainability over short-term gains.

---

## 6. Outcome

The resulting system:

- Runs CPU workloads at expected performance levels
- Reliably offloads supported workloads to the NVIDIA GPU
- Handles memory pressure gracefully without system instability
- Maintains clean separation between system and project dependencies

Equally important, the system is now **explainable** — behavior can be reasoned
about rather than guessed.

---

## 7. Key Takeaway

Most performance issues encountered were not caused by insufficient hardware,
but by **invisible system defaults**.

Treating the operating system as part of the engineering stack — rather than a
black box — proved essential for building a reliable development environment.
