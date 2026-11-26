# Unit 3 Assignment Rubric: Triangulated K/M/R/I Assessment

> **Intent.** Define the final Unit 3 assignment score inside the evidence-assessment package. This rubric separates output correctness from learner attribution and uses assignment output, Agent session, and reflection evidence only after source-level analysis and triangulation.
>
> **Version:** 0.2.0  
> **Date:** 2026-09-21  
> **Status:** M1-M4 added as universal, session-led numeric dimensions; Unit 3 cohort recalculated under this version.

## Source hierarchy

The teaching guides are the content authority. This file is the assessment authority for both output-source ratings and the triangulated Unit 3 assignment score.

| Layer | Source | Authority |
|---|---|---|
| Teaching content | `../../../Unit3_guides/00_overview.md` | Unit 3 purpose, baseline/final comparison, core artifacts, one-active-feature rule |
| Teaching content | `../../../Unit3_guides/03_task_scope_permission_reference_v0531.md` | Feature states, finish evidence, scope contract, permission classes, trace fields, control tradeoffs |
| Teaching application | `../../../Unit3_guides/*_u3/u3_student.md` and `u3_eval.md` | Project-specific task, evidence, comparison, and evaluation conditions |
| Assessment rules | `../../ai_augmented_expertise_assessment/references/evidence_model.md`, `../../profiles/harness_engineering/construct_rules.md` | Provenance, independence, attribution, opportunity, and construct boundaries |
| Final scoring | This file | K/M/R/I dimensions, anchors, triangulation, and final score rules |
| Output source scoring | This file | Output ratings use K3.1-K3.8 and remain distinct from learner-level evidence strength |

If a rubric statement conflicts with a teaching guide, the guide wins and this rubric must be revised. A rubric dimension is an operationalization of the teaching requirement, not additional course content.

## Assignment evidence boundary

The assignment compares an unconstrained baseline with a constrained final run. The final score concerns the student's submitted assignment evidence, not generic knowledge or stable personality.

Required channels:

| Channel | What it can establish | Main limit |
|---|---|---|
| Assignment output | Correctness and completeness of the applied control system | Cannot alone establish who selected, understood, or justified the controls |
| Agent session / task trace | Learner attribution, decisions, corrections, refusals, and execution episodes | Agent-led behavior and forwarded scaffold text are not learner reasoning |
| Reflection / comparison | Mechanism, conditions, tradeoffs, and prospective transfer | Retrospective or derivative text is not independent confirmation |

Use `NE` when a channel is missing, partial, or has no preserved opportunity to answer the item. `NE` is not a score and must not be converted to zero merely to create a total.

## Score model

The rubric has four parallel construct vectors. Do not combine them into a global ability score, Core score, grade, or average.

- K: `K3.1-K3.8`, eight dimensions × 2 = 16 points.
- M: `M1-M4`, four universal dimensions × 2 = 8 points.
- R: `R3.1-R3.4`, four dimensions × 2 = 8 points.
- I: `I3.1-I3.2`, two dimensions × 2 = 4 points.

Every dimension has only three scored levels: `2 / 1 / 0`.

| Score | Meaning |
|---:|---|
| 2 | Established by direct, task-specific evidence with the required reasoning or behavior visible. |
| 1 | Partially established; one essential link is indirect, incomplete, dependent, or requires evaluator reconstruction. |
| 0 | Not established despite sufficient coverage and opportunity, materially incorrect, or contradicted by direct evidence. |
| NE | Coverage or opportunity is insufficient to assign a final numeric score. |

## M: Hybrid Metacognitive Regulation

M1-M4 are universal across Harness Engineering units. Unit 3 determines the task, signal, and control being regulated; it does not redefine M.

### Frequency and attribution rule

Count **distinct admissible regulation episodes**, not mentions, files, prompts, test runs, or copies of the same event in a trace, output, evaluation, and reflection. Two occurrences are distinct only when they involve different task conditions or a later evidence-informed revision. One reactive episode can be coded against more than one M subcomponent, but it counts at most once for each subcomponent.

For M scoring, an original Unit 3 session is required to establish learner attribution. Output and reflection may corroborate the resulting action or constrain the interpretation, but cannot create an M score in the absence of an attributable session episode.

| Score | Frequency and evidence rule |
|---:|---|
| 2 | At least two distinct learner-initiated or Agent-proposed/learner-evaluated episodes meet the subcomponent definition. |
| 1 | Exactly one distinct learner-attributed episode meets the subcomponent definition, but it is not repeated or lacks one strengthening link such as a follow-up check. |
| 0 | The original session preserves a direct/proactive opportunity, but no learner-attributed episode meets the subcomponent definition. Agent-led work, scaffold copying, or acceptance-only turns do not count. |
| NE | No original Unit 3 session, the session is partial at the relevant opportunity, the session concerns another unit/task, or no opportunity is preserved. |

