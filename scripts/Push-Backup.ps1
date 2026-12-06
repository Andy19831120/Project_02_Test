[CmdletBinding()]
param()
$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
Set-Location $root
if (-not (Test-Path ".git")) { throw "当前目录不是 Git 仓库。" }
$remotes = git remote
if ($LASTEXITCODE -ne 0 -or -not $remotes) { throw "尚未配置 Git 远程仓库。请先确认私有仓库地址。" }
Write-Host "当前远程仓库：" -ForegroundColor Cyan
git remote -v
Write-Host "`n当前状态：" -ForegroundColor Cyan
git status --short --branch
Write-Host "`n即将推送当前分支到 origin。请先确认 origin 是你的私有仓库，且本地提交不含秘密。" -ForegroundColor Yellow
$confirm = Read-Host "输入 PUSH 确认"
if ($confirm -cne "PUSH") { Write-Host "已取消，未推送。"; exit 0 }
$branch = git branch --show-current
if (-not $branch) { throw "无法确定当前分支。" }
git push -u origin $branch
if ($LASTEXITCODE -ne 0) { throw "推送失败，请检查远程地址、权限和分支状态。" }
Write-Host "推送完成。" -ForegroundColor Green
