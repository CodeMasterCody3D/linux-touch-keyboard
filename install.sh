#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"
DATA_DIR="$HOME/.local/share/linux-touch-keyboard"
BIN_DIR="$HOME/.local/bin"

mkdir -p "$DATA_DIR" "$BIN_DIR" "$HOME/.config/autostart"
cp "$REPO_DIR/src/touch_keyboard.py" "$REPO_DIR/src/swype_engine.py" "$DATA_DIR/"
chmod +x "$DATA_DIR/touch_keyboard.py" "$DATA_DIR/swype_engine.py"

cat > "$BIN_DIR/linux-touch-keyboard" <<'EOF'
#!/usr/bin/env bash
export DISPLAY="${DISPLAY:-:0}"
export QT_QPA_PLATFORM=xcb
exec python3 "$HOME/.local/share/linux-touch-keyboard/touch_keyboard.py" "$@"
EOF
chmod +x "$BIN_DIR/linux-touch-keyboard"

cat > "$HOME/.config/autostart/linux-touch-keyboard.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=Linux Touch Keyboard
Comment=Swype + Hacker's Keyboard for Linux Touchscreens
Exec=$BIN_DIR/linux-touch-keyboard
X-GNOME-Autostart-enabled=true
EOF

echo "Installed Linux Touch Keyboard -> $BIN_DIR/linux-touch-keyboard"
echo "Run: linux-touch-keyboard &"
