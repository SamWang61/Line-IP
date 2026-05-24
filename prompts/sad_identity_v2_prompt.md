# S.A.D. V2.1 Short Identity Prompt

Use this shorter template for V2.1 tests. The goal is to reduce repeated text while still locking S.A.D.'s identity through the two input images.

## Input Images

- **Input image 1:** primary 3D S.A.D. identity reference for body, outfit, palette, and clay finish.
- **Input image 2:** LINE sticker/final-frame reference for face, emotion, pose, and original silhouette.

Do not describe every clothing detail in every prompt if the two references are attached. Keep only the essential lock rules below.

## Reusable V2.1 Template

```text
Create a vertical 9:16 cinematic 3D clay storyboard frame for S.A.D. / Sailor At Desk.

Use input image 1 to lock S.A.D.'s full-body identity and outfit. Use input image 2 to lock his original LINE sticker face, pose language, emotion, and compact silhouette.

Identity lock: same chubby middle-aged Taiwanese office-worker sailor character; short, stocky, compact chibi body; large head; messy black hair; thick eyebrows; dense black beard and moustache; small tired eyes; rounded pink nose; cream sailor top, blue collar/neckerchief, navy pleated skirt, green clogs, striped socks, digital watch, rainbow pin.

V2.1 correction: make him 10-15 percent shorter and more compact than V2. Keep him grumpy, tired, less handsome, less smooth, less tall, less heroic, less broad-shouldered. Preserve the sticker-like face silhouette while keeping premium cinematic clay lighting.

Scene: {SCENE}
Action/composition: {ACTION}
Emotion cue: {EMOTION}
Product placement: {PRODUCT_PLACEMENT}

Style: premium cinematic 3D clay render, warm office-comedy lighting, shallow depth of field, detailed soft clay texture, no subtitles, no watermark, no frame border.

Avoid: different outfit, different hairstyle, different beard, slim/tall/heroic body, youthful handsome face, unrelated logos, fake subtitles, distorted hands, creepy realism, flat 2D sticker style.
```

## When To Add More Detail

Add extra words only when the shot requires it:

- UI/screen frames: specify the exact readable text and keep it simple.
- Prop-heavy frames: specify where the medicine box or capsule should appear.
- POV frames: state whether S.A.D. should be visible or only implied.
- Emotion-driven frames: describe body language instead of adding more identity text.

## V2.1 Test Set

Recommended first test prompts:

- `06_01`: difficult POV continuity frame.
- `05_01`: phone/UI and notification frame.
- `08_02`: seated/slumped full-body identity frame.
- `10_02`: standing/front-facing expression and capsule frame.

Do not scale to clips 11-30 until these four are reviewed.
