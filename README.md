<!-- Intent: Help learners and instructors find the course and apply the assessment methods. Updated: 2026-11-26. Source commit: 8a2038dfb5ae56661c9cf0020ed9e96b01eec214. -->
# Harness Engineering Course

Chinese teaching materials and assessment methods for learning to make AI agents understand a project, work within explicit boundaries, verify results, and hand work over to the next session.

The course uses **Reflection-Eliciting Tasks**: learners compare an under-structured run with a serious high-structure run, inspect improvements and costs, and justify a suitable final design using execution evidence.

## Course materials

| Unit | Learning goal | Tutorial | Practice materials |
|---|---|---|---|
| 0 | Turn a vague request into an executable task | [Unit 0](Harness_Unit0_Tutorial.docx) | Tasks and examples are in the tutorial |
| 1 | Diagnose agent failures and identify the relevant harness subsystem | [Unit 1](Harness_Unit1_Tutorial.docx) | Tasks and examples are in the tutorial |
| 2 | Make a repository understandable and recoverable across sessions | [Unit 2](Harness_Unit2_Tutorial.docx) | [Project guides](Unit2_guides/00_overview.md) · [Shared protocol](Unit2_guides/01_unit2_shared_protocol.md) |
| 3 | Control task scope, permissions, state, and execution traces | [Unit 3](Harness_Unit3_Tutorial.docx) | [Project guides](Unit3_guides/00_overview.md) · [Shared protocol](Unit3_guides/01_unit3_shared_protocol.md) |
| 4 | Prove completion and make results ready for handoff | [Unit 4](Harness_Unit4_Tutorial.docx) | [Project guides](Unit4_guides/00_overview.md) · [Shared protocol](Unit4_guides/01_unit4_shared_protocol.md) |

Units 2–4 each contain student, teacher, and evaluation guides for five [practice projects](Projects/README.md). Within each `<project>_uN/` directory, use `uN_student.md`, `uN_teacher.md`, and `uN_eval.md` for their respective roles. Instructors should distribute the student guide and needed templates separately from the evaluator materials.

Compare runs within the same project and task. Record changes to model, tools, time budget, starting state, prompts, or human assistance before attributing an improvement to harness design.

## Assessment methods

Start with the [assessment index](Assignment_Scoring_Rubrics/README.md). The package includes the evidence protocol, the Harness Engineering profile, universal construct rules, and the operational Unit 3 rubric.

| Construct | Assessment focus |
|---|---|
| K | Applied domain knowledge |
| M | Hybrid metacognitive regulation: planning, monitoring, evaluation/calibration, and adaptation |
| R | Conditional professional judgment |
| I | Prospective insight grounded in current evidence |

Report these dimensions separately. Assess agent sessions first, then analyze outputs and reflections and triangulate individual claims. Preserve learner attribution, source dependence, contradictions, coverage, and opportunity limits. `NE` means insufficient evidence or opportunity.

The active Unit 3 rubric is **v0.2.0**. Units 0, 1, 2, and 4 have curriculum-level assessment designs; Units 2–4 also have project evaluation guides. The curriculum blueprint records earlier scoring proposals. New operational learner assessment for another unit requires its own unit rubric.

## Course design references

- [Harness design lifecycle tradeoff matrix](harness_design_lifecycle_tradeoff_matrix.md)
- [Reflection-Eliciting Tasks design workflow](reflection_eliciting_tasks_workflow_v0531.md)
- [Course design update log](reflection_eliciting_tasks_update_log_v0531.md)
- [Unit 2 guide generation specification](Projects/UNIT2_GUIDE_GENERATION_SPEC.md)
- [Curriculum and assessment blueprint](Assignment_Scoring_Rubrics/curriculum/harness_curriculum_blueprint.md)

## Versions and attribution

The root materials preserve the course working-tree snapshot associated with `assessment` commit `8a2038d`, including the subsequent assessment reorganization. [Additional upstream versions](course_versions/README.md) preserve the differing Unit 2–4 tutorials and self-contained protocols from `main` commit `386d452`.

See the [release record](docs/public_release_2026-11-26.md) for source revisions and packaging details, and [source acknowledgments](third_party/README.md) for the teaching references and their license notice.
