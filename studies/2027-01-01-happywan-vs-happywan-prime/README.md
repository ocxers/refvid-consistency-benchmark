# HappyWan vs HappyWan Prime: the same photos, the same prompt, one variable

Study #4 of RefVid's weekly studies, 2027-01-01. Author: Louis Chi, [RefVid](https://refvid.com). Page: **[HappyWan vs HappyWan Prime](https://refvid.com/research/happywan-vs-happywan-prime)** (also in German, French, Spanish, Portuguese, Japanese, Korean and Chinese). Licence: [CC BY 4.0](../../LICENSE).

![The reference photo and both clips at 4.0 s](figures/poster.jpg)

## Question

Alibaba's HappyWan has two tiers on fal.ai, HappyWan and HappyWan Prime, and fal's pages do not say how Prime differs apart from the price (40 % more per second at 720p). What does the extra money buy when everything else is held the same?

## Control

One variable: the model. Everything else was written down before either press and checked on screen before each one.

| Input | Both clips |
| --- | --- |
| Where | the live RefVid studio (refvid.com/studio), one account, reference to video |
| Reference photos, in order | Image 1 the cat sitting, facing the camera; Image 2 the same cat standing, left three-quarter view; Image 3 a red gift box with a gold foil balloon printed "2027" ([figures/refs.jpg](figures/refs.jpg)). 1024×1536 each, drawn for this study with an image model outside fal; a subject never used in an earlier RefVid clip |
| Prompt | the same text, word for word (below) |
| Length, size, shape | 5 s, 720p, 9:16 |
| Sound | on (HappyWan prices sound the same as silent) |
| First / last frame | none (HappyWan has no end frame) |
| Runs | one press per model, HappyWan at 11:52:28 UTC, Prime at 11:53:37 UTC; no retakes |

