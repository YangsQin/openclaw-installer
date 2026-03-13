@echo off
chcp 65001 >nul
title OpenClaw 安装程序

echo ========================================
echo     OpenClaw Windows 一键安装脚本
echo ========================================
echo.

:: 检查 Node.js
echo [1/5] 检查 Node.js...
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 错误: 未安装 Node.js
    echo 请先安装 Node.js: https://nodejs.org/
    pause
    exit /b 1
)
echo 已安装 Node.js

:: 检查 pnpm
echo [2/5] 检查 pnpm...
pnpm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo 正在安装 pnpm...
    npm install -g pnpm
)
echo 已安装 pnpm

:: 安装 OpenClaw
echo [3/5] 安装 OpenClaw...
npm install -g openclaw

:: 初始化配置
echo [4/5] 初始化配置...
call openclaw setup

:: 完成
echo [5/5] 完成!
echo.
echo ========================================
echo 安装完成！
echo.
echo 启动命令: openclaw gateway
echo 配置命令: openclaw configure
echo.
echo 详细文档: https://docs.openclaw.ai
echo ========================================
echo.

pause
