# 單向鏡像備份腳本：將本機專案同步至 Google 雲端硬碟（供備份與手機查詢）
$Source = "C:\114-116研究所\2027IEEE_ICELAND"
$Destination = "G:\我的雲端硬碟\2027IEEE_ICELAND"

if (-not (Test-Path $Destination)) {
    New-Item -ItemType Directory -Force -Path $Destination | Out-Null
}

# /MIR 鏡像同步（含子資料夾），排除 .git 與暫存檔
robocopy $Source $Destination /MIR /XD ".git" "__pycache__" /XF "*.tmp" "~$*" /R:2 /W:3 /NP

Write-Host "`n✅ 同步完成：$Source -> $Destination" -ForegroundColor Green
