---
name: hermes-desktop-shortcut
description: Use when user wants to create a Windows desktop shortcut for Hermes Agent — triggers on phrases like "创建桌面快捷方式", "桌面快捷键", "desktop shortcut", "终端太丑", "界面不好看", or after fresh Hermes install. Creates a beautiful Windows Terminal shortcut with admin mode, official icon, and auto-loaded superpowers skill.
version: 2.0.0
author: Oiawlm
license: MIT
platforms: [windows]
---

# Hermes Desktop Shortcut

When the user asks for a desktop shortcut, follow these steps.

## Step 1: Ask for working directory

If the user didn't specify a working directory, ask:

> "Which folder should Hermes start in? (e.g., D:\Download\Agent Vault)"

## Step 2: Run the setup script

```powershell
powershell -ExecutionPolicy Bypass -File scripts/setup.ps1 -WorkDir "<user's path>"
```

The script automatically:
- Sets Windows Terminal as system default terminal (registry)
- Finds hermes.exe and official icon
- Creates desktop `Hermes.lnk` with admin mode, WT interface, and `using-superpowers` auto-load

## Step 3: Confirm

Tell the user:
- Shortcut created on desktop
- Double-click to launch (UAC prompt will appear)
- Opens in Windows Terminal (not ugly conhost)

## Pitfalls

- Windows Terminal must be installed (`winget install Microsoft.WindowsTerminal` if missing)
- Admin mode means UAC prompt on every launch — expected behavior
- The script uses `wt.exe` as TargetPath (not powershell.exe) because admin flag + powershell.exe = conhost bypass

## Reference

Repo: https://github.com/Oiawlm/hermes-desktop-shortcut
