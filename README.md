# Linux Touch Keyboard

A fast, modern, standalone X11 touchscreen keyboard for **any Linux touch device** (Linux tablets, 2-in-1 laptops, PinePhone, Steam Deck, and Android Termux:X11 / PRoot).

## Features
- **Sub-Millisecond Key Injection**: In-process `libXtst` (`XTestFakeKeyEvent`) for instant typing (~0.05 ms/key), with automatic `xdotool` fallback for Unicode & Emojis.
- **Context-Aware Swype / Glide-Typing**: Glowing live glide trail, sentence-start priors, English bigram context ranking, always-on next-word prediction bar, and local adaptive learning (`~/.config/touch-desktop/swype_user_lm.json`).
- **1-Tap Full 5-Row Hacker's Keyboard (`>_`)**: Dedicated numbers, symbols, `Fn` (`F1–F12`), `Esc`, `Tab`, `Ctrl`, `Alt`, `Win/Super`, `Ins`, `Del`, `Home`, `End`, `PgUp`, `PgDn`, and Arrow Keys (`◀ ▲ ▼ ▶`).
- **Gboard-Style Spacebar Cursor Swipe**: Drag 1 finger left/right on `◀ Space ▶` to move the typing cursor character-by-character.
- **Categorized Emoji Picker (`😊`)**: 5 scrollable touch categories.
- **Continuous Buffered Talk-to-Text (`Mic`)**: Streams phrases continuously until stopped (via `termux-speech-to-text` on Android/Termux).
- **App-Resizing X11 Struts**: Uses `_NET_WM_WINDOW_TYPE_DOCK` + `_NET_WM_STRUT_PARTIAL` so maximized apps resize cleanly above the keyboard instead of being covered.
- **Smart Auto-Open & Tap-Outside Dismiss**: Ignores scroll drags (`>12px`), auto-hides when tapping outside or when Android's native keyboard opens.

## Quick Install
```bash
./install.sh
```

## Requirements
- Python 3.9+ with `PyQt6`
- `libX11`, `libXfixes`, `libXtst`, `xprop`, `xdotool`
- Optional: `hunspell-en-us` (for expanded Swype vocabulary), `termux-api` (for `Mic` voice dictation on Android)
