[CmdletBinding()]
param()
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
Set-Location $root
Write-Host "=== Environment Check (read-only) ===" -ForegroundColor Cyan
Write-Host "Project: $root"
Write-Host "OS: $([System.Environment]::OSVersion.VersionString)"
Write-Host "PowerShell: $($PSVersionTable.PSVersion)"
foreach ($cmd in @("git","python","py","node","npm","dotnet","go","java")) {
    $found = Get-Command $cmd -ErrorAction SilentlyContinue
    if ($found) {
        $v = & $cmd --version 2>&1 | Select-Object -First 1
        Write-Host ("{0}: {1}" -f $cmd, $v)
    }
}
Write-Host "`nProject markers:"
foreach ($f in @("package.json","pyproject.toml","requirements.txt","Pipfile","Cargo.toml","go.mod","*.sln","*.csproj","pom.xml","build.gradle")) {
    $matches = Get-ChildItem -Path $root -Filter $f -File -ErrorAction SilentlyContinue
    foreach ($m in $matches) { Write-Host $m.Name }
}
Write-Host "`nNo files were modified." -ForegroundColor Green
