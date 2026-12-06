[CmdletBinding()]
param()
$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
Set-Location $root
if (-not (Test-Path ".git")) { throw "当前目录不是 Git 仓库。" }
git status --short --branch
git diff --stat
$msg = Read-Host "提交说明（留空取消）"
if ([string]::IsNullOrWhiteSpace($msg)) { Write-Host "已取消。"; exit 0 }
Write-Host "`n请确认 .gitignore 已覆盖敏感文件。" -ForegroundColor Yellow
$stage = Read-Host "输入 STAGE 暂存全部变更"
if ($stage -cne "STAGE") { Write-Host "已取消。"; exit 0 }
git add -A
if ($LASTEXITCODE -ne 0) { throw "git add 失败。" }
Write-Host "`n已暂存文件：" -ForegroundColor Cyan
git diff --cached --name-only
git diff --cached --stat
$confirm = Read-Host "逐项检查暂存文件后输入 COMMIT 创建本地提交"
if ($confirm -cne "COMMIT") { Write-Host "未提交，暂存区保留。"; exit 0 }
git commit -m $msg
if ($LASTEXITCODE -ne 0) { throw "git commit 失败。" }
Write-Host "本地提交完成。未自动推送。" -ForegroundColor Green
git status --short --branch
