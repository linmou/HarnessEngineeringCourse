# Reflection-Eliciting Tasks Update Log v0531

Intent: This log records the May 31, 2026 Reflection-Eliciting Tasks course-design update. The update follows the direction in `harness_design_lifecycle_tradeoff_matrix.md`: practice projects should move from simply adding harness elements toward comparing harness design tradeoffs and explaining which design choices should survive.

## Design Shift

Earlier practice guides tended to teach concept knowledge through harness completeness:

- add the expected harness files
- fill the required protocol sections
- check whether each required element exists

The updated direction uses Reflection-Eliciting Tasks to develop application ability:

- compare an under-structured or light-control run with a sophisticated high-structure run
- observe how Agent ability changes
- diagnose what improves and what becomes slower, noisier, brittle, duplicated, or hard to review
- choose a suitable final design for the specific repo, task, risk level, and evidence

The point is not "more harness is better." The point is that structure should be earned by evidence.

## Unit-Level Meaning

Unit2 now treats documentation as a tradeoff between insufficient guidance and over-detailed documentation that slows cold start, diffuses Agent attention, or increases human review burden.

Unit3 now treats task, scope, permission, and trace controls as tradeoffs. Students compare broad under-control with fine-grained high control, then judge which controls improve task decomposition, finish definition, complexity control, and safety-efficiency balance.

Unit4 now treats completion verification as a tradeoff. Students compare light completion claims with a strong completion system, then judge which gate, E2E, clean-state, failure-message, and handoff controls are worth keeping.

## What Changed Today

- Propagated the Unit2 Reflection-Eliciting Tasks protocol into every project `u2_student.md` and `u2_eval.md`: baseline, serious detailed-doc comparison, final refinement, and evidence-backed keep/merge/remove judgment are now one scored sequence.
- Propagated the Unit3 Reflection-Eliciting Tasks protocol into every project `u3_student.md` and `u3_eval.md`: the high-control run is explicitly a comparison case, and final control decisions must be justified through task decomposition, finish definition, complexity control, and safety-efficiency evidence.
- Added a Unit4 verification/completion reference ladder for different verification-complexity levels.
- Updated the Unit4 shared protocol to point to that reference as optional guidance, not an answer key.
- Updated Unit4 project-specific student guides to compare light verification and strong completion runs, then make an evidence-backed final judgment.
- Updated Unit4 teacher and evaluation guides to score evidence-backed design judgment instead of artifact quantity.
- Preserved repo-specific risks and E2E paths inside project student guides so students do not need shared files outside their project folder.

## Notice Points

- Do not set a standard final harness complexity level for a repo.
- Do not let the sophisticated version become a strawman; it should be strong and plausible.
- Do not score by Markdown count, test count, or harness element count.
- Ask whether a harness element changed Agent behavior, not whether it merely exists.
- Keep comparison inside the same repo and same task whenever possible.
- Let reflection and transfer questions help students internalize principles; let teachers use trace/evidence to evaluate hypothesis-evidence-diagnosis progress.

## Commit Scope

This update is intended to commit only course-design and guide files related to the Reflection-Eliciting Tasks shift. Unrelated local files, generated system files, project submodule dirt, tutorial document binaries, and trace folders should remain outside the commit.
