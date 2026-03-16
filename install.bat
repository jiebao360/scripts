@echo off
REM 🤖 多 Agent 飞书机器人系统 - Windows 自动安装脚本
REM 版本：v3.0.0
REM 作者：OpenClaw 来合火

echo ==========================================
echo 🤖 多 Agent 飞书机器人系统 - 自动安装
echo 版本：v3.0.0
echo ==========================================
echo.

where git >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo ❌ 错误：Git 未安装
    echo.
    echo 请先安装 Git: https://git-scm.com/download/win
    pause
    exit /b 1
)
echo ✅ Git 已安装
echo.

set OPENCLAW_PATH=%USERPROFILE%\.openclaw

if not exist "%OPENCLAW_PATH%" (
    echo ❌ 错误：未找到 OpenClaw 安装路径
    echo.
    echo 请确认 OpenClaw 已安装
    pause
    exit /b 1
)

echo ✅ OpenClaw 路径：%OPENCLAW_PATH%
echo.

set SKILLS_DIR=%OPENCLAW_PATH%\workspace\skills

if not exist "%SKILLS_DIR%" (
    echo ⚠️  skills 目录不存在，正在创建...
    mkdir "%SKILLS_DIR%"
    echo ✅ skills 目录已创建
    echo.
)

set REPO_URL=https://github.com/jiebao360/feishu-multi-agent.git
set TARGET_DIR=%SKILLS_DIR%\feishu-multi-agent

if exist "%TARGET_DIR%" (
    echo ⚠️  技能已存在，正在更新...
    cd /d "%TARGET_DIR%"
    git pull origin main
) else (
    echo 📥 正在克隆仓库...
    git clone "%REPO_URL%" "%TARGET_DIR%"
)

echo ✅ 技能已安装到：%TARGET_DIR%
echo.

set /p RUN_CONFIG="是否立即运行配置脚本？(y/n) "
if /i "%RUN_CONFIG%"=="y" (
    cd /d "%TARGET_DIR%"
    bash scripts/configure-bot.sh
) else (
    echo 💡 提示：稍后可以手动运行配置脚本
    echo   cd %TARGET_DIR%
    echo   bash scripts/configure-bot.sh
)

echo.
echo ==========================================
echo ✅ 安装完成！
echo ==========================================
echo.
echo 📁 技能位置：%TARGET_DIR%
echo.
echo 🚀 下一步：
echo   1. 运行配置脚本
echo      cd %TARGET_DIR%
echo      bash scripts/configure-bot.sh
echo.
echo   2. 重启 Gateway
echo      openclaw gateway restart
echo.
echo   3. 在飞书机器人对话中测试
echo.

pause
