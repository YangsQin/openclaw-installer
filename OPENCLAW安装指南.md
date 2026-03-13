# OpenClaw Windows 安装指南

## 方法一：一键安装（推荐）

1. 下载 `install-openclaw.bat`
2. 右键 → "以管理员身份运行"
3. 等待安装完成

## 方法二：手动安装

### 1. 安装 Node.js
下载并安装：https://nodejs.org/ (LTS 版本)

### 2. 安装 pnpm
打开 PowerShell 或 CMD，运行：
```bash
npm install -g pnpm
```

### 3. 安装 OpenClaw
```bash
npm install -g openclaw
```

### 4. 初始化配置
```bash
openclaw setup
```

按照提示配置：
- 登录账号
- 选择要连接的平台（飞书、Telegram等）
- 获取 API 密钥

### 5. 启动网关
```bash
openclaw gateway
```

## 常用命令

| 命令 | 说明 |
|------|------|
| `openclaw status` | 查看状态 |
| `openclaw configure` | 配置 |
| `openclaw gateway` | 启动网关 |
| `openclaw channels add` | 添加频道 |

## 文档

官网：https://docs.openclaw.ai

## 常见问题

### Q: 安装失败？
A: 尝试用管理员权限运行 CMD 或 PowerShell

### Q: 启动失败？
A: 检查配置是否正确，运行 `openclaw configure`
