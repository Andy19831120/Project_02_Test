[CmdletBinding()]
param()
$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
Set-Location $root
$candidates = @()
if (Test-Path "package.json") {
    try {
        $pkg = Get-Content "package.json" -Raw | ConvertFrom-Json
        if ($pkg.scripts.test) { $candidates += "npm test" }
    } catch { Write-Warning "无法解析 package.json。" }
}
if ((Test-Path "pyproject.toml") -or (Test-Path "pytest.ini") -or (Test-Path "tests")) {
    if (Get-Command pytest -ErrorAction SilentlyContinue) { $candidates += "pytest" }
    elseif (Get-Command python -ErrorAction SilentlyContinue) { $candidates += "python -m pytest" }
}
if (Get-ChildItem -Path $root -Filter "*.sln" -File -ErrorAction SilentlyContinue) { $candidates += "dotnet test" }
if (Test-Path "go.mod") { $candidates += "go test ./..." }

if (-not $candidates) {
    Write-Warning "未识别到测试命令。请根据 PROJECT.md / docs/TESTING.md 手动配置。"
    exit 0
}
Write-Host "识别到以下候选测试命令：" -ForegroundColor Cyan
$candidates | ForEach-Object { Write-Host " - $_" }
Write-Host "自动识别不保证命令适合当前项目，请先确认。" -ForegroundColor Yellow
$go = Read-Host "输入 RUN 执行第一条候选命令，其他输入取消"
if ($go -cne "RUN") { Write-Host "已取消，未执行测试。"; exit 0 }

$cmd = $candidates[0]
switch -Regex ($cmd) {
    '^npm test$' { npm test; $code = $LASTEXITCODE }
    '^pytest$' { pytest; $code = $LASTEXITCODE }
    '^python -m pytest$' { python -m pytest; $code = $LASTEXITCODE }
    '^dotnet test$' { dotnet test; $code = $LASTEXITCODE }
    '^go test ./\.\.\.$' { go test ./...; $code = $LASTEXITCODE }
}
if ($code -ne 0) { throw "测试命令失败，退出码：$code" }
Write-Host "候选测试命令执行成功：$cmd" -ForegroundColor Green
