# Unit 2 Shared Protocol

## 1. Baseline Cold Start

Before modifying the repository, ask a fresh Agent to cold-start from only the repository contents. The Agent must not receive teacher notes, eval keys, or oral context.

Use the shared cold-start prompt from each `student_guide.md` and save the complete response to `measurement_logs/baseline_cold_start.md`.

## 2. Record Metrics

Record primary metrics: cold-start time, Q1-Q8 key question accuracy, safe next task accuracy, and oral supplement count.

Record diagnostic metrics: files inspected, tool calls, uncertainty phrases, and whether the Agent used Harness-first routing.

## 3. Independent Scoring With `eval.md`

Do not let the cold-start execution Agent score itself. After the baseline cold-start output exists, give `eval.md`, the cold-start output, and `measurement_notes` to an unrelated Agent. `measurement_notes` should include baseline/final label, oral supplement count, and missing Start/End time if needed.

The independent scoring step appears before the artifact-building task chain in each student guide so students have a concrete baseline diagnosis before they start adding Harness files.

## 4. Add Agent-Readable Artifacts

Add only useful Harness artifacts: `AGENTS.md`, `RUNBOOK.md`, `PROJECT_MAP.md`, `ARCHITECTURE.md`, `DATA_MODEL.md`, `TASKS.md`, `SMOKE_TEST.md`, `KNOWN_RISKS.md`, and scoped flow/routing files when needed.

`eval.md` is not a student-created Harness artifact. It is a teacher-provided scoring file for the independent scoring Agent after the cold-start output exists.

The score is not Markdown quantity. The score is whether a new Agent cold-starts faster, more accurately, and with fewer guesses.

## 5. Add Bootstrap / Smoke / Inspect Entry

Each repo needs a safe route for a new Agent to verify basic understanding without destructive writes. This can be a documented `python app.py` path, a read-only route check, a shell-free smoke checklist, or a tiny inspect command if the class allows code changes.

## 6. Final Retest

Use the same cold-start prompt again after adding Harness artifacts. Save the answer to `measurement_logs/final_cold_start.md`.

Run the same independent scoring prompt again for `measurement_logs/final_cold_start.md` and save the result to `measurement_logs/final_eval.md`.

## 7. Final Comparison Report

Every student guide includes a copy-paste prompt for `measurement_logs/metrics_comparison.md`. The comparison Agent should use `baseline_eval.md`, `final_eval.md`, the two cold-start outputs, measurement notes, and the list of changed Harness artifacts.

Compare only within the same repository. Large repos may not reduce inspected file count; improvement can mean the first files inspected become Harness files and later source reads become targeted verification.

Do not score by Markdown quantity. Score whether the final cold start is faster, more accurate, less dependent on oral context, and more suitable for handoff to a new Agent.
