@echo off
chcp 65001 >nul
setlocal
title ACBR - 只安装简体中文语言包

echo ============================================================
echo        ACBR 简体中文语言包 - 快速安装
echo ============================================================
echo.
echo  适用于：已经装好 ACBR，只想让界面变成中文。
echo  不会重装或修改程序本体，只放语言包 + 改语言设置。
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\install-lang.ps1"
if errorlevel 1 (
    echo.
    echo [错误] 安装失败，请查看上面的提示。
    pause
    exit /b 1
)

echo.
pause