Prompt, as typed in the studio (RefVid sends `@Image1` to fal as "Image 1", which fal's request log shows):

```
The cat from @Image1 and @Image2, wearing the same party hat, sits on a wooden floor in a cosy living room at night next to the gift box from @Image3, lid closed. The cat pushes the lid off with one front paw, bites the white ribbon string and pulls the gold balloon printed "2027" out of the box. The balloon rises on its string and floats above the cat's head while the cat looks up at it. Warm string lights and falling confetti in the soft-focus background. Static camera at the cat's eye level.
```

## Method

The rubric was written before either clip was opened.

1. **Stills**: one every 0.5 s (frame 0, 12, 24 … 120 of 121; 11 per clip, [figures/stills.jpg](figures/stills.jpg)); every third frame from 2.75 to 3.5 s for the string ([figures/string.jpg](figures/string.jpg)); every sixth frame from 0 to 1.5 s for the lid ([figures/lid.jpg](figures/lid.jpg)); 1:1 crops of the head and hat at 0.0 and 5.0 s ([figures/hat.jpg](figures/hat.jpg)).
2. **Checks**: face (white stripe between the eyes, pink nose, amber eyes, white muzzle), fur (orange tabby stripes, white chest, white paws), hat (teal and gold diagonal stripes, gold pom-pom, gold elastic), the "2027" on the balloon, the lid, the string, the six beats of the prompt, artifacts, sound.
3. **Verdicts**: Held / Held, with a note / Drifted, with the seconds. Counts are counts of stills; nothing is scored or weighted.
4. **Time, credits, money**: from the fal request log (execution time, webhook time), the studio's credit balance before and after, and fal's list prices (`src/lib/pricing.ts` in RefVid, read 2027-01-01).

One judge, by eye, not blind. Sound was measured (loudness, peaks), not judged by ear.

## Results

| Check | HappyWan | HappyWan Prime |
| --- | --- | --- |
| Clip | [refvid.com/v/YHsvPCy2uX](https://refvid.com/v/YHsvPCy2uX) ([mp4](https://refvid.com/media/showcase/happy-wan/cat-balloon.mp4)) | [refvid.com/v/DU28WwWZtB](https://refvid.com/v/DU28WwWZtB) ([mp4](https://refvid.com/media/showcase/happy-wan-prime/cat-balloon.mp4)) |
| Face | Held, 11 of 11 stills | Held, 11 of 11 stills |
| Fur | Held, 11 of 11 stills | Held, 11 of 11 stills |
| Hat | Held 0.0-3.5 s; **Drifted 4.0-5.0 s**: the cone narrows, about 60 px wide at 5.0 s against about 110 px at 0.0 s, with the head about the same width | Held 0.0-4.0 s; **Drifted 4.5-5.0 s**: slides behind the right ear, lies on its side, about 60 px against 100 px |
| "2027" | readable on 4 of 4 stills that show it (3.0-4.5 s) and on every third frame 2.75-3.5 s; at 5.0 s the top of the digits is cut by the frame; never misspelled | readable on 4 of 4 stills (3.0-4.5 s) and every third frame 2.75-3.5 s; at 5.0 s the balloon has left the frame; never misspelled |
| Lid | lifted at 1.0 s, slides off to the right, drops behind the box at 1.25-1.5 s | lifted at 0.5 s (the paw is already on it at 0.0 s), flips and lands upside down on the floor at 1.0 s |
| String | in the mouth 2.5-3.0 s; from 3.25 s it runs from the balloon into the box, the mouth empty, no frame where the cat lets go; anchored in the box to the end | in the mouth 2.5-2.75 s; from 3.5 s it runs into the box, no frame where the cat lets go; at 4.5 s its end has left the box and the balloon floats away |
| Prompt beats | 6 of 6; the room has windows, plants and string lights but no sofa | 6 of 6; sofa, lamps and string lights |
| Other artifacts | none seen | none seen |
| Sound | stereo, no silence, -26.0 LUFS, peak -6.2 dBFS at 2.9-3.0 s (balloon leaves the box) | stereo, no silence, -26.9 LUFS, peak -6.7 dBFS at 0.8-0.9 s (the lid) |
| fal execution | 176.8 s (queue 0.03 s) | 80.2 s (queue 0.1 s) |
| Press to ready | 182 s | 86 s |
| Credits charged | 185 | 255 |
| fal list price | $0.50 ($0.10/s) | $0.70 ($0.14/s) |
| Billed under fal's 50 % offer (to 2027-01-14) | about $0.25 | about $0.35 |
| File | 720×1280, 24 fps, 121 frames, 5.04 s | the same |
| **Verdict** | **Held, with a note** | **Held, with a note** |

Both clips and their settings: [data/clips.csv](data/clips.csv), [data/clips.json](data/clips.json).

## Findings

1. **On identity there was no difference.** Both kept the cat's face and fur on all 11 stills, and neither misspelled "2027" on any still or any frame checked.
2. **Both lost the hat in the same place**: in the last second, when the cat tips its head back to look up. HappyWan shrinks the cone from 4.0 s; Prime slides it behind the ear from 4.5 s. The hat is the smallest thing in the references, and the pose it drifts in is one no reference photo shows.
3. **Both cheat the string at the same moment.** The cat bites the string, the balloon rises past its face, and a few frames later the string runs into the box instead of the mouth. Neither clip has a frame where the cat lets go.
4. **Prime was 2.2× faster** (80 s against 177 s on fal) and **cost 1.4× as much** (255 against 185 credits).
5. **Where they differ is the staging.** Prime's room reads as a living room (a sofa, lamps) and its lid lands on the floor in view; HappyWan keeps the balloon and its "2027" in frame to the last frame, which Prime lets float away.

On this pair, Prime did not buy a more faithful clip; it bought a faster one. For the same photos and prompt, HappyWan gives the same verdicts for 70 credits less.

## What was not tested

- **More than one run.** One clip per model; a second press of the same inputs gives a different clip, so these are results for these two runs, not rates.
- **1080p, longer clips, no sound.** 720p, 5 s, sound on only.
- **People, products with small print, more photos.** One drawn animal with three photos; HappyWan takes up to 50 reference images, and none of that range was tried.
- **Reference videos and audio.** HappyWan takes them on fal; RefVid does not send them to HappyWan.
- **Other models on the same inputs.** Only HappyWan and HappyWan Prime.
- **The sound, by ear.** Only loudness and peaks were measured.

## Cite

Louis Chi, *HappyWan vs HappyWan Prime: the same photos, the same prompt, one variable*, RefVid, 2027-01-01, https://refvid.com/research/happywan-vs-happywan-prime. Data: https://github.com/ocxers/refvid-consistency-benchmark/tree/main/studies/2027-01-01-happywan-vs-happywan-prime.
