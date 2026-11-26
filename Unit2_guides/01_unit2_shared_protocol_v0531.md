# Unit 2 Shared Protocol v0531

Intent: This protocol helps students practice judging documentation-system complexity. The goal is not to prescribe one correct Harness shape, but to learn how a repository's size, risk, and structure should influence the docs a future Agent reads first.

## 1. Purpose

Unit 2 is about learning how much guidance a repository actually needs.

Too little documentation makes a new Agent guess, scan randomly, and depend on oral explanation. Too much documentation can slow the Agent down, split its attention across many files, and make the system harder for humans to review.

A good documentation system is not the shortest one or the longest one. It is the one that gives this repository enough guidance without making the Agent or the human reviewer carry unnecessary weight.

## 2. First Test: Cold-Start without harness

Before adding new Harness docs, ask a fresh Agent to cold-start from the repository as it is. The Agent must not receive teacher notes, eval keys, previous experiment results, or oral context.

Use the shared cold-start prompt from the project guide and save the complete response to:

```text
measurement_logs/baseline_cold_start.md
```

Run independent scoring with the teacher-provided `eval.md` and save:

```text
measurement_logs/baseline_eval.md
```

Learning inference: after this first test, students should understand what the repository fails to communicate by itself. A low score at this stage means the repo misses guidance that must be identified.

After scoring, ask:

- Which key agent abilities were weak or missing: system summary, tech stack, startup, login, data source, business objects, safe next task, or risk recognition?
- Which wrong answers came from missing guidance, and which came from the Agent not reading available evidence?
- What oral explanation did the student feel tempted to give? That explanation is a candidate for repo guidance.
- Which first-read files show the Agent's natural route through the repo? Did that route help or waste attention?

This first test should produce a small list of real communication failures, not a generic desire for more documentation.

## 3. Second Test: Sophisticated Repo Guidance

Now create a very detailed documentation system. This version should be serious and accurate, not intentionally bad.

It may include root guidance files, setup/run docs, project maps, risk docs, workflow docs, role-specific docs, module-specific docs, nested documentation folders, and cross-links between docs. Repeated facts may appear if they reflect how a real over-detailed doc system would be written for convenience.

The purpose is to test whether detailed documentation helps the Agent or whether it becomes too much.

Run the same cold-start prompt with a fresh Agent that has not seen the first test.

Save the complete response to:

```text
measurement_logs/detailed_doc_cold_start.md
```

Run independent scoring and save:

```text
measurement_logs/detailed_doc_eval.md
```

Learning inference: after the detailed-doc test, students may think "the detailed version is enough" if accuracy improves. The important comparison is broader: what new abilities did the Agent gain, and what new burdens or risks did the doc system introduce?

Compare the detailed-doc result with the first test:

- Which Agent abilities improved because of the new docs?
- Which baseline mistakes disappeared, and which mistakes remained?
- Did any new mistakes appear because the docs were too broad, duplicated, stale, or hard to verify?
- Which docs changed the Agent's behavior in a useful way?
- Which docs were read but did not improve the final answer?
- Which facts would be hardest for a human reviewer to verify or keep updated?
- If a future maintainer had only ten minutes, which parts of this doc system would they trust first, and which parts would they doubt?

The detailed system may improve accuracy. That is allowed. The question is whether the improvement is worth the attention, review, and maintenance cost.

## 4. Improve And Retest The Documentation System

Use the two tests to improve the docs.

If the first test failed because the Agent lacked guidance, keep or add the docs that directly fix those failures.

If the detailed version slowed the Agent down, repeated facts, or became hard to review, merge or remove the parts that did not clearly help.

Do not keep a document just because it exists. Do not delete a document just because shorter seems nicer.

Learning inference: at this point, students should stop treating docs as deliverables and start treating them as design decisions. The final doc system should be a reasoned response to observed Agent behavior.

For each important doc you keep, be able to explain:

- what problem it solves
- where its facts come from
- why it should be separate instead of merged
- how it helps the Agent start better

Run the same cold-start prompt again on the improved documentation system with a fresh Agent.

Save:

```text
measurement_logs/final_cold_start.md
```

Run independent scoring and save:

```text
measurement_logs/final_eval.md
```

## 5. Final Comparison And Reflection

Create:

```text
measurement_logs/metrics_comparison.md
```

Use the existing Unit 2 metrics: cold-start time, Q1-Q8 key question accuracy, safe next task accuracy, oral supplement count, files inspected, tool calls, uncertainty phrases, and Harness-first routing.

Also explain the documentation design decision:

- What was missing when the doc system was under-developed?
- What improved when the docs became very detailed?
- What new problems did the detailed docs introduce?
- What did you keep in the final doc system?
- What did you remove or merge?
- Why is the final doc system suitable for this specific repo?

Reflect briefly:

- What did this experiment change about how you think a repo should guide a new Agent?
- What warning sign would tell you that a doc system is becoming too thin?
- What warning sign would tell you that a doc system is becoming too detailed?
- What principle would you carry to a different repo?

Compare only within the same repository. Do not compare raw times or file counts across different projects.

## 6. Scoring Reminder

Do not score by Markdown quantity.

Score whether the final cold start is more accurate, less dependent on oral context, safer for handoff, and easier for a human to review than both the too-little and very-detailed versions.

Teacher note: students do not need to package the whole experiment as a formal hypothesis-evidence-diagnosis report. Teachers can infer that reasoning from the submitted cold-start traces, evals, final comparison, doc changes, and iterative refinement progress.
