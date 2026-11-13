# ACBR 简体中文版 - 一键安装脚本
# 解压程序 + 建快捷方式 + 装语言包
# 注意：本文件必须保存为 UTF-8 with BOM，否则 PowerShell 5.1 会把中文读成乱码

$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$Zip  = Join-Path $Root 'ACBR_Windows.zip'
$Dest = Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'Programs\ACBR'
$ExeName = 'ACBR Comic Book Reader.exe'

$esc = [char]34
$reLocale  = '(' + $esc + 'locale' + $esc + '\s*:\s*)' + $esc + '[^' + $esc + ']*' + $esc
$reLocaleR = '$1' + $esc + 'zh-CN' + $esc
$reExt  = '(' + $esc + 'loadExternalLocalizations' + $esc + '\s*:\s*)(true|false)'
$reExtR = '${1}true'

Write-Host ''
Write-Host '--- 步骤 1/3: 检查安装包 ---' -ForegroundColor Cyan
if (-not (Test-Path $Zip)) {
    Write-Host "[错误] 找不到 $Zip" -ForegroundColor Red
    exit 1
}
Write-Host ('  安装包: {0:N1} MB' -f ((Get-Item $Zip).Length/1MB))

Write-Host ''
Write-Host '--- 步骤 2/3: 解压程序 ---' -ForegroundColor Cyan
$running = Get-Process -Name 'ACBR Comic Book Reader' -ErrorAction SilentlyContinue
if ($running) {
    Write-Host '  检测到 ACBR 正在运行，正在关闭...'
    $running | ForEach-Object { $_.Kill() }
    Start-Sleep -Seconds 3
}

if (Test-Path $Dest) {
    Write-Host '  目标目录已存在，覆盖程序文件（保留你的设置）...'
} else {
    New-Item -ItemType Directory -Force -Path $Dest | Out-Null
}

Add-Type -AssemblyName System.IO.Compression.FileSystem
$Tmp = Join-Path $env:TEMP ('acbr_setup_' + [guid]::NewGuid().ToString('N').Substring(0,8))
[IO.Compression.ZipFile]::ExtractToDirectory($Zip, $Tmp)
$Src = Get-ChildItem $Tmp -Directory | Select-Object -First 1
if (-not $Src) { Write-Host '[错误] 压缩包结构异常' -ForegroundColor Red; exit 1 }
Copy-Item -Path (Join-Path $Src.FullName '*') -Destination $Dest -Recurse -Force
Remove-Item $Tmp -Recurse -Force -ErrorAction SilentlyContinue
Write-Host ('  已解压到: {0}' -f $Dest)

$Exe = Join-Path $Dest $ExeName
if (-not (Test-Path $Exe)) { Write-Host '[错误] 主程序不存在，解压可能失败' -ForegroundColor Red; exit 1 }

$ws = New-Object -ComObject WScript.Shell
$links = @(
    (Join-Path ([Environment]::GetFolderPath('Desktop')) 'ACBR Comic Book Reader.lnk'),
    (Join-Path ([Environment]::GetFolderPath('Programs')) 'ACBR Comic Book Reader.lnk')
)
foreach ($lnk in $links) {
    $s = $ws.CreateShortcut($lnk)
    $s.TargetPath = $Exe
    $s.WorkingDirectory = $Dest
    $s.IconLocation = "$Exe,0"
    $s.Description = 'ACBR - Comic Book Reader (简体中文版)'
    $s.Save()
}
Write-Host '  已创建桌面和开始菜单快捷方式'

Write-Host ''
Write-Host '--- 步骤 3/3: 安装简体中文语言包 ---' -ForegroundColor Cyan
$ud = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'acbr-comic-book-reader'
$locdir = Join-Path $ud 'acbr-user-extensions\locales'
New-Item -ItemType Directory -Force -Path $locdir | Out-Null
$srcJson = Join-Path $Root 'payload\zh-CN.json'
if (-not (Test-Path $srcJson)) { Write-Host "[错误] 找不到 $srcJson" -ForegroundColor Red; exit 1 }
Copy-Item $srcJson (Join-Path $locdir 'zh-CN.json') -Force
Write-Host ('  语言包已部署: {0}' -f (Join-Path $locdir 'zh-CN.json'))

$cfg = Join-Path $ud 'acbr.cfg'
if (Test-Path $cfg) {
    $bak = "$cfg.bak_before_zh"
    if (-not (Test-Path $bak)) { Copy-Item $cfg $bak -Force }
    $raw = [IO.File]::ReadAllText($cfg, [Text.Encoding]::UTF8)
    $raw = [regex]::Replace($raw, $reLocale, $reLocaleR)
    $raw = [regex]::Replace($raw, $reExt, $reExtR)
    [IO.File]::WriteAllText($cfg, $raw, (New-Object Text.UTF8Encoding($false)))
    Write-Host '  已设置语言为简体中文（原配置已备份）'
} else {
    New-Item -ItemType Directory -Force -Path $ud | Out-Null
    $tpl = Join-Path $Root 'config\acbr.cfg.zh-CN'
    if (Test-Path $tpl) {
        Copy-Item $tpl $cfg -Force
    } else {
        $obj = [ordered]@{ locale = 'zh-CN'; loadExternalLocalizations = $true }
        ($obj | ConvertTo-Json) | Set-Content $cfg -Encoding UTF8
    }
    Write-Host '  已写入初始配置（首次启动即为中文）'
}

Write-Host ''
Write-Host '安装完成。' -ForegroundColor Green
exit 0
