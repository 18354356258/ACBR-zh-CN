@echo off
chcp 65001 >nul
setlocal
title ACBR 简体中文版 - 一键安装
set "HERE=%~dp0"

echo ============================================================
echo        ACBR 漫画阅读器 简体中文版 - 一键安装
echo ============================================================
echo.
echo  本安装程序将完成以下操作：
echo    1. 解压 ACBR 3.26.3 到用户目录（免管理员权限）
echo    2. 创建桌面和开始菜单快捷方式
echo    3. 安装简体中文语言包
echo.
echo  安装位置: %%LOCALAPPDATA%%\Programs\ACBR
echo.
pause

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\setup.ps1"
if errorlevel 1 (
    echo.
    echo [错误] 安装失败，请查看上面的提示。
    pause
    exit /b 1
)

echo.
echo 安装完成！正在启动 ACBR...
timeout /t 2 >nul
start "" "%LOCALAPPDATA%\Programs\ACBR\ACBR Comic Book Reader.exe"