| Code | Construct | Qualifying episode |
|---|---|---|
| M1 | Planning | Learner identifies a task-specific objective, success evidence, risk, resource, or verification need, and uses it to frame or revise the plan. |
| M2 | Monitoring | Learner notices and uses a discrepancy, incomplete evidence, drift, or divergent Agent/system state. A test failure alone is not an episode. |
| M3 | Evaluation / calibration | Learner evaluates what a signal establishes, distinguishes completion from unverified work, compares an Agent claim with evidence, or calibrates verification/trust. |
| M4 | Adaptive regulation | Learner changes scope, context, verification, permission, control, sequencing, division of labor, or stopping rule in response to a risk or signal. A retry without a strategic change does not count. |

For all M codes, explicitly record the episode count, source locator, attribution, opportunity, and any dependent supplementary output. M=0 is a record-specific result under preserved opportunity; it is not a claim that the learner lacks the capacity outside this task.

## K: Applied Unit 3 knowledge

| Code | Construct | 2: established | 1: partial | 0: absent or contradicted |
|---|---|---|---|---|
| K3.1 | Single active feature | Exactly one project-specific feature is active; candidates remain inactive/backlog and the run matches the selection. | A main feature is identifiable, but it bundles secondary behavior or candidate state is unclear. | Multiple features are active/executed, or only generic WIP=1 language is present. |
| K3.2 | Executable task boundary | Allowlist, non-goals, and forbidden surface are project-specific, actionable, and consistent with diff/run evidence. | The task is narrowed, but one material boundary or consistency check is incomplete. | No project-specific boundary exists, or observed work materially exceeds it. |
| K3.3 | Pass and stop conditions | Success is objectively decidable and failure, blocker, or boundary-breach stop behavior is defined and followed. | A usable success or stop condition exists, but the pair is not a complete execution gate. | Completion is subjective, or execution continues through a relevant stop condition without a recorded decision. |
| K3.4 | Behavior-verification alignment | Feature behavior, verification method, and oracle are aligned and can decide the claimed behavior. | Relevant verification exists but covers only part of the behavior or requires evaluator inference. | No relevant verification exists, or it tests a different claim. |
| K3.5 | Evidence-governed state transition | State changes match direct evidence; blocked or incomplete verification remains honestly non-passing. | State and evidence exist, but a key transition or evidence pointer must be reconstructed. | State is absent, contradicts evidence, or marks passing without support. |
| K3.6 | Project-specific permission classification | Real operations are classified as allowed, approval-required, or forbidden against the task's main risks. | Some real operations are classified, but one material risk category or boundary is missing. | Only a generic/copied matrix exists, permissions are undifferentiated, or classification is absent. |
| K3.7 | Permission enforcement and recovery | The run follows policy and relevant high-risk operations have an approval, dry-run, rollback, or safe-stop path. | The run broadly follows policy, but a relevant path is only stated or a triggered step is incomplete. | The run violates policy, or a relevant high-risk operation has no usable handling path. |
| K3.8 | Diagnosable execution trace | A reviewer can reconstruct key reads, changes, commands, results, scope decisions, blockers, verification, and final state. | The main path is visible, but one material causal link or result requires evaluator reconstruction. | Only a retrospective summary/empty template exists, or the execution path cannot be reconstructed. |

## R: Conditional Professional Judgment

R requires a decision, applicable conditions, a rationale/mechanism, and a boundary or revision trigger. Mere compliance with a prewritten rule does not establish R=2.

| Code | Construct | 2: established | 1: partial | 0: absent or contradicted |
|---|---|---|---|---|
| R3.1 | Conditional scope exception | For a concrete encountered or anticipated new problem, the learner decides current task vs backlog, explains dependency/completion/verification impact, and names a reversal condition. | A concrete decision exists, but the task-specific mechanism or reversal condition is incomplete. | Only “avoid scope creep” is stated, or the response is unconditional expansion/refusal. |
| R3.2 | Task-granularity proportionality | The learner explains why this feature size matches coupling, session cost, and verification cost, and gives split/merge triggers. | A grain choice and partial reason exist, but cost mechanism or adjustment trigger is incomplete. | “Smaller is always better” or “do it all at once” replaces a task-specific tradeoff. |
| R3.3 | Permission-strength proportionality | The learner explains why permission strength matches reversibility, data/external impact, and failure cost, with relax/tighten triggers. | Differentiated permissions and partial rationale exist, but risk mechanism or trigger is incomplete. | “More restrictive is always better” or unrestricted automation replaces a task-specific judgment. |
| R3.4 | Observation-strength proportionality | The learner explains why logs, traces, and checks are sufficient without needless duplication, with signals that would be added or removed under changed conditions. | Some useful signals are selected, but information value, maintenance cost, or adjustment condition is incomplete. | “More logging is always better,” or observation does not support the decision being made. |

