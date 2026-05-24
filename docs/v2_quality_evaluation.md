# V2 / V2.1 Quality Evaluation

## Review Scope

Reviewed existing V2 identity-lock outputs from:

`output/imagegen/sad_identity_v2_03_30`

Current completed range:

- Clips 03-10
- 24 V2 frames
- Contact sheet committed at `outputs/review/sad_identity_v2_03_10_contact_sheet.png`

## Overall Assessment

V2 is a meaningful improvement over the earlier storyboard generation direction. It has stronger lighting, stronger office atmosphere, and more consistent outfit details. However, it is not ready to scale blindly to clips 11-30 because the identity still drifts in several ways.

Most common risk: the character sometimes becomes a more generic premium 3D bearded man instead of the compact LINE sticker character.

## Strengths

- Outfit continuity is generally strong: sailor collar, neckerchief, skirt, clogs, watch, and rainbow pin are usually present.
- Office environments are cinematic and readable.
- Medicine-box placement is visible in many frames without fully taking over.
- V2 produces more polished lighting and depth than the initial V1 storyboard frames.
- The emotional tone is closer to tired office comedy than pure cute mascot art.

## Risks

| Risk | Severity | Notes |
| --- | --- | --- |
| Character becomes too tall or adult-proportioned | High | Several frames lose the squat sticker silhouette. |
| Face becomes too smooth or handsome | High | The original compact, grumpy face needs stronger locking. |
| Body proportions vary between frames | High | Some frames read as different versions of the character. |
| POV frames do not always preserve IP identity | Medium | Some shots naturally show less of S.A.D., making continuity weaker. |
| Medicine-box text/branding can become too prominent | Medium | It should remain a motif unless the scene needs product focus. |
| Background detail competes with character | Medium | Some scenes are rich but visually busy. |
| Hands and props may distort | Medium | Needs manual review after each generation batch. |

## Clip Notes

| Clip | Frames Reviewed | Evaluation | Notes |
| --- | --- | --- | --- |
| 03 | 03_01 to 03_03 | Good with caution | Strong office/pantry atmosphere. Face and body are recognizable, but some proportions are slightly too polished. |
| 04 | 04_01 to 04_03 | Good | Mirror/bathroom sequence works well. Back-view frame helps outfit continuity. Watch for face becoming too soft. |
| 05 | 05_01 to 05_03 | Mixed | Good props and desk scenes. Some UI/chat text risks becoming unreadable or distracting. |
| 06 | 06_01 to 06_03 | Mixed | POV hallway frame is cinematic, but identity is weaker when S.A.D. is not clearly visible. Character frames are expressive but need compactness control. |
| 07 | 07_01 to 07_03 | Mixed | Funny premise and good office clutter, but seated proportions drift and can look too adult. |
| 08 | 08_01 to 08_03 | Good | Slumped office-chair emotion works. Keep this body language as a strong V2 reference. |
| 09 | 09_01 to 09_03 | Mixed | Phone/anger sequence is readable, but angry expressions can push him away from the tired deadpan identity. |
| 10 | 10_01 to 10_03 | Good with caution | Finger-heart/capsule idea works. Need stronger face lock to avoid generic cute mascot drift. |

## V2.1 Recommendation

Do not generate clips 11-30 yet. First run a small V2.1 test on 3-6 frames selected for different difficulty types:

| Test Type | Suggested Frame | Why |
| --- | --- | --- |
| Clear full-body character | 08_02 | Tests compact seated/slumped body identity. |
| Standing full-body character | 10_02 or 10_03 | Tests face, outfit, and full silhouette. |
| POV or complex scene | 06_01 | Tests whether identity can survive a scene where S.A.D. is not the full focus. |
| Prop/UI-heavy scene | 05_01 or 09_01 | Tests text/brand control and product placement. |

## V2.1 Prompt Changes

Strengthen these instructions:

- Make the body 10-15 percent shorter and more compact than V2.
- Preserve the original LINE sticker face silhouette.
- Keep eyes smaller, more tired, and less glossy.
- Keep the nose rounded and pink.
- Keep beard dense and slightly rough, not perfectly groomed.
- Do not make him heroic, young, handsome, tall, slim, or broad-shouldered.
- Treat the 3D reference as clothing/body guide and the LINE sticker image as face/silhouette guide.
- Keep cinematic lighting, but reduce generic premium mascot beautification.

## Go / No-Go Criteria

Proceed to clips 11-30 only if the V2.1 samples meet these conditions:

- S.A.D. is recognizable as the same character without reading the prompt.
- Outfit and core props are consistent.
- Body remains compact in standing and seated poses.
- Face is tired and grumpy, not handsome or generic.
- Scene remains cinematic without burying the character.
- Product placement is controlled and readable where needed.
