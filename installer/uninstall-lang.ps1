# ACBR - 卸载简体中文语言包，还原英文界面
# 注意：本文件必须保存为 UTF-8 with BOM

$ErrorActionPreference = 'Stop'
try { [Console]::OutputEncoding = [Text.Encoding]::UTF8 } catch { }

$esc = [char]34
$reLocale  = '(' + $esc + 'locale' + $esc + '\s*:\s*)' + $esc + '[^' + $esc + ']*' + $esc
$reLocaleR = '$1' + $esc + 'en' + $esc
$reExt  = '(' + $esc + 'loadExternalLocalizations' + $esc + '\s*:\s*)(true|false)'
$reExtR = '${1}false'

$ud = Join-Path ([Environment]::GetFolderPath('ApplicationData')) 'acbr-comic-book-reader'
$dst = Join-Path $ud 'acbr-user-extensions\locales\zh-CN.json'

Write-Host ''
Write-Host '--- 移除语言包 ---' -ForegroundColor Cyan
if (Test-Path $dst) {
    Remove-Item $dst -Force
    Write-Host ('  已删除: {0}' -f $dst)
} else {
    Write-Host '  语言包本来就不在，跳过'
}

Write-Host ''
Write-Host '--- 还原语言设置 ---' -ForegroundColor Cyan
$cfg = Join-Path $ud 'acbr.cfg'
if (Test-Path $cfg) {
    $raw = [IO.File]::ReadAllText($cfg, [Text.Encoding]::UTF8)
    $raw = [regex]::Replace($raw, $reLocale, $reLocaleR)
    $raw = [regex]::Replace($raw, $reExt, $reExtR)
    [IO.File]::WriteAllText($cfg, $raw, (New-Object Text.UTF8Encoding($false)))
    Write-Host '  已恢复为英文（locale=en，外部语言加载关闭）'
} else {
    Write-Host '  未找到配置文件，无需处理'
}

Write-Host ''
Write-Host '完成。重新打开 ACBR 即为英文界面。' -ForegroundColor Green
exit 0
