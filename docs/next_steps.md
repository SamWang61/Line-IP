# Next Steps

## Immediate Plan

1. Keep the GitHub repo focused on documentation, prompts, scripts, and selected reference samples.
2. Use `docs/sad_character_bible.md` as the source of truth for future image generation.
3. Use `docs/v2_quality_evaluation.md` to decide whether V2.1 is good enough before scaling generation.
4. Run only a small V2.1 test batch before generating any remaining clips.

## Recommended V2.1 Test Batch

Start with 3-6 frames instead of the full 11-30 range.

Suggested test frames:

- `08_02`: seated/slumped body identity
- `10_02`: standing full-body with face and capsule
- `06_01`: POV or difficult continuity frame
- `05_01` or `09_01`: prop/UI-heavy shot

## After V2.1 Review

If V2.1 passes:

- Generate clips 11-15.
- Review identity drift.
- Then continue in controlled batches, such as 16-20, 21-25, and 26-30.

If V2.1 fails:

- Tighten identity prompt around compact sticker silhouette.
- Use stronger reference weighting.
- Reduce cinematic beautification language.
- Re-test only 2-3 frames.

## GitHub Hygiene

Keep out of git by default:

- Full generated PNG folders.
- ZIP deliverable packages.
- MP4 exports.
- Temporary generation outputs.

Commit by default:

- Character bible.
- Prompt templates.
- Scripts.
- Storyboard planning documents.
- Small contact sheets.
- Representative samples.