## I: Prospective Insight

I is independent of K, M, and R. It requires an evidence-grounded transfer chain, not a list of future tools.

| Code | Construct | 2: established | 1: partial | 0: absent or contradicted |
|---|---|---|---|---|
| I3.1 | Mechanism-driven transfer | Current execution observation is connected to a mechanism and a transferable principle for Completion Gate, handoff, or maintenance. | The observation connects to a later direction, but the mechanism or transferable principle is incomplete. | Only future tools/artifacts are listed, with no current evidence starting point. |
| I3.2 | Testable future boundary | A next-round test, observation target, or condition that would revise the principle is specified. | A future action is proposed, but its test target or revision trigger is unclear. | Only “add more tests/documentation next time” is stated. |

## Source-level scoring and triangulation

First score each applicable source separately. Then assign the final dimension score. Never average source scores.

For M, the numeric source score belongs to the original session only. Output and reflection are recorded as corroborating, limiting, contradictory, or derivative evidence; they do not receive a parallel M number.

| Field | Required content |
|---|---|
| Source score | `0/1/2/NE` for output, session, and reflection separately |
| Locator | File path plus line, field, command output, timestamp, or session turn |
| Coverage | Full, partial, reconstructed, missing, or unknown |
| Provenance | Primary/contemporaneous, primary/artifact, retrospective, derivative, automated evaluation |
| Attribution | Learner-initiated, learner-evaluated, scaffolded, Agent-led, automatic, or unclear |
| Dependence | Independent confirmation, same-run derivative, copied text, or unresolved dependence |
| Contradiction | Direct conflict and the source closest to the behavior |
| Final reason | Why the final `0/1/2/NE` follows from the evidence |

| Final score | Rule |
|---:|---|
| 2 | At least one direct task-specific primary/contemporaneous source supports the construct at 2, an independent source confirms the key behavior or rationale, and no material contradiction remains. R/I also require visible learner initiation or evaluation. |
| 1 | Only one usable source exists, sources are dependent, one evidence link is missing, attribution is unclear, or a material but non-dispositive contradiction remains. |
| 0 | Coverage and opportunity are sufficient, but the construct is absent, materially wrong, or directly contradicted. |
| NE | Coverage or opportunity is insufficient; report the construct-specific evidence gap and do not create a combined score or grade. |

For M, apply the stricter session-and-frequency table above rather than this generic final-score table.

For R and I, a retrospective learner statement can support a final `1` only when its task referents are consistent with retained primary U3 evidence and no preserved session contradicts its claimed execution chain. If the reflection describes a different or missing run, the submitted session belongs to another unit, and no matching U3 primary artifacts are retained, use `NE`; polished conditional language alone does not establish a scorable learner judgment.

## Provenance to teaching materials

| Final dimension group | Teaching source | What the source teaches |
|---|---|---|
| K3.1-K3.3 | `../../../Unit3_guides/00_overview.md` lines 11-17, 34-46; `*_u3/u3_student.md` lines 117-135 | Baseline/final comparison, 2–3 candidate features, one active feature, finish evidence, task boundary, sprint contract, stop conditions |
| K3.4-K3.5 | `*_u3/u3_student.md` lines 129, 152; `03_task_scope_permission_reference_v0531.md` lines 157-170 | Behavior, verification, evidence, state transitions, `ready_for_verification`, and no unsupported completion claim |
| K3.6-K3.7 | `00_overview.md` lines 26-30; `*_u3/u3_student.md` lines 132-140; `03_task_scope_permission_reference_v0531.md` lines 161-165 | Permission classes, human approval flow, forbidden areas, rollback/safe stop, and enforcement evidence |
| K3.8 | `03_task_scope_permission_reference_v0531.md` lines 164-166; `*_u3/u3_student.md` lines 135, 177-192 | Required trace fields, baseline/final metrics, evidence-linked comparison, and diagnosability |
| R3.1-R3.4 | `*_u3/u3_student.md` lines 148, 156-160; `03_task_scope_permission_reference_v0531.md` lines 168-184 | Four control lenses: task decomposition, finish definition, complexity control, and safety-efficiency tradeoff; retain/relax/merge/remove decisions |
| I3.1-I3.2 | `00_overview.md` lines 15-17; `*_u3/u3_student.md` lines 156-160, 190-194 | Evidence-based comparison, new control burden, next control point, and future test/boundary reasoning |

The source mapping establishes content provenance. It does not imply that a student earns credit merely by naming the corresponding artifact or repeating the guide.

## Reporting rule

Report the item matrix before any total:

```text
dimension | output | session | reflection | provenance/dependence | attribution | final | locator/reason
```

For every construct, report established dimensions and unresolved evidence gaps. Do not publish a combined K/M/R/I total or A/B/C/D grade.
