# Likanu Custom Keyboard Layout Installer for Windows
# Requires: Windows 10/11 with AutoHotkey

param(
    [switch]$Uninstall
)

$scriptName = "LikanuCustomLayout"
$startupPath = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
$ahkPath = "$env:ProgramFiles\AutoHotkey\v2\AutoHotkey64.exe"
$ahkPathV1 = "$env:ProgramFiles\AutoHotkey\AutoHotkey.exe"
$scriptSource = "$PSScriptRoot\LikanuLayout.ahk"
$scriptDest = "$env:USERPROFILE\Documents\$scriptName.ahk"

if ($Uninstall) {
    Write-Host "Uninstalling Likanu Custom Layout..."
    Remove-Item "$startupPath\$scriptName.lnk" -ErrorAction SilentlyContinue
    Remove-Item $scriptDest -ErrorAction SilentlyContinue
    Get-Process | Where-Object { $_.ProcessName -like "*AutoHotkey*" -and $_.Path -like "*$scriptName*" } | Stop-Process -Force -ErrorAction SilentlyContinue
    Write-Host "✓ Uninstalled successfully"
    exit 0
}

# Check for AutoHotkey
if (-not (Test-Path $ahkPath) -and -not (Test-Path $ahkPathV1)) {
    Write-Host "AutoHotkey not found. Installing via winget..."
    winget install --id=AutoHotkey.AutoHotkey -e --silent
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Failed to install AutoHotkey"
        Write-Host ""
        Write-Host "Please install AutoHotkey manually from:"
        Write-Host "https://www.autohotkey.com/download/"
        exit 1
    }
    
    Start-Sleep -Seconds 2
}

# Find AutoHotkey executable
if (Test-Path $ahkPath) {
    $ahkExe = $ahkPath
} elseif (Test-Path $ahkPathV1) {
    $ahkExe = $ahkPathV1
} else {
    Write-Host "❌ AutoHotkey installation not found after install attempt"
    exit 1
}

Write-Host "Installing Likanu Custom Layout..."

# Copy AHK script
Copy-Item $scriptSource -Destination $scriptDest -Force

# Create startup shortcut
$WScriptShell = New-Object -ComObject WScript.Shell
$Shortcut = $WScriptShell.CreateShortcut("$startupPath\$scriptName.lnk")
$Shortcut.TargetPath = $ahkExe
$Shortcut.Arguments = "`"$scriptDest`""
$Shortcut.WorkingDirectory = "$env:USERPROFILE\Documents"
$Shortcut.Description = "Likanu Custom Keyboard Layout"
$Shortcut.Save()

# Start the script now
Start-Process $ahkExe -ArgumentList "`"$scriptDest`""

Write-Host "✓ Installation complete!"
Write-Host ""
Write-Host "The layout is now active! Look for the system tray icon."
Write-Host ""
Write-Host "Toggle layout: Ctrl+Shift+L"
Write-Host "  - Enabled: Likanu custom characters"
Write-Host "  - Disabled: Normal QWERTY"
Write-Host ""
Write-Host "To uninstall: .\Install.ps1 -Uninstall"
