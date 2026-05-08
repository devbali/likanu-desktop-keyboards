# Custom Keyboard Layout

A custom QWERTY-based keyboard layout with specialized character mappings for linguistic transcription.

## Character Mappings

### Mapped Letters
| Key | Output | Key | Output |
|-----|--------|-----|--------|
| f   | ¯      | a   | o      |
| p   | ʜ      | t   | ʌ      |
| k   | x      | w   | ɕ      |
| l   | ʋ      | j   | ɂ      |
| m   | ɞ      | n   | ƨ      |
| s   | ɤ      | h   | ɵ      |
| c   | ɛ      | i   | ı      |
| e   | ȷ      | u   | ſ      |
| o   | ʃ      |     |        |

**Unmapped letters output nothing:** q, r, y, d, g, z, x, v, b

### Punctuation
| Key | Output | Key | Output |
|-----|--------|-----|--------|
| "   | ｢      | "   | ｣      |
| {   | ‹      | }   | ›      |
| ,   | ､      | .   | :      |
| :   | –      | ?   | ≈      |
| !   | ʭ      |     |        |

### Shift + Vowels
| Key     | Output |
|---------|--------|
| Shift+A | ¯      |
| Shift+I | ¯ı     |
| Shift+E | ¯ȷ     |
| Shift+U | ¯ſ     |
| Shift+O | ¯ʃ     |

## Switching Between Layouts

- **Linux**: Use your desktop environment's keyboard indicator (GNOME/KDE/XFCE top panel) or `setxkbmap -layout us` to switch back
- **macOS**: Use the Input Source menu in the menu bar (flag icon) or `Cmd+Space`
- **Windows**: Press `Ctrl+Shift+L` to toggle between Likanu and normal QWERTY

## Installation

### Linux (X11)

```bash
cd linux
sudo cp custom-layout /usr/share/X11/xkb/symbols/
./install.sh
```

To activate:
```bash
setxkbmap -layout custom-layout
```

### macOS

```bash
cd macos
sudo cp CustomLayout.bundle /Library/Keyboard\ Layouts/
```

Then:
1. Open System Preferences → Keyboard → Input Sources
2. Click + and add "CustomLayout"
3. Select it from the menu bar

### Windows

**Modern method (AutoHotkey):**
```powershell
# Run PowerShell as Administrator
cd windows
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\Install.ps1
```

The layout will:
- Install AutoHotkey automatically if needed
- Run on startup
- Show a system tray icon
- **Toggle with Ctrl+Shift+L** to switch between Likanu and normal QWERTY

**Alternative:** Import `windows/CustomLayout.json` into PowerToys Keyboard Manager

See `windows/BUILD.md` for details.

## Building from Source

Each platform directory contains build/install scripts:
- **Linux**: `install.sh` (requires xkbcomp)
- **macOS**: `install.sh` (copies bundle)
- **Windows**: `Install-CustomLayout.ps1` (uses AutoHotkey)

## Uninstalling

- **Linux**: `setxkbmap -layout us && sudo rm /usr/share/X11/xkb/symbols/custom-layout`
- **macOS**: `sudo rm -rf /Library/Keyboard\ Layouts/CustomLayout.bundle`
- **Windows**: `.\Install-CustomLayout.ps1 -Uninstall`

## License

MIT
