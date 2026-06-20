# Hermes Desktop Shortcut Creator
# Creates a beautiful Windows Terminal shortcut for Hermes Agent with admin mode.
# Automatically sets Windows Terminal as system default terminal.
# 
# Usage:
#   powershell -ExecutionPolicy Bypass -File setup.ps1 -WorkDir "D:\Download\Agent Vault"
#
# What it does:
#   1. Sets Windows Terminal as system default terminal (registry)
#   2. Finds hermes.exe and official icon
#   3. Creates desktop Hermes.lnk (admin mode, WT, using-superpowers)

param(
    [string]$WorkDir = ""
)

$ErrorActionPreference = "Stop"

# ---- Validate workdir ----
if ($WorkDir -eq "") {
    Write-Host "ERROR: -WorkDir is required" -ForegroundColor Red
    Write-Host "Usage: powershell -ExecutionPolicy Bypass -File setup.ps1 -WorkDir `"D:\Download\Agent Vault`""
    exit 1
}

if (-not (Test-Path $WorkDir)) {
    Write-Host "ERROR: Directory not found: $WorkDir" -ForegroundColor Red
    exit 1
}

$WorkDir = (Resolve-Path $WorkDir).Path
Write-Host "WorkDir: $WorkDir"

# ---- Config ----
$skills = "using-superpowers"
$shortcutName = "Hermes.lnk"
$desktop = [Environment]::GetFolderPath("Desktop")
$shortcutPath = Join-Path $desktop $shortcutName
$wtGuid = "{2EACA947-7F5F-4CFA-BA87-8F7FBEEFBE69}"

# ---- Step 1: Set Windows Terminal as default terminal ----
Write-Host ""
Write-Host "[1/4] Setting Windows Terminal as default terminal..." -ForegroundColor Cyan
New-Item -Path "HKCU:\Console\%%Startup" -Force | Out-Null
Set-ItemProperty -Path "HKCU:\Console\%%Startup" -Name "DelegationConsole" -Value $wtGuid -Type String
Set-ItemProperty -Path "HKCU:\Console\%%Startup" -Name "DelegationTerminal" -Value $wtGuid -Type String
Write-Host "  Windows Terminal is now the default terminal." -ForegroundColor Green

# ---- Step 2: Find hermes.exe ----
Write-Host "[2/4] Finding hermes.exe..." -ForegroundColor Cyan
$hermesExe = "$env:LOCALAPPDATA\hermes\hermes-agent\venv\Scripts\hermes.exe"
if (-not (Test-Path $hermesExe)) {
    Write-Host "ERROR: hermes.exe not found at $hermesExe" -ForegroundColor Red
    Write-Host "Install Hermes: curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash"
    exit 1
}
Write-Host "  Found: $hermesExe" -ForegroundColor Green

# ---- Step 3: Find wt.exe (Windows Terminal) ----
Write-Host "[3/4] Finding Windows Terminal..." -ForegroundColor Cyan
$wtExe = "$env:LOCALAPPDATA\Microsoft\WindowsApps\wt.exe"
if (-not (Test-Path $wtExe)) {
    Write-Host "ERROR: Windows Terminal not found. Install: winget install Microsoft.WindowsTerminal" -ForegroundColor Red
    exit 1
}
Write-Host "  Found: $wtExe" -ForegroundColor Green

# ---- Step 4: Create shortcut ----
Write-Host "[4/4] Creating desktop shortcut..." -ForegroundColor Cyan

# Find icon
$iconPath = "$env:LOCALAPPDATA\hermes\hermes-agent\apps\desktop\assets\icon.ico"
if (-not (Test-Path $iconPath)) {
    Write-Host "  WARNING: Official icon not found, using hermes.exe icon" -ForegroundColor Yellow
    $iconLocation = "$hermesExe,0"
} else {
    Write-Host "  Using official Hermes icon" -ForegroundColor Green
    $iconLocation = "$iconPath,0"
}

# Create .lnk with wt.exe as TargetPath
# Why wt.exe: when admin flag is set, powershell.exe bypasses WT delegation
# and opens in ugly conhost. wt.exe handles UAC internally and stays in WT.
$WshShell = New-Object -ComObject WScript.Shell
$shortcut = $WshShell.CreateShortcut($shortcutPath)
$shortcut.TargetPath = $wtExe
$shortcut.Arguments = "-d `"$WorkDir`" powershell.exe -NoExit -Command `"& '$hermesExe' -s $skills`""
$shortcut.WorkingDirectory = $WorkDir
$shortcut.IconLocation = $iconLocation
$shortcut.Save()

# Set admin flag (byte 0x15, bit 0x20)
$bytes = [System.IO.File]::ReadAllBytes($shortcutPath)
$bytes[0x15] = $bytes[0x15] -bor 0x20
[System.IO.File]::WriteAllBytes($shortcutPath, $bytes)

Write-Host "  Shortcut created: $shortcutPath" -ForegroundColor Green

# ---- Done ----
Write-Host ""
Write-Host "============================================" -ForegroundColor Green
Write-Host "  Hermes Desktop Shortcut — Ready!" -ForegroundColor Green
Write-Host "============================================" -ForegroundColor Green
Write-Host ""
Write-Host "  Shortcut : $shortcutPath"
Write-Host "  Terminal : Windows Terminal (admin mode)"
Write-Host "  WorkDir  : $WorkDir"
Write-Host "  Skills   : $skills"
Write-Host ""
Write-Host "  Double-click Hermes.lnk on your desktop."
Write-Host "  You'll see a UAC prompt — click Yes."
Write-Host ""
