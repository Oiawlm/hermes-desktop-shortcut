# Hermes Desktop Shortcut

一键生成 Hermes Agent Windows 桌面快捷方式。Windows Terminal + 管理员模式 + 官方图标 + 自动加载 superpowers。

## 一条命令

```powershell
powershell -ExecutionPolicy Bypass -File setup.ps1 -WorkDir "D:\Download\Agent Vault"
```

只需要告诉脚本你的 Hermes 工作目录在哪，其他全自动。

## 效果

- Windows Terminal 界面（不是老控制台 conhost）
- 管理员模式
- 官方 Hermes 图标
- 启动时自动加载 `using-superpowers` skill

## 安装

```bash
hermes skills install Oiawlm/hermes-desktop-shortcut
```

或：

```bash
git clone https://github.com/Oiawlm/hermes-desktop-shortcut.git
```

## 前置条件

- Windows 10/11
- [Hermes Agent](https://hermes-agent.nousresearch.com) 已安装
- Windows Terminal（如未安装：`winget install Microsoft.WindowsTerminal`）

## 许可

MIT
