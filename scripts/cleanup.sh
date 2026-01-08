#!/usr/bin/env bash

echo "Removing setup-only packages"
sudo apt autoremove --purge -y
sudo apt clean
sudo journalctl --vacuum-time=7d

echo "Cleanup complete"
