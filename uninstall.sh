#!/usr/bin/env bash
set -euo pipefail

echo "[*] Stopping Linux Touch Keyboard..."
pkill -f "[t]ouch_keyboard.py" 2>/dev/null || true

rm -rf "$HOME/.local/share/linux-touch-keyboard"
rm -f "$HOME/.local/bin/linux-touch-keyboard"
rm -f "$HOME/.config/autostart/linux-touch-keyboard.desktop"

echo "[✓] Linux Touch Keyboard uninstalled."
