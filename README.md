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

```bash
cd windows
# Run as Administrator:
setup.exe
```

Or manually:
1. Run `CustomLayout.exe` to install
2. Reboot
3. Go to Settings → Time & Language → Language → Preferred languages
4. Click your language → Options → Add a keyboard → CustomLayout

## Building from Source

Each platform directory contains build scripts:
- **Linux**: `make` (requires xkbcomp)
- **macOS**: `build.sh` (requires Xcode)
- **Windows**: See `windows/BUILD.md` (requires Microsoft Keyboard Layout Creator)

## Uninstalling

- **Linux**: `setxkbmap -layout us && sudo rm /usr/share/X11/xkb/symbols/custom-layout`
- **macOS**: `sudo rm -rf /Library/Keyboard\ Layouts/CustomLayout.bundle`
- **Windows**: Control Panel → Programs → Uninstall CustomLayout

## License

MIT
