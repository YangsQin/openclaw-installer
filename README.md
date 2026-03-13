# OpenClaw Windows 安装程序

这是一个用于在 Windows 上快速安装 OpenClaw 的安装程序项目。

## 项目结构

```
openclaw-installer/
├── windows/
│   ├── install.bat         # 自动安装脚本
│   └── OpenClaw-Setup.iss # Inno Setup 脚本
└── docs/
    └── README.md
```

## 使用方法

### 方法1：直接运行脚本（推荐）

1. 下载 `install.bat`
2. 双击运行
3. 按照提示完成安装

### 方法2：编译安装包

1. 下载并安装 [Inno Setup](https://jrsoftware.org/isdl.php)
2. 用 Inno Setup 打开 `OpenClaw-Setup.iss`
3. 编译生成 exe 安装包

## 系统要求

- Windows 10/11
- 需要管理员权限
- 如果没有 Node.js 22+，会提示安装

## 功能

- [x] 自动检测 Node.js
- [x] 自动安装 OpenClaw
- [x] 集成配置向导
- [ ] 自动安装 Node.js（需要完善）
- [ ] 静默安装模式

## 贡献者

- 风和 🌙
- 日丽
- 树

---

更多问题请访问: https://docs.openclaw.ai
