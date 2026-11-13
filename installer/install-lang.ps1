# ACBR - 只安装简体中文语言包（不动程序本体）
# 注意：本文件必须保存为 UTF-8 with BOM

$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }

$Root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)

$esc = [char]34
$reLocale  = '(' + $esc + 'locale' + $esc + '\s*:\s*)' + $esc + '[^' + $esc + ']*' + $esc
$reLocaleR = '$1' + $esc + 'zh-CN' + $esc
$reExt  = '(' + $esc + 'loadExternalLocalizations' + $esc + '\s*:\s*)(true|false)'
$reExtR = '${1}true'

Write-Host ''
Write-Host '--- 检测 ACBR 安装位置 ---' -ForegroundColor Cyan
$candidates = @(
    (Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'Programs\ACBR'),
    (Join-Path ([Environment]::GetFolderPath('ProgramFiles')) 'ACBR'),
    'C:\ACBR'
)
$found = $null
foreach ($c in $candidates) {
    if (Test-Path (Join-Path $c 'ACBR Comic Book Reader.exe')) { $found = $c; break }
}
if ($found) {
    Write-Host ('  找到 ACBR: {0}' -f $found)
} else {
    Write-Host '  未在常规位置找到 ACBR（不影响装语言包，请确认程序已安装）' -ForegroundColor Yellow
}

Write-Host ''
Write-Host '--- 部署语言包 ---' -ForegroundColor Cyan
$ud = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'acbr-comic-book-reader'
$locdir = Join-Path $ud 'acbr-user-extensions\locales'
New-Item -ItemType Directory -Force -Path $locdir | Out-Null

$src = Join-Path $Root 'payload\zh-CN.json'
if (-not (Test-Path $src)) { Write-Host "[错误] 找不到 $src" -ForegroundColor Red; exit 1 }
$dst = Join-Path $locdir 'zh-CN.json'
Copy-Item $src $dst -Force
Write-Host ('  已部署: {0}' -f $dst)
Write-Host ('  大小:   {0:N1} KB' -f ((Get-Item $dst).Length/1KB))

Write-Host ''
Write-Host '--- 设置语言 ---' -ForegroundColor Cyan
$cfg = Join-Path $ud 'acbr.cfg'
if (Test-Path $cfg) {
    $running = Get-Process -Name 'ACBR Comic Book Reader' -ErrorAction SilentlyContinue
    if ($running) {
        Write-Host '  提示: ACBR 正在运行，退出后重新打开才会生效' -ForegroundColor Yellow
    }
    $bak = "$cfg.bak_before_zh"
    if (-not (Test-Path $bak)) {
        Copy-Item $cfg $bak -Force
        Write-Host ('  原配置已备份: {0}' -f $bak)
    }
    $raw = [IO.File]::ReadAllText($cfg, [Text.Encoding]::UTF8)
    $raw = [regex]::Replace($raw, $reLocale, $reLocaleR)
    $raw = [regex]::Replace($raw, $reExt, $reExtR)
    [IO.File]::WriteAllText($cfg, $raw, (New-Object Text.UTF8Encoding($false)))
    Write-Host '  已设置 locale=zh-CN, loadExternalLocalizations=true'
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
Write-Host '完成。请完全退出 ACBR 后重新打开，界面即为简体中文。' -ForegroundColor Green
exit 0
