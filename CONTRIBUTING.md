# Contributing

## Testing Your Changes

### Linux
```bash
cd linux
setxkbmap -layout custom-layout -print | xkbcomp - $DISPLAY
```

### macOS
After copying to `/Library/Keyboard Layouts/`, log out and back in to test.

### Windows
Use MSKLC's built-in test mode before building the installer.

## Character Reference

All Unicode codepoints used in this layout:

| Character | Unicode | Name |
|-----------|---------|------|
| ¯ | U+00AF | Macron |
| ı | U+0131 | Latin Small Letter Dotless I |
| ſ | U+017F | Latin Small Letter Long S |
| ƨ | U+01A8 | Latin Small Letter Tone Two |
| ȷ | U+0237 | Latin Small Letter Dotless J |
| ɂ | U+0242 | Latin Letter Glottal Stop |
| ɕ | U+0255 | Latin Small Letter C with Curl |
| ɛ | U+025B | Latin Small Letter Open E |
| ɞ | U+029E | Latin Small Letter Turned K |
| ɤ | U+0264 | Latin Small Letter Rams Horn |
| ɵ | U+0275 | Latin Small Letter Barred O |
| ʃ | U+0283 | Latin Small Letter Esh |
| ʋ | U+028B | Latin Small Letter V with Hook |
| ʌ | U+028C | Latin Small Letter Turned V |
| ʜ | U+029C | Latin Letter Small Capital H |
| ʭ | U+02AD | Latin Letter Bidental Percussive |
| ‹ | U+2039 | Single Left-Pointing Angle Quotation Mark |
| › | U+203A | Single Right-Pointing Angle Quotation Mark |
| – | U+2013 | En Dash |
| ≈ | U+2248 | Almost Equal To |
| ､ | U+FF64 | Halfwidth Ideographic Comma |

## Reporting Issues

Please include:
- Operating system and version
- Steps to reproduce
- Expected vs actual character output
