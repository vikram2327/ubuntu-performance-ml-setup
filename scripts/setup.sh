#!/usr/bin/env bash
set -e

echo "[1/6] Updating system"
sudo apt update

echo "[2/6] Installing core system tools"
sudo apt install -y \
  power-profiles-daemon \
  python3-venv \
  python3-pip \
  ca-certificates \
  curl \
  gnupg

echo "[3/6] Setting performance profile"
powerprofilesctl set performance || true

echo "[4/6] Configuring swap (safe defaults)"
if ! swapon --show | grep -q swapfile; then
  sudo fallocate -l 16G /swapfile
  sudo chmod 600 /swapfile
  sudo mkswap /swapfile
  sudo swapon /swapfile
  echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
fi

echo "[5/6] Optimizing memory behavior"
echo 'vm.swappiness=10' | sudo tee /etc/sysctl.d/99-swappiness.conf
sudo sysctl -p /etc/sysctl.d/99-swappiness.conf

echo "[6/6] Creating Python ML virtual environment"
python3 -m venv ~/ml-venv
source ~/ml-venv/bin/activate
pip install --upgrade pip
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121

echo "Setup complete. Activate with: source ~/ml-venv/bin/activate"