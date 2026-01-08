#!/usr/bin/env bash

echo "CPU Governor:"
cat /sys/devices/system/cpu/cpu0/cpufreq/scaling_governor

echo "Power Profile:"
powerprofilesctl get

echo "Swap:"
swapon --show

echo "GPU:"
nvidia-smi || echo "No NVIDIA GPU detected"

echo "Python GPU Test:"
source ~/ml-venv/bin/activate
python examples/gpu_test.py