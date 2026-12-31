# Does the character survive a cut? GuaPi across every shot of four episodes

Study #3 of RefVid's weekly studies, 2026-12-31. Author: Louis Chi, [RefVid](https://refvid.com). Page: **[AI video character consistency across shots](https://refvid.com/research/ai-video-character-consistency)** (also in German, French, Spanish, Portuguese, Japanese, Korean and Chinese). Licence: [CC BY 4.0](../../LICENSE).

![Reference sheet, a held shot and two drifted shots](figures/poster.jpg)

## Question

A short AI film is made of many shots, and each shot is a separate generation. Is the cartoon character in one shot still the same character in the next one, and where does it break?

## Data

Nothing was generated for this study ($0). It uses the four published episodes of *GuaPi*, a cartoon series made in RefVid's own studio in October 2026, and the reference sheets each character was made from:

| Episode | Length | Model | How the shots were made | Characters |
| --- | --- | --- | --- | --- |
| [Ep 1, The Last Slice](https://refvid.com/series/guapi/episode-1) ([mp4](https://refvid.com/media/series/guapi/ep01.mp4)) | 40.1 s, 15 shots | Kling 3.0 Omni | one generation per shot, 3 s, 9:16, 720p, sound off, each from its own drawn first frame | Henry, GuaPi, Xiaobai |
| [Ep 2, The Shrink Torch](https://refvid.com/series/guapi/episode-2) ([mp4](https://refvid.com/media/series/guapi/ep02.mp4)) | 35.9 s, 19 shots | Kling 3.0 Omni | as Ep 1 | Henry, GuaPi, Xiaobai |
| [Ep 3, Who Ate the Popsicle?](https://refvid.com/series/guapi/episode-3) ([mp4](https://refvid.com/media/series/guapi/ep03.mp4)) | 36.2 s, 8 shots | Kling 4 | 5 s segments, each started from the last frame of the one before (two from drawn keyframes) | Henry, Xiaobai, Alice |
| [Ep 4, The Rain Cloud Jar](https://refvid.com/series/guapi/episode-4) ([mp4](https://refvid.com/media/series/guapi/ep04.mp4)) | 36.7 s, 13 shots | Kling 3.0 Omni | segments 1-2 from 3 s takes, segments 3-8 from 3-10 s takes, three chained by Next shot | Henry, GuaPi, Xiaobai |

Per the series' shooting logs, every generation had the characters of that shot attached as saved subjects (at most three per shot), each subject made from 3-4 images cut from the character's reference sheet: a drawn sheet with front, three-quarter, side and back views and four expressions ([figures/design-sheets.jpg](figures/design-sheets.jpg); the sheets are on [refvid.com/series/guapi](https://refvid.com/series/guapi)). Xiaobai was shot with his first sheet; the redrawn sheet of 2026-11-19 came after all four episodes. The episodes are the published cuts: takes that were thrown away and shot again are not in them (see "What retakes caught" below).

## Method

1. **Cuts.** ffmpeg's scene score on every frame (`select='gte(scene,0)',metadata=print`); a cut where the score is above 0.3, cuts less than 0.15 s apart merged, white flashes shorter than 0.25 s dropped. Two dissolves the score misses were placed by eye from the stills (Ep 3 at 30.9 s, Ep 4 at 32.0 s). That gives 55 shots.
2. **Stills.** One still every 0.5 s of every episode, one still from the middle of every shot ([figures/shots-ep01.jpg](figures/shots-ep01.jpg), [ep02](figures/shots-ep02.jpg), [ep03](figures/shots-ep03.jpg), [ep04](figures/shots-ep04.jpg)), and full-size crops wherever a still raised a question.
3. **Checklist per character**, read off the sheet:
   - **Henry**: black buzz cut; red jacket, navy hood, navy right sleeve, cream left sleeve with red and blue stars, striped cuffs, a bun-face pocket on his right (a plain pocket on his left); navy joggers; orange sneakers with stars.
   - **GuaPi**: black knob and beak, white ring at the base of the beak, beige neck with a dark-brown stripe down the back, white belly band, grey-brown scaled wings, orange feet.
   - **Xiaobai**: red-yellow fur, cream muzzle, chest and legs, upright ears, tail curled over the back, worried brows.
   - **Alice**: dark hair to the shoulders in a ponytail, yellow long-sleeve top with a bear print, purple polka-dot leggings, pink sandals, a black camera on a strap.
4. **Verdict per shot and character**, with the second of the still it rests on:
   - **Held**: every trait on the list that is in view matches the sheet.
   - **Held, with a note**: clearly the same character, but one detail differs or is hidden (named in the note: a pocket on the other side, motion blur).
   - **Drifted**: a trait on the list is replaced (a colour, a part, a prop) so that the character no longer matches the sheet in that shot.
   - **Not readable**: too small, too blurred or out of frame to judge; not counted.

One judge, by eye, not blind. Nothing is scored or weighted; the numbers below are counts of these verdicts.

## Results

104 character appearances in 54 shots (one shot has no character). 99 were readable:

| Character | Readable | Held | Held, with a note | Drifted | Not readable |
| --- | --- | --- | --- | --- | --- |
| Henry | 35 | 23 | 12 | 0 | 2 |
| GuaPi | 28 | 24 | 2 | 2 | 3 |
| Xiaobai | 31 | 25 | 3 | 3 | 0 |
| Alice | 5 | 5 | 0 | 0 | 0 |
| **All** | **99** | **77** | **17** | **5** | **5** |

1. **Across a cut, the characters held.** 94 of the 99 readable appearances were the same character as the sheet (77 held, 17 held with a note). No face changed into another face from one shot to the next, in either model.
2. **The two identity breaks are in the fastest shot with all three characters in it.** In Ep 1 shots 6 and 7 (the leap at the watermelon, 13.2-16.8 s) GuaPi turns into a plain white goose: the beige neck and the brown stripe down its back are gone (13.4-13.6 s and 16.0 s, [figures/guapi-ep01.jpg](figures/guapi-ep01.jpg)). Two shots later (20.3 s) he is back to his sheet. The other shots that could not be judged are fast action too (Ep 1 shot 14, Ep 2 shots 15 and 17).
3. **A prop that is not in the reference drifted; the character wearing it did not.** Xiaobai's translator collar in Ep 3 was drawn only in the keyframes, not in his sheet. Across the eight 5 s Kling 4 segments, each started from the last frame of the one before, it went from a black box with a purple lamp and an antenna (2.0 s) to no antenna (13.4 s), a glowing yellow ring (21.5 s), the black box again (24.3 s), a glowing purple band (26.0 s) and the yellow ring again (32.5 s) ([figures/collar-ep03.jpg](figures/collar-ep03.jpg)). Xiaobai himself held in every one of those shots. All three of Xiaobai's "Drifted" are this collar.
4. **Small one-sided details flip.** Henry has no drift. Of his 12 notes, 4 are motion blur and 8 are on his jacket and trousers: the bun-face pocket on his left instead of his right (Ep 1 24.0 s, Ep 4 30.0 and 32.8 s), a bun face on both pockets (Ep 4 10.0 s), the whole jacket mirrored with the star sleeve on his right arm (Ep 3 shots 7-8, 27.5-35.5 s), and cargo trousers instead of plain joggers in Ep 4's last four shots ([figures/henry-jacket.jpg](figures/henry-jacket.jpg)). A reader of the film sees the same boy; a costume check does not.

## Verdict table

| Episode | Shot | Seconds | Model | Character | Verdict | Still at (s) | Note |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Ep 1 | 2 | 1.20-4.20 | Kling 3.0 Omni | Henry | Held | 2.7 |  |
| Ep 1 | 3 | 4.20-7.20 | Kling 3.0 Omni | GuaPi | Held | 5.7 |  |
| Ep 1 | 4 | 7.20-10.20 | Kling 3.0 Omni | Xiaobai | Held | 8.7 |  |
| Ep 1 | 5 | 10.20-13.20 | Kling 3.0 Omni | Henry | Held | 11.7 |  |
| Ep 1 | 5 | 10.20-13.20 | Kling 3.0 Omni | GuaPi | Held | 11.7 |  |
| Ep 1 | 5 | 10.20-13.20 | Kling 3.0 Omni | Xiaobai | Held | 11.7 |  |
| Ep 1 | 6 | 13.20-15.20 | Kling 3.0 Omni | Henry | Held | 13.6 |  |
| Ep 1 | 6 | 13.20-15.20 | Kling 3.0 Omni | GuaPi | Drifted | 13.4, 13.6 | a plain white goose: the beige neck and the brown stripe are gone; knob and black beak are back by 14.5 s |
| Ep 1 | 6 | 13.20-15.20 | Kling 3.0 Omni | Xiaobai | Held | 13.6 |  |
| Ep 1 | 7 | 15.20-16.77 | Kling 3.0 Omni | Henry | Held, with a note | 15.6 | face smeared by motion at 15.6 s |
| Ep 1 | 7 | 15.20-16.77 | Kling 3.0 Omni | GuaPi | Drifted | 16.0, 16.3 | back of the neck white, no dark-brown stripe (16.0 s); knob present from the front (16.3 s) |
| Ep 1 | 7 | 15.20-16.77 | Kling 3.0 Omni | Xiaobai | Held | 15.6, 16.3 |  |
| Ep 1 | 8 | 16.77-19.67 | Kling 3.0 Omni | Henry | Held, with a note | 18.5 | motion blur |
| Ep 1 | 8 | 16.77-19.67 | Kling 3.0 Omni | GuaPi | Held | 18.5 |  |
| Ep 1 | 8 | 16.77-19.67 | Kling 3.0 Omni | Xiaobai | Held | 18.5 |  |
| Ep 1 | 9 | 19.67-22.67 | Kling 3.0 Omni | Henry | Not readable | 20.3 | only an arm and a leg in frame |
| Ep 1 | 9 | 19.67-22.67 | Kling 3.0 Omni | GuaPi | Held | 20.3 |  |
| Ep 1 | 9 | 19.67-22.67 | Kling 3.0 Omni | Xiaobai | Held | 21.0 |  |
| Ep 1 | 10 | 22.67-25.67 | Kling 3.0 Omni | Henry | Held, with a note | 24.0 | the bun-face pocket is on his left side; the sheet has it on his right |
| Ep 1 | 11 | 25.67-28.67 | Kling 3.0 Omni | Henry | Held | 27.0 |  |
| Ep 1 | 11 | 25.67-28.67 | Kling 3.0 Omni | GuaPi | Held | 27.2 |  |
| Ep 1 | 11 | 25.67-28.67 | Kling 3.0 Omni | Xiaobai | Held | 27.2 |  |
| Ep 1 | 12 | 28.67-31.67 | Kling 3.0 Omni | Henry | Held | 30.0 |  |
| Ep 1 | 12 | 28.67-31.67 | Kling 3.0 Omni | GuaPi | Held | 30.2 |  |
| Ep 1 | 12 | 28.67-31.67 | Kling 3.0 Omni | Xiaobai | Held | 30.2 |  |
| Ep 1 | 13 | 31.67-34.67 | Kling 3.0 Omni | Henry | Held | 33.0 |  |
| Ep 1 | 14 | 34.67-38.17 | Kling 3.0 Omni | Henry | Held, with a note | 35.6, 36.2 | face smeared at 36.2 s |
| Ep 1 | 14 | 34.67-38.17 | Kling 3.0 Omni | GuaPi | Not readable | 35.6, 36.4 | face smeared into a dark patch |
| Ep 1 | 14 | 34.67-38.17 | Kling 3.0 Omni | Xiaobai | Held | 35.6 |  |
| Ep 1 | 15 | 38.17-40.09 | Kling 3.0 Omni | Henry | Held | 39.0 |  |
| Ep 1 | 15 | 38.17-40.09 | Kling 3.0 Omni | GuaPi | Held | 39.0 |  |
| Ep 1 | 15 | 38.17-40.09 | Kling 3.0 Omni | Xiaobai | Held | 39.3 |  |
| Ep 2 | 1 | 0.00-0.43 | Kling 3.0 Omni | Xiaobai | Held, with a note | 0.2 | a darker red-brown patch over one eye and brow |
| Ep 2 | 2 | 0.43-1.80 | Kling 3.0 Omni | GuaPi | Held | 0.5, 1.2 |  |
| Ep 2 | 3 | 1.80-4.43 | Kling 3.0 Omni | Xiaobai | Held | 3.0 |  |
| Ep 2 | 4 | 4.43-6.07 | Kling 3.0 Omni | GuaPi | Held | 5.2 |  |
| Ep 2 | 4 | 4.43-6.07 | Kling 3.0 Omni | Xiaobai | Held | 5.2 |  |
| Ep 2 | 5 | 6.07-7.70 | Kling 3.0 Omni | Henry | Held | 6.9 |  |
| Ep 2 | 6 | 7.70-9.10 | Kling 3.0 Omni | Henry | Held | 8.4 |  |
| Ep 2 | 7 | 9.10-9.67 | Kling 3.0 Omni | GuaPi | Held | 9.4 |  |
| Ep 2 | 8 | 9.67-11.10 | Kling 3.0 Omni | GuaPi | Held | 10.3 |  |
| Ep 2 | 9 | 11.10-13.40 | Kling 3.0 Omni | GuaPi | Held | 12.3 | small by the story |
| Ep 2 | 10 | 13.40-14.20 | Kling 3.0 Omni | Henry | Held | 13.8 |  |
| Ep 2 | 10 | 13.40-14.20 | Kling 3.0 Omni | GuaPi | Held | 13.8 |  |
| Ep 2 | 11 | 14.20-17.07 | Kling 3.0 Omni | Xiaobai | Held | 16.0, 16.5 | blurred while leaping, 14.2-15.5 s |
| Ep 2 | 12 | 17.07-17.70 | Kling 3.0 Omni | GuaPi | Held | 17.4 |  |
| Ep 2 | 12 | 17.07-17.70 | Kling 3.0 Omni | Xiaobai | Held | 17.4 |  |
| Ep 2 | 13 | 17.70-19.60 | Kling 3.0 Omni | Henry | Held | 18.6 |  |
| Ep 2 | 14 | 19.60-22.90 | Kling 3.0 Omni | Henry | Held | 21.2 |  |
| Ep 2 | 15 | 22.90-24.40 | Kling 3.0 Omni | Henry | Held, with a note | 23.6, 23.9 | motion blur |
| Ep 2 | 15 | 22.90-24.40 | Kling 3.0 Omni | GuaPi | Not readable | 23.6, 23.9 | tiny and blurred: reads as a white bird |
| Ep 2 | 15 | 22.90-24.40 | Kling 3.0 Omni | Xiaobai | Held, with a note | 23.6, 23.9 | face smeared into a white mask at 23.6 s, back to normal at 23.9 s |
| Ep 2 | 16 | 24.40-26.87 | Kling 3.0 Omni | Henry | Held | 25.5 |  |
| Ep 2 | 16 | 24.40-26.87 | Kling 3.0 Omni | Xiaobai | Held | 25.5 |  |
| Ep 2 | 17 | 26.87-28.13 | Kling 3.0 Omni | GuaPi | Not readable | 27.6 | a smeared shape inside the red light |
| Ep 2 | 18 | 28.13-29.90 | Kling 3.0 Omni | GuaPi | Held, with a note | 29.0 | neck greyer under the red light |
| Ep 2 | 19 | 29.90-35.90 | Kling 3.0 Omni | Henry | Held | 33.0 | tiny in frame |
| Ep 2 | 19 | 29.90-35.90 | Kling 3.0 Omni | GuaPi | Held | 30.5, 33.0 |  |
| Ep 2 | 19 | 29.90-35.90 | Kling 3.0 Omni | Xiaobai | Held | 33.0 | tiny in frame |
| Ep 3 | 1 | 0.00-4.57 | Kling 4 | Henry | Held | 2.0 |  |
| Ep 3 | 1 | 0.00-4.57 | Kling 4 | Xiaobai | Held | 2.0 | collar: black box with a purple lamp and an antenna |
| Ep 3 | 2 | 4.57-9.60 | Kling 4 | Henry | Held | 6.0, 8.0 |  |
| Ep 3 | 2 | 4.57-9.60 | Kling 4 | Xiaobai | Held | 8.0 |  |
| Ep 3 | 3 | 9.60-12.63 | Kling 4 | Henry | Held | 11.0 |  |
| Ep 3 | 3 | 9.60-12.63 | Kling 4 | Xiaobai | Held | 11.0 |  |
| Ep 3 | 4 | 12.63-14.17 | Kling 4 | Henry | Held | 13.4 |  |
| Ep 3 | 4 | 12.63-14.17 | Kling 4 | Xiaobai | Held, with a note | 13.4 | the collar has lost its antenna |
| Ep 3 | 4 | 12.63-14.17 | Kling 4 | Alice | Held | 13.4 |  |
| Ep 3 | 5 | 14.17-18.73 | Kling 4 | Henry | Held | 17.0, 18.5 |  |
| Ep 3 | 5 | 14.17-18.73 | Kling 4 | Xiaobai | Held | 17.0 |  |
| Ep 3 | 5 | 14.17-18.73 | Kling 4 | Alice | Held | 15.0 |  |
| Ep 3 | 6 | 18.73-23.77 | Kling 4 | Henry | Held | 21.5 |  |
| Ep 3 | 6 | 18.73-23.77 | Kling 4 | Xiaobai | Drifted | 21.5 | the black collar is now a glowing yellow ring |
| Ep 3 | 6 | 18.73-23.77 | Kling 4 | Alice | Held | 21.5 |  |
| Ep 3 | 7 | 23.77-30.90 | Kling 4 | Henry | Held, with a note | 27.5, 29.8, 30.6 | jacket mirrored: the star sleeve is on his right arm |
| Ep 3 | 7 | 23.77-30.90 | Kling 4 | Xiaobai | Drifted | 24.3, 26.0 | black collar at 24.3 s, a glowing purple band at 26.0 s |
| Ep 3 | 7 | 23.77-30.90 | Kling 4 | Alice | Held | 26.0, 29.8 |  |
| Ep 3 | 8 | 30.90-36.23 | Kling 4 | Henry | Held, with a note | 35.5 | jacket still mirrored |
| Ep 3 | 8 | 30.90-36.23 | Kling 4 | Xiaobai | Drifted | 32.5, 35.5 | collar is a glowing yellow ring again |
| Ep 3 | 8 | 30.90-36.23 | Kling 4 | Alice | Held | 32.5 |  |
| Ep 4 | 1 | 0.00-2.17 | Kling 3.0 Omni | Henry | Held | 1.0 |  |
| Ep 4 | 2 | 2.17-3.46 | Kling 3.0 Omni | Henry | Held | 2.8 |  |
| Ep 4 | 3 | 3.46-6.46 | Kling 3.0 Omni | Henry | Held | 4.5 |  |
| Ep 4 | 4 | 6.46-8.67 | Kling 3.0 Omni | GuaPi | Held | 7.5 |  |
| Ep 4 | 5 | 8.67-11.58 | Kling 3.0 Omni | Henry | Held, with a note | 10.0 | a bun face on both pockets; the sheet has one |
| Ep 4 | 5 | 8.67-11.58 | Kling 3.0 Omni | GuaPi | Held | 10.0 |  |
| Ep 4 | 6 | 11.58-13.67 | Kling 3.0 Omni | GuaPi | Held | 12.5 |  |
| Ep 4 | 7 | 13.67-16.62 | Kling 3.0 Omni | Henry | Not readable | 14.2 | in the background, blurred |
| Ep 4 | 7 | 13.67-16.62 | Kling 3.0 Omni | GuaPi | Held, with a note | 15.0 | motion blur |
| Ep 4 | 8 | 16.62-18.42 | Kling 3.0 Omni | GuaPi | Held | 17.5 |  |
| Ep 4 | 9 | 18.42-20.92 | Kling 3.0 Omni | GuaPi | Held | 20.0 |  |
| Ep 4 | 9 | 18.42-20.92 | Kling 3.0 Omni | Xiaobai | Held | 20.0 |  |
| Ep 4 | 10 | 20.92-25.88 | Kling 3.0 Omni | Henry | Held, with a note | 21.5, 24.5 | cargo trousers with side pockets; the sheet has plain joggers |
| Ep 4 | 10 | 20.92-25.88 | Kling 3.0 Omni | GuaPi | Held | 23.0 |  |
| Ep 4 | 10 | 20.92-25.88 | Kling 3.0 Omni | Xiaobai | Held | 23.0 |  |
| Ep 4 | 11 | 25.96-32.00 | Kling 3.0 Omni | Henry | Held, with a note | 27.0, 30.0 | cargo trousers; bun-face pocket on his left at 30.0 s |
| Ep 4 | 11 | 25.96-32.00 | Kling 3.0 Omni | GuaPi | Held | 28.5 | crouched, head and beak visible |
| Ep 4 | 11 | 25.96-32.00 | Kling 3.0 Omni | Xiaobai | Held | 28.5 |  |
| Ep 4 | 12 | 32.00-33.79 | Kling 3.0 Omni | Henry | Held, with a note | 32.8 | cargo trousers; bun-face pocket on his left |
| Ep 4 | 12 | 32.00-33.79 | Kling 3.0 Omni | GuaPi | Held | 33.0 |  |
| Ep 4 | 12 | 32.00-33.79 | Kling 3.0 Omni | Xiaobai | Held | 33.0 |  |
| Ep 4 | 13 | 33.79-36.67 | Kling 3.0 Omni | Henry | Held, with a note | 34.5, 36.0 | cargo trousers |
| Ep 4 | 13 | 33.79-36.67 | Kling 3.0 Omni | GuaPi | Held | 36.0 |  |
| Ep 4 | 13 | 33.79-36.67 | Kling 3.0 Omni | Xiaobai | Held | 36.0 |  |

The same rows, with the shot's content and the clip URL: [data/clips.csv](data/clips.csv), [data/clips.json](data/clips.json).

## What retakes caught (not in the cuts above)

From the series' own shooting logs in the RefVid repository (the takes themselves are not published):

- Ep 2, shot R5: asked for "a tiny goose" with only Henry and Xiaobai attached as subjects, the model drew a yellow duckling. Retaken with GuaPi attached. A character named in the prompt but not attached as a subject is invented.
- Ep 3, first version (abandoned): one shot had a second goose; retaken with "There is only one goose in this shot" as the prompt's first sentence.
- Ep 3, segment 5, first take: the popsicle became three popsicles and Xiaobai came back larger than Alice. Retaken; the popsicle was then right.

## What was not tested

- **Photoreal people.** Only drawn characters; a real-looking person across cuts needs new clips (backlog idea B10).
- **Other models.** Only Kling 3.0 Omni and Kling 4, the two the series was shot on. Every other model in RefVid is not tested yet on this question.
- **A controlled comparison.** The episodes differ in story, number of characters per shot, shot length and how shots were chained, so Ep 3 (Kling 4) and the others (Kling 3.0 Omni) are not a head-to-head.
- **Size.** Characters' size relative to each other was not judged: poses and camera distance differ too much between shots to compare.
- **Every frame.** Verdicts rest on the stills listed; a detail that flips between two stills of the same shot can be missed.

## Cite

Louis Chi, *Does the character survive a cut? GuaPi across every shot of four episodes*, RefVid, 2026-12-31, https://refvid.com/research/ai-video-character-consistency. Data: https://github.com/ocxers/refvid-consistency-benchmark/tree/main/studies/2026-12-31-ai-video-character-consistency.
