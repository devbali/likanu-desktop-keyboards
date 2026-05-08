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
- **Windows** (system layout): **Win+Space** to switch between keyboards
- **Windows** (AutoHotkey method): **Ctrl+Shift+L** to toggle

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

1. Download [Microsoft Keyboard Layout Creator (MSKLC)](https://www.microsoft.com/en-us/download/details.aspx?id=102134)
2. Open MSKLC → File → Load Source File → `windows/likanu.klc`
3. Project → Build DLL and Setup Package
4. Run the generated `setup.exe` as Administrator
5. Reboot
6. Settings → Time & Language → Language → Options → Keyboards → Add → "Likanu Custom Layout"
7. Switch with **Win+Space**

See `windows/README.md` for detailed instructions and troubleshooting.

## Building from Source

Each platform directory contains build/install scripts:
- **Linux**: `install.sh` (requires xkbcomp)
- **macOS**: `install.sh` (copies bundle)
- **Windows**: Use MSKLC to build from `likanu.klc` (see `windows/README.md`)

## Uninstalling

- **Linux**: `setxkbmap -layout us && sudo rm /usr/share/X11/xkb/symbols/customlayout`
- **macOS**: `sudo rm -rf /Library/Keyboard\ Layouts/CustomLayout.bundle`
- **Windows**: Settings → Keyboards → Remove, or Control Panel → Uninstall Programs → "Likanu Custom Layout"

## License

MIT
