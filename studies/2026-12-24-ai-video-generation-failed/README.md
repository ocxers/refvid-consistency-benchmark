# Why AI video generation fails: 2,963 real jobs on 11 models, counted by outcome

Study #2 of the RefVid studies, 2026-12-24. Author: Louis Chi, [RefVid](https://refvid.com). Page: **[refvid.com/research/ai-video-generation-failed](https://refvid.com/research/ai-video-generation-failed)** (also in German, French, Spanish, Portuguese, Japanese, Korean and Chinese). Licence: [CC BY 4.0](../../LICENSE).

![How users' reference-to-video jobs ended, per model](figures/outcomes-by-model.jpg)

## Question

When an AI video generation fails, what failed? And does that differ by model? Searches like "kling ai video generation failed" ask it every day; this study answers it from every job people ran on RefVid, not from a test set.

## Short answer

- People outside our team started **2,963** generations between 2026-10-27 and 2026-12-23. **2,648 finished** (89.4%) and **315 failed** (10.6%).
- **280 of the 315 failures (88.9%) were the model's safety filter refusing the prompt or the photos**, not something that broke. Only **35 jobs (1.2% of all)** failed for another reason: 15 busy or timed out, 8 had a photo the model could not read, 8 other errors, 4 unknown (the account was later deleted, so the error text is gone).
- Refusals differ a lot by model. Of the reference-to-video jobs: **Wan 3.0 refused 32 of 61 (52.5%)**, Vidu Q4 8 of 31 (25.8%), MiniMax H3 13 of 66 (19.7%), Kling 3.0 Omni 155 of 1,345 (11.5%), Vidu Q2 53 of 987 (5.4%), PixVerse C1 7 of 162 (4.3%), **Kling 4 1 of 123 (0.8%)**. Seedance 2.5 refused all 3 jobs it got, 2 of them as photos of "real people".
- Wan 3.0's refusals are not one person retrying: they came from 19 different accounts, at most 5 from one.

## Method

- Source: RefVid's production database, read-only, on 2026-12-24 at 00:35 UTC. Every row of `generations` (3,210 jobs) plus `generation_usage` (15 jobs whose accounts were later deleted, kept without any link to the person). Our own team and test accounts (6 accounts) are counted separately and left out of the numbers above.
- Only counts per model leave the database. No email, prompt, photo, video or user id was read out or published.
- A failed job's stored error is the provider's own message (fal, or BytePlus for some Seedance jobs). It is classified with RefVid's own rules, the same ones the studio uses to tell people what to do (`classifyFailure` in RefVid's `src/lib/failures.ts`): **refused** = content policy, moderation, "sensitive", safety, audit or upload-filter messages, plus Seedance's "likenesses of real people"; **busy** = timeouts, runner and downstream errors; **photo** = an image the model could not read or download; **other** = everything else.
- **Refunded** = the credits ledger holds a refund entry for that job. 300 of the 315 failures were refunded; the other 15 were all free-tier clips.
- [`query.sql`](query.sql) is the exact read; the classification and counting are described above.

## Results: reference-to-video (photos of a subject + a prompt)

| Model | Jobs | Accounts | Finished | Refused by the safety filter | Failed for another reason | First and last job |
| --- | --- | --- | --- | --- | --- | --- |
| Kling 3.0 Omni, 720p | 1,345 | 1,124 | 1,161 | 155 (11.5%) | 29 (2.2%) | 2026-10-27 to 12-23 |
| Vidu Q2 | 987 | 951 | 932 | 53 (5.4%) | 2 (0.2%) | 2026-11-05 to 12-23 |
| PixVerse C1 | 162 | 156 | 155 | 7 (4.3%) | 0 | 2026-11-02 to 12-23 |
| Kling 4 | 123 | 51 | 122 | 1 (0.8%) | 0 | 2026-10-27 to 12-23 |
| MiniMax H3 | 66 | 57 | 53 | 13 (19.7%) | 0 | 2026-11-05 to 12-17 |
| Wan 3.0 | 61 | 38 | 29 | 32 (52.5%) | 0 | 2026-10-27 to 12-14 |
| Vidu Q4 | 31 | 24 | 23 | 8 (25.8%) | 0 | 2026-11-02 to 11-28 |
| Kling 3.0 Omni, 1080p | 26 | 17 | 25 | 0 | 1 | 2026-10-28 to 12-22 |
| Happy Horse 1.1 | 6 | 3 | 6 | 0 | 0 | 2026-11-06 to 12-11 |
| Seedance 2.5 (fal) | 3 | 1 | 0 | 3 (2 as "real people") | 0 | 2026-10-27 |
| Gemini Omni Flash | 1 | 1 | 1 | 0 | 0 | 2026-11-14 |

## Results: text only and video edit

| Model | Mode | Jobs | Finished | Refused | Other failures |
| --- | --- | --- | --- | --- | --- |
| Kling 3.0 Omni, 720p | text only | 58 | 49 | 6 | 3 (busy) |
| Vidu Q2 | text only | 44 | 44 | 0 | 0 |
| MiniMax H3 | text only | 22 | 22 | 0 | 0 |
| PixVerse C1 | text only | 7 | 7 | 0 | 0 |
| Kling 4 | text only | 7 | 7 | 0 | 0 |
| Wan 3.0 | text only | 5 | 3 | 2 | 0 |
| Kling 3.0 Omni, 1080p | text only | 2 | 2 | 0 | 0 |
| Gemini Omni Flash | text only | 1 | 1 | 0 | 0 |
| Kling 4 | video edit | 6 | 6 | 0 | 0 |

Our own accounts (model checks, showcase, series takes), for comparison: 262 jobs, 256 finished, 6 failed, 2 of them refused (Kling 4).

## What this does and does not show

- **Not a controlled test.** Every job had different photos and a different prompt from a different person, and people chose the model. Kling 3.0 Omni at 720p is where an account that never paid starts, and Vidu Q2 (not in the model list) is what the light-tier accounts run on, so these two saw the widest mix of inputs and of people. A refusal rate here is the rate for what our users sent, not a property of the model alone.
- **Small samples say little.** Happy Horse 1.1 (6 jobs), Seedance 2.5 (3) and Gemini Omni Flash (2) are listed so nothing is left out, not to rank them.
- **Which part was refused is mostly unknown.** fal names the refused field in only 4 of the 280 refusals (3 prompts on MiniMax H3, 1 prompt on Wan 3.0 text only); the rest name neither or both.
- **Models update under the same name**; every row carries its dates.

## Not tested yet

No job from a user yet: Kling 4.5 Preview, Seedance 2.6, MAGI-2, FLUX 3.1 Video, Muse Video 2 (only our own checks). Switched off in RefVid: Seedance 2.6 Flash, Seedance 2.5 Flash, PixVerse V7.

## Files

- [`data/outcomes.csv`](data/outcomes.csv), [`data/outcomes.json`](data/outcomes.json): one row per model endpoint and account group (`users` / `own`), with jobs, accounts, finished, failed, refused (and refused as real people), busy, photo, other and unknown failures, refunds, the number of accounts that had a refusal and the most refusals from one account, first and last day.
- [`figures/outcomes-by-model.jpg`](figures/outcomes-by-model.jpg): the chart above, drawn from `outcomes.json`.

## Cite

Louis Chi, *Why AI video generation fails: 2,963 real jobs on 11 models, counted by outcome*, RefVid, 2026-12-24, https://refvid.com/research/ai-video-generation-failed. Data: https://github.com/ocxers/refvid-consistency-benchmark/tree/main/studies/2026-12-24-ai-video-generation-failed.
