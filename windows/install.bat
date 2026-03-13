@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

title OpenClaw 安装助手
color 0a

echo ========================================
echo      OpenClaw 自动安装程序
echo ========================================
echo.

:: 获取管理员权限
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [提示] 请以管理员身份运行此脚本
    echo 右键点击 "以管理员身份运行"
    pause
    exit /b 1
)

:: 检测Node.js
where node >nul 2>nul
if %errorlevel% equ 0 (
    goto :check_version
)

echo [步骤 0/4] 未检测到 Node.js
echo.
echo 正在尝试自动安装 Node.js 22...
echo.

:: 下载并安装 Node.js
set "NODE_URL=https://nodejs.org/dist/v22.14.0/node-v22.14.0-x64.msi"
set "NODE_FILE=%temp%\node-v22.14.0-x64.msi"

echo 下载 Node.js LTS...
powershell -Command "Invoke-WebRequest -Uri '%NODE_URL%' -OutFile '%NODE_FILE%'"

if not exist "%NODE_FILE%" (
    echo [错误] 下载失败，请检查网络连接
    echo 请手动访问 https://nodejs.org 下载安装
    pause
    exit /b 1
)

echo 安装 Node.js...
msiexec /i "%NODE_FILE%" /quiet /norestart

:: 等待安装完成
echo 等待 Node.js 安装完成...
timeout /t 10 /nobreak >nul

:: 刷新环境变量
set "PATH=%PATH%;C:\Program Files\nodejs"

:check_version
:: 检测Node.js版本
for /f "tokens=*" %%i in ('node --version 2^>nul') do set NODE_VERSION=%%i

if not defined NODE_VERSION (
    echo [错误] Node.js 未正确安装
    echo 请重启后重新运行此脚本
    pause
    exit /b 1
)

echo [✓] 检测到 Node.js %NODE_VERSION%

:: 检查版本号 (需要22+)
echo %NODE_VERSION% | findstr /R "v2[2-9]" >nul
if %errorlevel% neq 0 (
    echo [警告] Node.js 版本 %NODE_VERSION% 过低
    echo 需要 22.x 或更高版本
    echo 请访问 https://nodejs.org 升级
    pause
    exit /b 1
)

echo.
echo ========================================
echo [步骤 1/4] 安装 OpenClaw...
echo ========================================
echo.

call npm install -g openclaw@latest

if %errorlevel% neq 0 (
    echo [错误] 安装失败，请检查网络连接
    pause
    exit /b 1
)

echo.
echo ========================================
echo [步骤 2/4] 安装完成！
echo ========================================
echo.

echo [步骤 3/4] 首次配置...
echo.
echo 接下来会打开配置向导
echo 如果不想现在配置，可以按 Ctrl+C 跳过
echo.
timeout /t 5 /nobreak >nul

call openclaw configure

echo.
echo ========================================
echo [步骤 4/4] 安装完成！
echo ========================================
echo.
echo 恭喜！OpenClaw 已安装完成
echo.
echo 常用命令:
echo   openclaw status     - 查看状态
echo   openclaw dashboard  - 打开控制台
echo   openclaw help       - 查看帮助
echo.
echo 文档: https://docs.openclaw.ai
echo.

pause
