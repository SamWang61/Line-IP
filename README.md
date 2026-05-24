# Line-IP: S.A.D. / Sailor At Desk

S.A.D. (Sailor At Desk) is a LINE sticker and short-video character IP about a tired Taiwanese office worker trapped in daily corporate absurdity. The visual direction is cute but cynical: a compact chibi clay-render man in a sailor-style office outfit, carrying the emotional weight of unread messages, overtime, meetings, and tiny medicine-box product placements.

## Current Project State

- LINE sticker set 1 is complete in Traditional Chinese, English, and Japanese.
- LINE task 2 assets are complete, including sticker set 2, emoji, popup, and theme assets.
- YouTube Shorts storyboard frames exist for clips 03-30.
- V2 identity-lock image tests currently cover clips 03-10.
- The next creative step is V2.1 prompt refinement before generating any more images.

## Repository Map

| Path | Purpose |
| --- | --- |
| `docs/sad_character_bible.md` | Core character bible and visual rules |
| `docs/v2_quality_evaluation.md` | V2/V2.1 review notes and decision criteria |
| `docs/next_steps.md` | Working plan from the handoff |
| `prompts/sad_identity_v2_prompt.md` | Reusable identity-lock prompt guidance |
| `prompts/generated_jsonl/` | Existing generated storyboard prompt data |
| `scripts/imagegen/` | Local generation helper scripts |
| `refs/character/` | Selected 3D character references |
| `outputs/v2_samples/` | Small representative V2 samples only |
| `outputs/review/` | Review contact sheets and QA references |

## Asset Policy

This repo should stay readable and portable. Do not commit every generated frame, ZIP package, or video export by default. Keep large production folders in local storage and commit only representative samples, prompts, scripts, and documentation unless a release package is intentionally prepared.
