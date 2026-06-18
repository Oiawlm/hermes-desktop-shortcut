# Hermes Desktop Shortcut

一键生成 Hermes Agent Windows 桌面快捷方式。

## 效果

- 管理员 Windows Terminal
- 官方 Hermes 图标
- 启动时自动加载 superpowers skill

## 安装

```bash
hermes skills install Oiawlm/hermes-desktop-shortcut
```

## 使用

加载 skill 后，对 Hermes 说"创建桌面快捷方式"即可。或者直接跑脚本：

```powershell
powershell -ExecutionPolicy Bypass -File scripts/create-shortcut.ps1
```

## 自定义

编辑 `scripts/create-shortcut.ps1`，修改 `$skills` 变量可以换成你想加载的 skill。

## 许可

MIT
