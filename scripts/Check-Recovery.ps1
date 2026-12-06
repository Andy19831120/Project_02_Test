[CmdletBinding()]
param()
$ErrorActionPreference = "Continue"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
Set-Location $root
Write-Host "=== Codex Recovery Check ===" -ForegroundColor Cyan
Write-Host "Project: $root"
$files = @("AGENTS.md","PROJECT.md","TASK.md","HANDOFF.md","STATE.md","CHANGELOG.md",".gitignore")
foreach ($f in $files) {
    if (Test-Path (Join-Path $root $f)) { Write-Host "[OK] $f" -ForegroundColor Green }
    else { Write-Host "[MISSING] $f" -ForegroundColor Yellow }
}
if (Get-Command git -ErrorAction SilentlyContinue) {
    Write-Host "`n--- Git status ---"; git status --short --branch
    Write-Host "`n--- Recent commits ---"; git log -5 --oneline
    Write-Host "`n--- Remotes ---"; git remote -v
    Write-Host "`n--- Diff stat ---"; git diff --stat; git diff --cached --stat
} else { Write-Warning "Git not found." }
Write-Host "`nRead-only check complete. Untracked files are shown by git status." -ForegroundColor Green
