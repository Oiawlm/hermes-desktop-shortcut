# Hermes Desktop Shortcut

让你的 Hermes Agent 帮你一键创建漂亮的桌面快捷方式。

## 安装

```bash
hermes skills install Oiawlm/hermes-desktop-shortcut
```

## 使用

装好之后，对 Hermes 说：

> "帮我创建桌面快捷方式"

Agent 会问你要在哪个目录打开，然后全自动搞定。

## 效果

- Windows Terminal 界面（不是老控制台 conhost）
- 管理员模式
- 官方 Hermes 图标
- 启动时自动加载 `using-superpowers` skill

## 手动使用

也可以直接跑脚本：

```powershell
powershell -ExecutionPolicy Bypass -File setup.ps1 -WorkDir "D:\Download\Agent Vault"
```

## 前置条件

- Windows 10/11
- [Hermes Agent](https://hermes-agent.nousresearch.com) 已安装
- Windows Terminal（`winget install Microsoft.WindowsTerminal`）

## 许可

MIT
