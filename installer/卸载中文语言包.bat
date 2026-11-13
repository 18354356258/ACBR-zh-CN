@echo off
chcp 65001 >nul
setlocal
title ACBR - 卸载中文语言包

echo ============================================================
echo        ACBR 简体中文语言包 - 卸载 / 还原英文
echo ============================================================
echo.
echo  这会移除中文语言包，并把界面语言恢复为英文。
echo  不会删除 ACBR 程序本体和你的阅读记录。
echo.

powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0tools\uninstall-lang.ps1"
echo.
pause
