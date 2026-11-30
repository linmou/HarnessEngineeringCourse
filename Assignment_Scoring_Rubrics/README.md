<!-- Intent: Identify the assessment authorities and their bundled dependencies. Updated: 2026-11-30. Source commit: 8a2038dfb5ae56661c9cf0020ed9e96b01eec214. -->
# Assignment Scoring Rubrics

> **Intent.** Identify the single active authority for each layer of assessment and prevent curriculum notes, design history, and operational rubrics from being used together as competing score sources.

## Active Assessment Stack

1. **Evidence protocol:** [ai_augmented_expertise_assessment/](ai_augmented_expertise_assessment/) bundles the canonical standalone protocol from [linmou/ai-augmented-expertise-assessment](https://github.com/linmou/ai-augmented-expertise-assessment), commit `ac3565248aa4b348feeff3263458fd3b75f2597a`. The bundled files make this release self-contained. Update them from an explicitly recorded upstream revision.
2. **Course profile:** `profiles/harness_engineering/PROFILE.md` defines the Harness Engineering K/M/R/I constructs, reporting boundaries, and modality rule.
3. **Universal construct rules:** `profiles/harness_engineering/construct_rules.md` defines K/M/R/I indicators and M1-M4 across units.
4. **Unit authority:** `units/<unit>/rubric.md` defines taught knowledge, score anchors, and unit-specific requirements. `units/<unit>/modality_selection.md` records its evidence-modality hypothesis.

For Unit 3, load `profiles/harness_engineering/PROFILE.md`, then `units/unit3/rubric.md` and `units/unit3/modality_selection.md`. Apply the canonical skill to sessions first, analyze outputs/reflections qualitatively, and triangulate claims without combining K, M, R, and I into one learner score.

## Non-Active References

- `curriculum/harness_curriculum_blueprint.md` preserves Unit 0-4 teaching progression and legacy scoring proposals. It is not an operational scoring authority.
- `archive/revised_R_items_CPJ.md` preserves the CPJ design iteration. It is not an active R rubric.
- `TODO.md` is a work note, not an assessment input.

## Migration Rule

When a Unit 0, 1, 2, or 4 assessment needs new operational scoring, create `units/unitN/rubric.md` from the curriculum blueprint and reference the existing profile. Do not score directly from the blueprint's legacy tables.
