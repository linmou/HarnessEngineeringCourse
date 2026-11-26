<!-- Intent: Record the source revisions and contents of the public course release. Updated: 2026-11-26. Source commit: 8a2038dfb5ae56661c9cf0020ed9e96b01eec214. -->
# Public course release record

Release date: 2026-11-26.

## Source revisions

| Source | Revision | Use |
|---|---|---|
| HarnessCourseOps `assessment` | `8a2038dfb5ae56661c9cf0020ed9e96b01eec214` | Course tutorials, project guides, design references, and working-tree assessment reorganization |
| HarnessCourseOps `main` | `386d4529cd653d915df705c15b8da73e30435676` | Differing Unit 2–4 tutorials and shared protocols under `course_versions/upstream-main/` |
| [AI-augmented expertise assessment](https://github.com/linmou/ai-augmented-expertise-assessment) | `00e3b29ab329855705d9f044f16a246418c767b8` | Bundled evidence protocol and four reference documents |

The assessment reorganization was present in the source working tree rather than the source branch commit. Its released files are versioned directly in this repository. The root tutorials and project-specific guides retain their source bytes.

## Release contents

- Five root Word tutorials covering Units 0–4.
- Forty-five project-specific guides: student, teacher, and evaluation guides for five projects across Units 2–4.
- Shared protocols, reference ladders, artifact templates, the Unit 3 rollback helper, and guide completion/design notes.
- The lifecycle tradeoff matrix, reflection-task workflow, and course-design update log.
- The K/M/R/I profile, universal construct rules, Unit 3 rubric v0.2.0, modality selection, curriculum blueprint, and R design archive.
- The standalone evidence-assessment protocol, bundled as regular files at its recorded revision.
- Six differing teaching files from upstream `main`.
- Practice-project upstream URLs and the five starting commit IDs recorded by the source repository.

## Packaging changes

Added the course navigation, project catalog, version guide, source acknowledgments, and this release record. Updated the assessment index to identify the bundled protocol. Corrected the Unit 4 overview's directory map to the actual package paths.

Assessment constructs, scoring anchors, source-attribution rules, and teaching prompts retain their source definitions. The release supplies existing methods; it does not add a new scoring model.

## Validation

Checks performed on the assembled release:

| Check | Result |
|---|---|
| Total release files | 101 |
| Project-specific student/teacher/evaluation guides | 15 per unit for Units 2, 3, and 4; 45 total |
| Source package comparison | 71 matching files; two documented packaging edits in the assessment index and Unit 4 overview |
| Root tutorial byte comparison | All five match the source working tree |
| Additional upstream version comparison | All six match `386d452` |
| Bundled evidence-protocol comparison | All six match `00e3b29` |
| Relative Markdown links | All resolve |
| Word file archive integrity | All eight DOCX archives pass CRC checks |
| Practice-project starting revisions | All five resolve through GitHub's commits API |

Root tutorial SHA-256 values:

```text
d4ffc4ab730a0b4c0bbe2b7f8dae087fc2ba66f2eeb69ba2d40737a4e0fc8238  Harness_Unit0_Tutorial.docx
4fb5c082bff3e5e82f2e12211477c1c3633d88c48212f3c36ccff2df9a69bde9  Harness_Unit1_Tutorial.docx
e8f39dd6ea393773ca4380f0fce7c1c4da9344bac811061fe3f30c7d12b8af37  Harness_Unit2_Tutorial.docx
8698351d4b426fde308edb0f608291d9e94bdc2fc8bc05d58607b263974f8e29  Harness_Unit3_Tutorial.docx
b61929c08beda48782230ad3da9e957ebfe2791c25bc21f5f5bd333f54f49219  Harness_Unit4_Tutorial.docx
```
