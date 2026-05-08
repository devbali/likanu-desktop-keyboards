# Likanu Custom Keyboard Layout Installer for Windows
# Requires: Windows 10/11 with AutoHotkey or PowerToys

param(
    [switch]$Uninstall
)

$scriptName = "LikanuCustomLayout"
$ahkScript = @"
; Likanu Custom Keyboard Layout
; Auto-generated from CustomLayout.json

#NoEnv
#SingleInstance Force
SetTitleMatchMode 2

; Letter mappings
::f::¯
::a::o
::p::ʜ
::t::ʌ
::k::x
::w::ɕ
::l::ʋ
::j::ɂ
::m::ɞ
::n::ƨ
::s::ɤ
::h::ɵ
::c::ɛ
::i::ı
::e::ȷ
::u::ſ
::o::ʃ

; Unmapped letters (suppress output)
q::return
r::return
y::return
d::return
g::return
z::return
x::return
v::return
b::return

; Punctuation mappings
+'"'::｢  ; Shift+" -> ｢
+{::‹
+}::›
,::､
.:::
+;::–  ; Shift+; (colon) -> –
+/::≈  ; Shift+/ (?) -> ≈
+1::ʭ  ; Shift+1 (!) -> ʭ

; Shift + vowel mappings
+a::¯
+i::¯ı
+e::¯ȷ
+u::¯ſ
+o::¯ʃ

; Keep Ctrl, Alt, Win shortcuts working
^a::Send ^a
^c::Send ^c
^v::Send ^v
^x::Send ^x
^z::Send ^z
"@

$startupPath = "$env:APPDATA\Microsoft\Windows\Start Menu\Programs\Startup"
$ahkPath = "$env:ProgramFiles\AutoHotkey\AutoHotkey.exe"
$scriptPath = "$env:USERPROFILE\Documents\$scriptName.ahk"

if ($Uninstall) {
    Write-Host "Uninstalling Likanu Custom Layout..."
    Remove-Item "$startupPath\$scriptName.lnk" -ErrorAction SilentlyContinue
    Remove-Item $scriptPath -ErrorAction SilentlyContinue
    Get-Process | Where-Object { $_.Path -like "*$scriptName*" } | Stop-Process -Force
    Write-Host "✓ Uninstalled successfully"
    exit 0
}

# Check for AutoHotkey
if (-not (Test-Path $ahkPath)) {
    Write-Host "AutoHotkey not found. Installing via winget..."
    winget install --id=AutoHotkey.AutoHotkey -e --silent
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Failed to install AutoHotkey"
        Write-Host ""
        Write-Host "Please install AutoHotkey manually from:"
        Write-Host "https://www.autohotkey.com/download/"
        Write-Host ""
        Write-Host "Alternative: Use PowerToys Keyboard Manager"
        Write-Host "https://learn.microsoft.com/windows/powertoys/keyboard-manager"
        exit 1
    }
    
    # Refresh path
    $ahkPath = "$env:ProgramFiles\AutoHotkey\AutoHotkey.exe"
}

# Install script
Write-Host "Installing Likanu Custom Layout..."

# Save AHK script
$ahkScript | Out-File -FilePath $scriptPath -Encoding UTF8

# Create startup shortcut
$WScriptShell = New-Object -ComObject WScript.Shell
$Shortcut = $WScriptShell.CreateShortcut("$startupPath\$scriptName.lnk")
$Shortcut.TargetPath = $ahkPath
$Shortcut.Arguments = "`"$scriptPath`""
$Shortcut.WorkingDirectory = "$env:USERPROFILE\Documents"
$Shortcut.Description = "Likanu Custom Keyboard Layout"
$Shortcut.Save()

# Start the script now
Start-Process $ahkPath -ArgumentList "`"$scriptPath`""

Write-Host "✓ Installation complete!"
Write-Host ""
Write-Host "The layout is now active and will start automatically on login."
Write-Host ""
Write-Host "To uninstall: .\Install-CustomLayout.ps1 -Uninstall"
