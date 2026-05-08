#!/bin/bash
set -e

echo "Installing Custom Keyboard Layout for Linux (X11)..."

# Check if running with sudo
if [ "$EUID" -ne 0 ]; then
  echo "Please run as root or with sudo"
  exit 1
fi

# Copy layout file
cp custom-layout /usr/share/X11/xkb/symbols/
echo "✓ Layout file installed"

# Update XKB database
if [ -f /usr/share/X11/xkb/rules/evdev.xml ]; then
  echo "✓ XKB database found"
  echo ""
  echo "To activate the layout, run:"
  echo "  setxkbmap -layout custom-layout"
  echo ""
  echo "To make it permanent, add to ~/.profile or ~/.xprofile:"
  echo "  setxkbmap -layout custom-layout"
else
  echo "⚠ XKB database not found. You may need to manually configure."
fi

echo ""
echo "Installation complete!"
