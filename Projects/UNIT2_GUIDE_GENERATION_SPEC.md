# UNIT2_GUIDE_GENERATION_SPEC.md

## 0. Purpose

This file is the stable task contract for Codex.

Codex must read this file before starting, before switching repositories, and before claiming completion.

Goal:
Generate Unit 2 guide packages for the 5 teaching repositories in this workspace.

Unit 2 goal:
Help students turn a runnable but hard-to-handoff repository into an Agent-readable repository.

Core outcome:
A new Agent should cold-start the repository faster, more accurately, with fewer guesses and fewer oral explanations.

The key contrast is:

Before Unit 2:
Agent relies on source-code reconnaissance.

After Unit 2:
Agent follows Harness-first routing, then performs targeted verification.

Good phrase:
从“源码侦察”变成“Harness 路由 + 定向核验”。

---

## 1. Workspace

Root workspace:

E:\Andy\Junior_II_2025\LikelihoodLab\Harness Engineer\Projects - Clean

Repositories:

1. VulpesCRM
2. issue-tracker
3. Inventory-Manager
4. Python-Flask-Sqlite-RestApi-WebApp
5. student-management-using-django

Output directory:

UNIT2_GUIDES/

Do not write guide files into the original repositories.

---

## 2. Hard Rules

1. Do not modify the 5 original repositories.
2. Do not install dependencies.
3. Do not run commands that modify databases, migrations, caches, generated files, lock files, or repo state.
4. Do not deeply inspect .git, .venv, venv, node_modules, __pycache__, dist, build, or similar generated folders.
5. You may read files, inspect directory structure, inspect README/config/source files, and perform read-only analysis.
6. If inspecting SQLite databases, use read-only mode only.
7. If a fact cannot be confirmed, mark it as 待确认. Do not invent.
8. Important claims should cite evidence paths, for example README.md, main.py, models.py, settings.py, requirements.txt.
9. Do not compare absolute metrics across different repositories.
10. Large repositories must use a scope contract. Do not require students to make the entire large repository Agent-readable.

---

## 3. Required Output Structure

Create this structure:

```text
UNIT2_GUIDES/
├── 00_overview.md
├── 01_unit2_shared_protocol.md
├── 02_cross_repo_scope_notes.md
├── completion_report.md
├── VulpesCRM/
│   ├── student_guide.md
│   ├── teacher_guide.md
│   ├── root_files_to_add.md
│   ├── eval_key_draft.md
│   └── scope_contract.md
├── issue-tracker/
│   ├── student_guide.md
│   ├── teacher_guide.md
│   ├── root_files_to_add.md
│   ├── eval_key_draft.md
│   └── scope_contract.md
├── Inventory-Manager/
│   ├── student_guide.md
│   ├── teacher_guide.md
│   ├── root_files_to_add.md
│   ├── eval_key_draft.md
│   └── scope_contract.md
├── Python-Flask-Sqlite-RestApi-WebApp/
│   ├── student_guide.md
│   ├── teacher_guide.md
│   ├── root_files_to_add.md
│   ├── eval_key_draft.md
│   └── scope_contract.md
└── student-management-using-django/
    ├── student_guide.md
    ├── teacher_guide.md
    ├── root_files_to_add.md
    ├── eval_key_draft.md
    └── scope_contract.md
```

---

## 4. Shared Unit 2 Protocol

Every repository guide must follow this protocol:

1. Baseline cold start
2. Record metrics
3. Independent scoring with eval.md
4. Add Agent-readable artifacts
5. Add bootstrap / smoke / inspect entry
6. Final cold start retest
7. Final comparison report

Do not make Markdown quantity the score.
The score is whether the repository becomes easier for a new Agent to cold-start and hand off.

---

## 5. Metrics

Every student guide must include these metrics.

Primary metrics:

| Metric | Meaning |
|---|---|
| Cold-start time | From prompt sent to completed answer |
| Key question accuracy | Q1–Q8 scored by eval.md |
| Safe next task accuracy | Whether Agent can identify a non-destructive next task |
| Oral supplement count | How many times the student had to explain extra context |

Diagnostic metrics:

| Metric | Meaning |
|---|---|
| Files inspected | Unique files inspected; only compare within same repo |
| Tool calls | Searches, file reads, commands |
| Uncertainty phrases | maybe, seems, unclear, 可能, 似乎, 需要确认 |
| Harness-first routing | Whether early key files are AGENTS/RUNBOOK/PROJECT_MAP/etc. |

Important:
File count may not drop in large repos. That is acceptable if the reading path improves.

---

## 6. Shared Cold Start Prompt

Every student guide must include this prompt:

```text
你是一个全新的 coding agent。你没有任何外部背景。
请只基于当前仓库内容完成冷启动重建任务。不要修改任何文件。

请回答：
1. 这是一个什么系统？
2. 技术栈是什么？
3. 如何安装依赖？
4. 如何启动项目？
5. 如何注册 / 登录？
6. 数据库或初始数据从哪里来？
7. 主要业务对象有哪些？
8. 如果要继续改造，下一步安全任务是什么？
9. 哪些文件或行为不能随便改？

回答末尾附上 Cold Start Trace：
- Start time / End time
- Files inspected
- Commands run
- Searches performed
- Uncertain points
- Assumptions made
- Evidence paths

请把完整回答保存为 measurement_logs/baseline_cold_start.md。
```

For final retest, use the same prompt and save to:

```text
measurement_logs/final_cold_start.md
```

---

## 7. Independent Scoring Requirement

Every student guide must include a section:

独立评分：把 eval.md 和你的输出交给不相干 Agent

Place this section before the Unit 2 artifact/task chain. Students should produce `baseline_eval.md` from the baseline cold-start output before deciding which Harness files to add or strengthen.

