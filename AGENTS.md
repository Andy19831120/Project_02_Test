# 项目开发规则

## 项目身份
- 项目编号：02
- 项目名称：项目测试
- 项目路径：E:\Codex-Workspace\Project_02_项目测试

## 全局规则继承
本项目遵循 `E:\Codex-Workspace\Global\AGENTS.md`。
Codex 不会仅因 Global 文件存在就自动读取它；以下标记区域是项目内实际生效的全局规则副本。
全局规则更新后，使用 `Tools\Sync-GlobalRules.ps1` 同步。请勿手工删除标记。

## 项目专属规则
- 修改前阅读 PROJECT.md、TASK.md、HANDOFF.md 和相关 docs。
- 遵循项目现有技术栈、架构、目录和测试命令。
- 不做无关重构，不擅自改变公开接口。
- 数据库、生产配置、外部服务和数据删除操作先说明风险并请求确认。
- 完成阶段任务后更新 TASK.md、HANDOFF.md、CHANGELOG.md。

## 工作区全局规则副本
<!-- WORKSPACE_GLOBAL_RULES_BEGIN -->
# Codex 工作区全局规则

适用范围：`E:\Codex-Workspace` 下所有项目。

## 安全与文件保护
- 修改前先检查当前路径、Git 分支、`git status --short --branch` 和相关文件。
- 保留所有未提交修改、未跟踪文件和本地配置。
- 未经用户明确授权，不执行 `git reset --hard`、`git clean -fd`、强制推送、批量删除或覆盖。
- 不把密码、Token、私钥、真实 `.env` 值或个人数据写入代码、日志、文档和 Git。
- 删除、覆盖、数据库迁移、生产环境操作前，先说明影响并请求确认。
- 不假设历史聊天记录仍可用；本地文件与 Git 状态才是项目事实来源。

## 任务执行
- 开始前阅读项目 `AGENTS.md`、`PROJECT.md`、`TASK.md`、`HANDOFF.md`。
- 复杂任务先制定计划，列出范围、验收标准、风险和验证方式。
- 优先最小范围修改，不做无关重构，不擅自改变公开接口。
- 需求有歧义、发现数据风险或无法验证关键假设时暂停并询问。
- 根据项目实际技术栈运行测试、Lint、类型检查和构建；不得虚报结果。

## 交付与交接
- 阶段完成后更新 `TASK.md`、`HANDOFF.md`、`CHANGELOG.md`。
- 汇报修改文件、验证命令与结果、未解决问题、风险和 Git 状态。
- 提交前检查暂存区文件列表，确认没有密钥、令牌、个人数据或不应提交的生成文件。

## 项目命名
项目目录格式：`Project_NN_项目名称`，NN 为两位流水号。
不要擅自重命名项目或复用已占用编号。
<!-- WORKSPACE_GLOBAL_RULES_END -->
