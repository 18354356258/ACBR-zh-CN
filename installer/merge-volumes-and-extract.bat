@echo off
chcp 65001 >nul
setlocal
title ACBR 简体中文版 - 合并分卷

echo ============================================================
echo        ACBR 简体中文版 - 合并分卷并解压
echo ============================================================
echo.
echo  下载到的 4 个分卷必须放在同一个文件夹里（就是本文件所在位置）。
echo  本脚本会把它们合并成一个完整的 zip 并校验，然后解压。
echo.

cd /d "%~dp0"

set "BASE=ACBR_zh-CN_v3.26.3.zip"
set "OUT=%BASE%"

if not exist "%BASE%.001" (
    echo [错误] 找不到 %BASE%.001
    echo        请确认 4 个分卷都在本文件夹内。
    pause
    exit /b 1
)
if not exist "%BASE%.002" ( echo [错误] 缺少 .002 & pause & exit /b 1 )
if not exist "%BASE%.003" ( echo [错误] 缺少 .003 & pause & exit /b 1 )
if not exist "%BASE%.004" ( echo [错误] 缺少 .004 & pause & exit /b 1 )

echo [1/3] 合并分卷...
if exist "%OUT%" del /q "%OUT%"
copy /b "%BASE%.001"+"%BASE%.002"+"%BASE%.003"+"%BASE%.004" "%OUT%" >nul
if errorlevel 1 (
    echo [错误] 合并失败
    pause
    exit /b 1
)
for %%A in ("%OUT%") do echo       合并完成: %%~nxA  %%~zA 字节

echo.
echo [2/3] 校验完整性...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$h=(Get-FileHash -Algorithm SHA256 '%OUT%').Hash; Write-Host ('      实际 SHA256: ' + $h); if ($h -eq '81B86ABFD6B6912F474DC6075524420F4AF1BDA303DD3611AE1B482B60D298EC') { Write-Host '      校验通过' -ForegroundColor Green; exit 0 } else { Write-Host '      校验失败！文件可能下载不完整，请重新下载分卷。' -ForegroundColor Red; exit 1 }"
if errorlevel 1 (
    echo.
    pause
    exit /b 1
)

echo.
echo [3/3] 解压...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "Add-Type -AssemblyName System.IO.Compression.FileSystem; [IO.Compression.ZipFile]::ExtractToDirectory('%OUT%', (Get-Location).Path + '\ACBR_简体中文版'); Write-Host '      已解压到: ACBR_简体中文版\' -ForegroundColor Green"
if errorlevel 1 (
    echo [错误] 解压失败
    pause
    exit /b 1
)

echo.
echo ============================================================
echo  完成！
echo.
echo  下一步：进入 ACBR_简体中文版 文件夹，双击「安装中文版.bat」
echo ============================================================
echo.
pause
