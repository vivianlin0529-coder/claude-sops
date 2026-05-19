Write-Host "🚀 claude-sops 同步設定中..." -ForegroundColor Cyan

$target = "$HOME\claude-sops"

if (Test-Path $target) {
    Write-Host "✅ 已存在，直接更新..." -ForegroundColor Green
    Set-Location $target
    git pull
} else {
    Set-Location $HOME
    git clone https://github.com/vivianlin0529-coder/claude-sops.git
    Set-Location $target
    Write-Host "✅ Clone 完成！" -ForegroundColor Green
}

# 建立 PowerShell Profile alias
$profileDir = Split-Path $PROFILE
if (!(Test-Path $profileDir)) { New-Item -ItemType Directory -Path $profileDir -Force | Out-Null }
if (!(Test-Path $PROFILE)) { New-Item -ItemType File -Path $PROFILE -Force | Out-Null }

if (!(Select-String -Path $PROFILE -Pattern "sop-sync" -Quiet)) {
    Add-Content $PROFILE "`n# claude-sops 快速同步"
    Add-Content $PROFILE "function sop-sync { Set-Location `"$HOME\claude-sops`"; git pull; Write-Host '✅ 已同步最新 SOP' -ForegroundColor Green }"
    Write-Host "✅ 已加入指令: sop-sync" -ForegroundColor Green
}

Write-Host ""
Write-Host "📁 SOP 位置：$HOME\claude-sops" -ForegroundColor Yellow
Write-Host "🔄 以後同步只要輸入：sop-sync" -ForegroundColor Yellow
Write-Host "🌐 網頁版：https://vivianlin0529-coder.github.io/claude-sops/SOPs/islide-redesign-sop.html" -ForegroundColor Yellow
