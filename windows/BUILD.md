# Windows Installation

## Modern Method (Recommended)

Uses AutoHotkey for a lightweight, modern approach.

### Quick Install

```powershell
# Run PowerShell as Administrator
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
.\Install.ps1
```

The script will:
1. Install AutoHotkey via winget (if not present)
2. Create and activate the custom layout
3. Set it to start automatically on login
4. Show a system tray icon for easy toggling

### Toggle Layouts

**Press `Ctrl+Shift+L`** to switch between:
- **Enabled**: Likanu custom characters
- **Disabled**: Normal QWERTY keyboard

The system tray icon shows the current state.

### Uninstall

```powershell
.\Install.ps1 -Uninstall
```

### Alternative: PowerToys Keyboard Manager

1. Install [PowerToys](https://learn.microsoft.com/windows/powertoys/install)
2. Open PowerToys Settings → Keyboard Manager
3. Import `CustomLayout.json`

## Legacy Method (MSKLC)

**Note:** MSKLC is discontinued and not recommended for modern Windows.

If you must use it:
1. Download MSKLC 1.4 from Microsoft
2. Load `CustomLayout.klc`
3. Build DLL and setup package

## Notes

- AutoHotkey runs in the background and uses minimal resources
- The layout activates immediately (no reboot needed)
- Compatible with Windows 10 and 11
- Ctrl+C, Ctrl+V, and other shortcuts remain functional
