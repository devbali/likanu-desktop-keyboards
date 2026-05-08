# Building a Proper Windows System Keyboard Layout

This creates a **real system keyboard** that appears in Windows Settings alongside other keyboards (just like "US", "US International", etc.).

## Method 1: Using Microsoft Keyboard Layout Creator (MSKLC)

### Download MSKLC
- Download from: https://www.microsoft.com/en-us/download/details.aspx?id=102134
- Or search "Microsoft Keyboard Layout Creator 1.4"
- Install on Windows (works on Windows 10/11 despite being old)

### Build Steps

1. Open **Microsoft Keyboard Layout Creator**
2. **File → Load Source File** → Select `likanu.klc`
3. **Project → Test Keyboard Layout** (optional - test before building)
4. **Project → Build DLL and Setup Package**
5. The installer will be created in a folder (usually in Documents)

### Install the Built Package

1. Navigate to the output folder (e.g., `likanu_amd64` or `likanu_i386`)
2. Run `setup.exe` **as Administrator**
3. Reboot (required for Windows to recognize the new layout)
4. After reboot:
   - Go to **Settings → Time & Language → Language & Region**
   - Click your language (e.g., English United States) → **Options**
   - Under **Keyboards**, click **Add a keyboard**
   - Find **Likanu Custom Layout** in the list
   - Select it

### Using the Keyboard

- Switch layouts: **Win + Space** or click the language indicator in the taskbar
- The layout will show as "Likanu Custom Layout" in the list
- Works system-wide, exactly like any built-in Windows keyboard

### Uninstall

1. **Settings → Time & Language → Language & Region**
2. Click your language → **Options** → **Keyboards**
3. Select **Likanu Custom Layout** → **Remove**
4. Or: **Control Panel → Programs → Uninstall** → Find "Likanu Custom Layout"

## Method 2: Use Pre-Built Installer (if provided)

If someone has built the installer and shared it:

1. Download `likanu_setup.exe` (or similar)
2. Run as Administrator
3. Reboot
4. Add via Settings as described above

## Method 3: KbdEdit (Commercial Alternative)

If MSKLC doesn't work or you want a modern tool:

- Download **KbdEdit** from http://www.kbdedit.com/
- Open `likanu.klc` or create from scratch
- Build and install

## Notes

- **MSKLC is old but still works** on Windows 10 and 11
- Once installed, it's a **real system keyboard** - no background processes
- Survives reboots, works in all apps including login screen
- Can be distributed as a single installer .exe
- Users can switch between layouts with Win+Space instantly

## Troubleshooting

**"Setup failed" or missing DLL errors:**
- Make sure you ran setup.exe as Administrator
- Try building for the correct architecture (x64 vs x86)
- Reboot and try again

**Layout doesn't appear after reboot:**
- Check Settings → Language → Options → Keyboards
- Make sure you added it after rebooting
- Try removing and re-adding your language

**Characters don't display:**
- Install a Unicode font (e.g., Arial Unicode MS, Noto Sans, DejaVu)
- Some IPA characters require proper font support
