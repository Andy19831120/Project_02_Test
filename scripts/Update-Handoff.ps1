[CmdletBinding()]
param()
$ErrorActionPreference = "Stop"
$root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
Set-Location $root
$handoff = Join-Path $root "HANDOFF.md"
if (Test-Path $handoff) {
    $backup = "$handoff.bak-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
    Copy-Item -LiteralPath $handoff -Destination $backup
    Write-Host "已备份旧交接文件：$backup" -ForegroundColor Yellow
}
$branch = git branch --show-current 2>$null
$last = git log -1 --oneline 2>$null
$status = git status --short --branch 2>$null | Out-String
$files = git status --short 2>$null | Out-String
$date = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$content = @"
# 会话交接与恢复快照

- 更新时间：$date
- 项目路径：$root
- 当前分支：$branch
- 最近提交：$last

## 当前目标
请补充当前任务目标。

## 已完成工作
请补充本阶段已完成事项。

## 未提交修改（自动采集）
``````
$files
``````

## Git 状态（自动采集）
``````
$status
``````

## 验证结果
请补充实际运行的测试命令和结果。

## 未解决问题与风险
请补充。

## 下一步
1. 请补充下一步任务。

## 恢复要求
先只读检查项目文件和 Git 状态，不执行 reset、clean、覆盖或强制 checkout。先向用户汇报，再等待确认继续。
"@
[System.IO.File]::WriteAllText($handoff, $content, (New-Object System.Text.UTF8Encoding($true)))
Write-Host "HANDOFF.md 已更新。请打开文件补充目标、完成情况、验证结果和下一步。" -ForegroundColor Green
