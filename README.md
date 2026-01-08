# Ubuntu Performance & AI/ML System Setup

A reproducible, safe, and performance-oriented guide to configuring Ubuntu for
development, NVIDIA GPU acceleration, and AI/ML workloads.

This repository documents real-world system tuning decisions with an emphasis on:
- Stability
- Reproducibility
- Performance
- Clean system management

## What This Covers

- CPU performance tuning (governor & power profiles)
- NVIDIA GPU setup (PRIME, CUDA-ready drivers)
- Python AI/ML environment using virtual environments (PEP 668 compliant)
- Swap & memory optimization for ML workloads
- Verification scripts to confirm GPU acceleration
- Cleanup scripts to remove setup-only dependencies

## Tested Environment

- Ubuntu 24.04 LTS
- Intel CPU
- NVIDIA GPU (Optimus / PRIME)
- Python 3.12
- PyTorch + CUDA

> The steps are written to degrade gracefully on systems without NVIDIA GPUs.

## Quick Start

```bash
bash scripts/setup.sh
bash scripts/verify.sh
````

## Why This Repo Exists

Most guides focus on *installing tools*.
This repo focuses on **system correctness**, **performance trade-offs**, and
**long-term maintainability**.

## Author

Vikram Pratap Singh
GitHub: [https://github.com/vikram2327](https://github.com/vikram2327)
LinkedIn: [https://www.linkedin.com/in/vikrampratapsingh2](https://www.linkedin.com/in/vikrampratapsingh2)