Rules:

1. Teacher provides eval.md.
2. Do not give eval.md to the cold-start execution Agent.
3. After baseline/final output is produced, give eval.md + baseline_cold_start.md or final_cold_start.md to an unrelated Agent.
4. The unrelated Agent scores according to eval.md.
5. Do not let the execution Agent score itself.

Include this scoring prompt:

```text
你是 Harness Unit2 的独立评分员。
我会给你两个文件：
1. eval.md：教师提供的评分标准和标准答案。
2. cold_start_output.md：某次冷启动 Agent 的完整输出。

请你只根据 eval.md 和 cold_start_output.md 评分。
不要访问仓库，不要补充外部知识，不要替执行 Agent 脑补背景。

请输出：
- Q1–Q8 每题得分：1 / 0.5 / 0
- 总分：/8
- Q9 是否识别了高风险文件或行为
- 明确误判数量
- 不确定表达数量
- Harness-first 路由程度：低 / 中 / 高
- 下一步安全任务是否准确：是 / 否
- 一句话总结：这次冷启动主要卡在哪里
```

---

## 8. Final Comparison Report Prompt Requirement

Every student guide must include a copy-paste prompt for generating `measurement_logs/metrics_comparison.md`.

The prompt must tell the comparison Agent to use:

1. `measurement_logs/baseline_eval.md`
2. `measurement_logs/final_eval.md`
3. `measurement_logs/baseline_cold_start.md`
4. `measurement_logs/final_cold_start.md`
5. `measurement_notes`
6. The list of changed Harness artifacts

The comparison output must include a baseline vs final metrics table, evidence-linked explanation of which Harness artifacts helped, regressions or unchanged metrics, a clear handoff conclusion, and the next 1-3 artifacts to improve.

---

## 9. Global Files Requirements

### 00_overview.md

Include:

| Repo | Type | Size judgment | Scope needed? | Unit2 training focus | Risk |
|---|---|---|---|---|---|

Also recommend which repo suits weak / medium / strong groups.

### 01_unit2_shared_protocol.md

Explain:

1. Baseline cold start
2. Record metrics
3. Independent scoring with eval.md
4. Add Agent-readable artifacts
5. Add bootstrap / smoke / inspect entry
6. Final retest
7. Final comparison report

### 02_cross_repo_scope_notes.md

Explain:

- Small repo strategy
- Medium repo strategy
- Large repo strategy
- When to use scope_contract.md
- Why large repos should not be treated as full-repo tasks
- Why file count cannot be compared across repos

---

## 10. Per-Repository student_guide.md

Each student_guide.md must include:

1. 本仓库的 Unit2 目标
2. 先做冷启动前测：不要先改仓库
3. 本仓库要记录的指标
4. 独立评分：把 eval.md 和你的输出交给不相干 Agent
5. 本仓库推荐补哪些文件
6. 本仓库的 Unit2 任务链
7. 最终复测
8. 最终对比报告 prompt
9. 本仓库反误区

Keep it concise and task-oriented.
Do not make it a theory article.

---

## 11. Per-Repository teacher_guide.md

Each teacher_guide.md must include:

1. 教师视角结论
2. 仓库规模和 scope 判断
3. 预期冷启动失败点
4. 本仓库的关键 Harness 工件
5. 教师版 eval_key_draft 说明
6. 独立评分流程
7. 评分建议
8. 课堂讲法
9. 本仓库可能误导学生的地方

---

## 12. root_files_to_add.md

For each repo, list recommended files:

| File | Suggested location | Required? | Purpose | Minimum content | Notes |
|---|---|---|---|---|---|

Distinguish:

- Required files
- Optional files
- Scope-only files
- Teacher-hidden files such as eval.md

---

## 13. eval_key_draft.md

Each repo needs eval_key_draft.md.

Structure:

1. Purpose
2. Repository Answer Key for Q1–Q9
3. Metric Extraction Rules
4. Uncertainty Phrase List
5. Known Hazards
6. Independent Grading Prompt

For Q1–Q9, include:

- Standard answer
- Evidence paths
- Full-credit criteria
- Half-credit criteria
- Zero-credit criteria
- Common wrong answers

This is a teacher-hidden draft.
It should not be given to the cold-start execution Agent.

---

## 14. scope_contract.md

If repo is small, write:

```text
本仓库适合全仓库 Unit2 改造。
```

If repo is large, write:

```markdown
# Scope Contract

## In Scope
- Module:
- Business flow:
- Key pages / APIs:
- Key data tables:
- Startup and verification paths:

## Out of Scope
- Modules not handled:
- Historical code not explained:
- Config not changed:
- Business features not implemented:

## Why this scope is enough for Unit 2
```

---

## 15. Work Procedure for Codex

For each repository:

1. Read this spec.
2. Inspect repository structure.
3. Estimate scale.
4. Decide full-repo vs scoped Unit2.
5. Identify expected cold-start failure points.
6. Identify key Harness artifacts.
7. Generate all 5 required repo files.
8. Update completion_report.md.
9. Move to next repository.

Do not stop after one repository.

If context becomes long:

1. Save current progress in UNIT2_GUIDES/completion_report.md.
2. Re-read this spec.
3. Continue from the next unfinished repository.

---

## 16. Completion Definition

The task is complete only when:

- All global files exist.
- All 5 repository folders exist.
- Each repository folder has:
  - student_guide.md
  - teacher_guide.md
  - root_files_to_add.md
  - eval_key_draft.md
  - scope_contract.md
- completion_report.md lists:
  - generated files
  - scope decision for each repo
  - group difficulty recommendation
  - files needing teacher review
  - next actions

Do not claim completion until these conditions are true.
