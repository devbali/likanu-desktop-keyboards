# Building for Windows

## Prerequisites

- Microsoft Keyboard Layout Creator (MSKLC) 1.4
  - Download from: https://www.microsoft.com/en-us/download/details.aspx?id=102134

## Building

1. Open Microsoft Keyboard Layout Creator
2. File → Load Source File → Select `CustomLayout.klc`
3. Project → Build DLL and Setup Package
4. The installer will be created in the output directory

## Manual Installation

If you don't have MSKLC:

1. Use the pre-built `CustomLayout.msi` (if provided)
2. Run as Administrator
3. Reboot
4. Go to Settings → Time & Language → Language
5. Add keyboard: CustomLayout

## Notes

- The `.klc` file can be edited in a text editor if you need to adjust mappings
- Shift+vowel combinations for macrons use Unicode combining characters
- Windows may require a reboot after installation
