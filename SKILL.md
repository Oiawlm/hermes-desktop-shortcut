---
name: hermes-desktop-shortcut
description: Use when user wants to create a Windows desktop shortcut for Hermes Agent — triggers on phrases like "创建桌面快捷方式", "生成Hermes图标", "放桌面", "desktop shortcut", or after fresh Hermes install. Creates admin Windows Terminal shortcut with official icon and auto-loaded superpowers skill.
version: 1.0.0
author: Oiawlm
license: MIT
platforms: [windows]
---

# Hermes Desktop Shortcut

一键生成 Hermes Agent 桌面快捷方式：管理员 Windows Terminal + 官方图标 + 自动加载 superpowers。

## 什么时候用

- 刚装完 Hermes，桌面上没有快捷方式
- 换电脑/重装系统后恢复桌面快捷方式
- 快捷方式图标丢了或坏了
- 想和别人用一样的 Hermes 桌面快捷方式

## 怎么用

直接跑脚本：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/create-shortcut.ps1
```

脚本自动完成：
1. 找到 hermes.exe 路径
2. 找到官方 icon.ico
3. 在桌面创建 .lnk 快捷方式
4. 设为管理员权限运行
5. 启动参数加上 `-s using-superpowers`

## 效果

双击桌面 `Hermes.lnk` → 管理员 Windows Terminal 打开 → Hermes 启动并自动加载 superpowers skill。

## 自定义

如果想加载不同的 skill，改脚本里的 `$skills` 变量就行。默认是 `using-superpowers`。
