---
name: hermes-desktop-shortcut
description: Windows Hermes Agent desktop shortcut — one script, beautiful Windows Terminal, admin mode, auto-loads using-superpowers. Only needs a working directory path.
version: 2.0.0
author: Oiawlm
license: MIT
platforms: [windows]
---

# Hermes Desktop Shortcut

一键生成 Hermes Agent Windows 桌面快捷方式。一个脚本搞定一切。

## 效果

- Windows Terminal 界面（不是老控制台）
- 管理员模式（UAC 确认后启动）
- 官方 Hermes 图标
- 自动加载 using-superpowers skill

## 安装

```bash
hermes skills install Oiawlm/hermes-desktop-shortcut
```

或直接 clone：

```bash
git clone https://github.com/Oiawlm/hermes-desktop-shortcut.git
```

## 使用

一条命令，只需要指定工作目录：

```powershell
powershell -ExecutionPolicy Bypass -File setup.ps1 -WorkDir "D:\Download\Agent Vault"
```

脚本自动完成：
1. 设置 Windows Terminal 为系统默认终端（注册表）
2. 找到 hermes.exe
3. 找到官方图标
4. 创建桌面 Hermes.lnk（管理员模式 + WT + using-superpowers）

## 陷阱

- **需要 Windows Terminal**：如果系统没装，先 `winget install Microsoft.WindowsTerminal`
- **UAC 弹窗**：管理员模式每次双击都会弹 UAC 确认框
- **wt.exe TargetPath**：管理员模式用 wt.exe 当 TargetPath 而非 powershell.exe，因为 UAC 提权会绕过默认终端设置，掉回老控制台
