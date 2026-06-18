# Hermes Desktop Shortcut Creator
# Creates admin Windows Terminal shortcut with official icon + superpowers auto-load
# Usage: powershell -ExecutionPolicy Bypass -File create-shortcut.ps1

$ErrorActionPreference = "Stop"

# ---- Config ----
$skills = "using-superpowers"
$shortcutName = "Hermes.lnk"
$desktop = [Environment]::GetFolderPath("Desktop")
$shortcutPath = Join-Path $desktop $shortcutName

# ---- Find hermes.exe ----
$hermesExe = "$env:LOCALAPPDATA\hermes\hermes-agent\venv\Scripts\hermes.exe"
if (-not (Test-Path $hermesExe)) {
    Write-Host "ERROR: hermes.exe not found at $hermesExe" -ForegroundColor Red
    Write-Host "Is Hermes installed? Run: curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash"
    exit 1
}
Write-Host "Found hermes.exe: $hermesExe"

# ---- Find icon ----
$iconPath = "$env:LOCALAPPDATA\hermes\hermes-agent\apps\desktop\assets\icon.ico"
if (-not (Test-Path $iconPath)) {
    Write-Host "WARNING: Official icon not found at $iconPath" -ForegroundColor Yellow
    Write-Host "Falling back to hermes.exe icon"
    $iconPath = "$hermesExe,0"
} else {
    $iconPath = "$iconPath,0"
    Write-Host "Found official icon: $iconPath"
}

# ---- Find Windows Terminal ----
$wtPath = "$env:LOCALAPPDATA\Microsoft\WindowsApps\wt.exe"
if (-not (Test-Path $wtPath)) {
    Write-Host "ERROR: Windows Terminal (wt.exe) not found" -ForegroundColor Red
    Write-Host "Install from Microsoft Store: https://aka.ms/terminal"
    exit 1
}

# ---- Build arguments ----
$arguments = "powershell -NoExit -Command `"$hermesExe -s $skills`""

# ---- Create shortcut ----
$WshShell = New-Object -ComObject WScript.Shell
$shortcut = $WshShell.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $wtPath
$shortcut.Arguments = $arguments
$shortcut.WorkingDirectory = $env:USERPROFILE
$shortcut.IconLocation = $iconPath
$shortcut.Save()

# ---- Set admin flag (byte 0x15, bit 0x20) ----
$bytes = [System.IO.File]::ReadAllBytes($shortcutPath)
$bytes[0x15] = $bytes[0x15] -bor 0x20
[System.IO.File]::WriteAllBytes($shortcutPath, $bytes)

Write-Host ""
Write-Host "Done!" -ForegroundColor Green
Write-Host "Shortcut: $shortcutPath"
Write-Host "Icon: official Hermes icon"
Write-Host "Skills: $skills"
Write-Host "Mode: admin Windows Terminal"
Write-Host ""
Write-Host "Double-click Hermes.lnk on your desktop to start."
