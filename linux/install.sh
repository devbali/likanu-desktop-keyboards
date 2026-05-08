#!/bin/bash
set -e

echo "Installing Custom Keyboard Layout for Linux (X11)..."

# Check if running with sudo
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root or with sudo"
  exit 1
fi

# Copy layout file
cp custom-layout /usr/share/X11/xkb/symbols/customlayout
echo "✓ Layout file installed"

# Register in XKB database
if [ -f /usr/share/X11/xkb/rules/evdev.xml ]; then
  # Check if already registered
  if grep -q "<name>customlayout</name>" /usr/share/X11/xkb/rules/evdev.xml; then
    echo "✓ Already registered in XKB database"
  else
    echo "Registering layout in XKB database..."
    # Backup
    cp /usr/share/X11/xkb/rules/evdev.xml /usr/share/X11/xkb/rules/evdev.xml.bak
    
    # Find the closing </layoutList> tag and insert before it
    sed -i '/<\/layoutList>/i\  <layout>\n    <configItem>\n      <name>customlayout</name>\n      <shortDescription>Likanu</shortDescription>\n      <description>Likanu Custom Layout</description>\n      <languageList>\n        <iso639Id>eng</iso639Id>\n      </languageList>\n    </configItem>\n  </layout>' /usr/share/X11/xkb/rules/evdev.xml
    
    echo "✓ Registered in XKB database"
  fi
  
  echo ""
  echo "The layout is now available in your desktop environment's keyboard settings!"
  echo ""
  echo "To activate immediately:"
  echo "  setxkbmap -layout customlayout"
  echo ""
  echo "Or add it via GUI:"
  echo "  - GNOME: Settings → Keyboard → Input Sources → + → Search 'Likanu'"
  echo "  - KDE: System Settings → Input Devices → Keyboard → Layouts → Add"
  echo "  - XFCE: Settings → Keyboard → Layout → Add"
else
  echo "⚠ XKB database not found. Manual configuration needed."
fi

echo ""
echo "Installation complete!"
