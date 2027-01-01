# RefVid reference-consistency benchmark

Does the character or product an AI video model is given as reference photos stay the same subject in every frame and from shot to shot? This repository holds the data behind RefVid's public benchmark: **[AI video model benchmark: reference consistency](https://refvid.com/research/ai-video-model-benchmark)** (also in German, French, Spanish, Portuguese, Japanese, Korean and Chinese on the same page).

![Frames from the benchmark clips](figures/poster.jpg)

Version 1, 2026-12-17. Author: Louis Chi, [RefVid](https://refvid.com). Licence: [CC BY 4.0](LICENSE): reuse with a link to the benchmark page.

## Studies

One study a week, each in its own folder under [`studies/`](studies), with its data and figures. The benchmark below is study #1 and lives at the repository root.

| Date | Study | Question | Data | Page |
| --- | --- | --- | --- | --- |
| 2026-12-17 | #1 Reference consistency benchmark | Does the subject in the reference photos stay the same in every frame, per model? | [root](#results) | [refvid.com](https://refvid.com/research/ai-video-model-benchmark) |
| 2026-12-24 | #2 Why AI video generation fails | Of 2,963 real jobs on 11 models, what failed, and how much of it was the safety filter? | [studies/2026-12-24-ai-video-generation-failed](studies/2026-12-24-ai-video-generation-failed) | [refvid.com](https://refvid.com/research/ai-video-generation-failed) |
| 2026-12-31 | #3 Does the character survive a cut? | Across 55 shots of four AI cartoon episodes, is each character still its reference sheet after every cut? | [studies/2026-12-31-ai-video-character-consistency](studies/2026-12-31-ai-video-character-consistency) | [refvid.com](https://refvid.com/research/ai-video-character-consistency) |
| 2027-01-01 | #4 HappyWan vs HappyWan Prime | Same three photos, same prompt, same 5 s at 720p: what does the 40 % dearer Prime tier buy? | [studies/2027-01-01-happywan-vs-happywan-prime](studies/2027-01-01-happywan-vs-happywan-prime) | [refvid.com](https://refvid.com/research/happywan-vs-happywan-prime) |

## What is measured

Reference consistency only: whether the subject in the reference photos is the subject in the clip. Not motion quality, prompt adherence, realism or sound. Three invented subjects, so the photos can be published: **Mia** (a person, 4 photos), **AERO 1** (a running shoe, 3 photos) and **HALDE** (a ceramic mug, 5 photos). Reference photos: [figures/refs-mia.jpg](figures/refs-mia.jpg), [figures/refs-aero1.jpg](figures/refs-aero1.jpg), [figures/refs-halde.jpg](figures/refs-halde.jpg).

## Method

- Only clips RefVid had already made (model verification jobs and showcase clips, October to December 2026). No clip was generated for the benchmark, and no score is invented.
- Every clip sampled at 2 frames a second; stretches where something changed sampled again at 8-10 frames a second; faces and marks cropped from full-size frames ([figures/mia-faces.jpg](figures/mia-faces.jpg), [figures/halde-stamp.jpg](figures/halde-stamp.jpg)). Hard cuts checked with ffmpeg's scene score.
- Verdicts: **Held**, **Held, with a note**, **Drifted**, **Refused**, **Not tested yet**. One judge, by eye, not blind; the evidence for each verdict is in `evidence`.
- `credits_today` is the clip's price in RefVid on 2026-12-17; `fal_usd` what the run cost at fal.

## Results

| Model | Subject, scene | Photos | Length | Credits | Verdict | Clip |
| --- | --- | --- | --- | --- | --- | --- |
| Kling 3.0 Omni | Mia, kitchen | 4 | 5 s | 155 | Held | [mp4](https://refvid.com/media/showcase/mia/kitchen.mp4) |
| Kling 3.0 (text to video, control) | Mia (described in words), kitchen | 0 | 5 s | 155 | Drifted | [mp4](https://refvid.com/media/showcase/drift/kitchen.mp4) |
| Kling 4 | Mia, kitchen | 2 | 3 s | 174 | Held | [mp4](https://refvid.com/media/showcase/kling4/mia-kitchen.mp4) |
| MiniMax H3 | Mia, street | 4 | 5 s | 110 | Held, with a note | [mp4](https://refvid.com/media/showcase/minimax-h3/mia-street.mp4) |
| MAGI-2 | Mia, street | 4 | 5 s | 185 | Held | [mp4](https://refvid.com/media/showcase/magi-2/mia-street.mp4) |
| FLUX 3.1 | Mia, street | 4 | 5 s | 240 | Held, with a note | [mp4](https://refvid.com/media/showcase/flux-3-1/mia-street.mp4) |
| Seedance 2.5 | Mia | 4 |  | — | Refused | — |
| Kling 3.0 Omni | AERO 1, wet pavement | 3 | 5 s | 155 | Held, with a note | [mp4](https://refvid.com/media/showcase/aero1/pavement.mp4) |
| Seedance 2.5 | AERO 1, wet pavement | 3 | 5 s | 420 | Held, with a note | [mp4](https://refvid.com/media/showcase/seedance/aero1-pavement.mp4) |
| Kling 3.0 Omni | AERO 1, turntable | 3 | 5 s | 155 | Held | [mp4](https://refvid.com/media/showcase/aero1/plinth.mp4) |
| Kling 4 | AERO 1, rock by a stream | 1 | 5 s | 290 | Held, with a note | [mp4](https://refvid.com/media/showcase/intents/aero1-one-photo.mp4) |
| Kling 3.0 Omni | AERO 1, park path, four chained shots | 3 | 20 s | 620 | Held, with a note | [shot 1](https://refvid.com/media/showcase/series/shot-1.mp4) [shot 2](https://refvid.com/media/showcase/series/shot-2.mp4) [shot 3](https://refvid.com/media/showcase/series/shot-3.mp4) [shot 4](https://refvid.com/media/showcase/series/shot-4.mp4) |
| Muse Video 2 | HALDE, kitchen | 5 | 5 s | 150 | Drifted | [mp4](https://refvid.com/media/showcase/muse-video-2/halde-mug.mp4) |

Not tested yet (no kept clip): Wan 3.0, Vidu Q4, Gemini Omni Flash, PixVerse C1, Happy Horse 1.1.

## Files

- [`data/clips.csv`](data/clips.csv) and [`data/clips.json`](data/clips.json): one row per clip with model, endpoint, reference photo URLs, prompt (where saved), seconds, size, sound, credits, fal cost, date, clip URL, verdict and evidence.
- [`figures/`](figures): reference strips and evidence frames. The videos are served from refvid.com and linked, not copied here.

## Limitations

One run per row; scenes and prompts differ between some rows (compare within a subject and scene first); one judge by eye; invented subjects (Seedance 2.5 refuses photoreal people, AI-made ones included); vendors update models under the same name, so every row carries its date.

## Cite

Louis Chi, *AI video model benchmark: reference consistency*, RefVid, 2026-12-17, https://refvid.com/research/ai-video-model-benchmark.

Related: Magic Hour's commercial image-to-video benchmark, https://github.com/magichourhq/ai-video-model-benchmark.
