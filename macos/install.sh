#!/bin/bash
set -e

echo "Installing Custom Keyboard Layout for macOS..."

# Check if running with sudo
if [ "$EUID" -ne 0 ]; then
  echo "Please run with sudo"
  exit 1
fi

# Create bundle structure
BUNDLE_DIR="/Library/Keyboard Layouts/CustomLayout.bundle/Contents"
mkdir -p "$BUNDLE_DIR"

# Copy keylayout file
cp CustomLayout.keylayout "$BUNDLE_DIR/"
echo "✓ Layout file installed"

# Create Info.plist
cat > "$BUNDLE_DIR/../Info.plist" << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleIdentifier</key>
    <string>com.custom.keyboardlayout.customlayout</string>
    <key>CFBundleName</key>
    <string>CustomLayout</string>
    <key>CFBundleVersion</key>
    <string>1.0</string>
</dict>
</plist>
EOF

echo "✓ Bundle created"
echo ""
echo "Installation complete!"
echo ""
echo "To activate:"
echo "1. Open System Preferences → Keyboard → Input Sources"
echo "2. Click + and search for 'CustomLayout'"
echo "3. Add it and select from the menu bar"
echo ""
echo "You may need to log out and log back in for changes to take effect."
