#!/data/data/com.termux/files/usr/bin/bash
# Copyright (c) 2026 Tarun Beach. All rights reserved.
# OMNIBASE 22 MASTER 8-REPO BOOTSTRAP (Omni-Kernel)
set -e
mkdir -p ~/.termux/boot ~/.termux/tasker ~/architect_system /sdcard/.basement/REPORTS 2>/dev/null || true
grep -q "allow-external-apps" ~/.termux/termux.properties 2>/dev/null || echo "allow-external-apps = true" >> ~/.termux/termux.properties
for R in beast_boy Omni-Kernel Omni-Kernel-22 Omni-beastboy_access Omni_BeastBoy ranger_core shadow_protocol watchtower_ghost; do
  if [ ! -d "$HOME/$R/.git" ]; then
    git clone "https://github.com/beachtarun82-ai/${R}.git" "$HOME/$R" || true
  else
    git -C "$HOME/$R" pull --rebase origin main || true
  fi
done
python3 ~/architect_system/beastboy_integration_loop.py
