# Fixture sheet inventory (source evidence)

Last updated 2026-12-09 20:45 EET. Written after the Facebook route hit a login wall.
Everything in the tables below was read off the image itself. Nothing is inferred.

## Why this file exists

`data/league.json` carries four stages (`13g`, `12g`, `11b`, `10g`) from a single round
each. That is why most rows of the results CSV could not be attached to a fixture: the
rounds the results belong to were never loaded.

The 35 sheet images in `/downloads` were assumed to be one round per image. That was
wrong. They are **consecutive pages of long multi-page round schedules**, and the round
they carry is not the round currently in the feed. The missing fixtures are on disk.

## 12 سنة بنات — fully read (8 of 8 pages)

Every page header: «مرحلة / براعم ١٢ سنة بنات مواليد ٢٠١٥» and «الجدول بعد اعتذار نادى
المقطم». Columns: م (row), اليوم (date, printed sideways), الفريقان, التوقيت, الملعب.
Times print without ص/م: 5:00–8:00 are evening slots.

| image | rows | date on banner | venues on page |
|---|---|---|---|
| image-1057fda9.jpg | 1–20 | 2026-12-10 | ١٥ مايو، الجزيرة، العبور، الغابة، المعادى، طيران التجمع، هليوبوليس |
| image-262abd49.jpg | 21–40 | 2026-12-11 | حلوان، الصيد بالقطامية، العبور، النصر، م ش التجمع، م ش الجزيرة، مصر للبترول |
| image-250b9835.jpg | 41–60 | 2026-12-12 | القطامية بترو سبورت، الجيش، أهلى م نصر، زهور التجمع، مدينة نصر، هليوبوليس الشروق ١/٢ |
| image-41ccbc22.jpg | 61–80 | 2026-12-11 | دي سبورتس جاردينيا، السكة الحديد، الشمس، القاهرة، المقاولون، دجلة اللوتس، دجلة المعادى |
| image-366d69f8.jpg | 81–100 | 2026-12-12 | بلاتينيوم، الطيران، دجلة التجمع، دجلة اللوتس، دجلة شيراتون، زهور مدينة نصر، هليوبوليس |
| image-ecd39e93.jpg | 101–120 | 2026-12-12 | زهور التجمع، العبور، المعادى، المقاولون، مصر للبترول، مصر للتأمين، هليوبوليس |
| image-e7b00caf.jpg | 121–140 | 2026-12-12 | هليوبوليس الشروق ٢، الجزيرة، الشمس، القاهرة، دجلة المعادى، دجلة شيراتون، هليوبوليس الشروق ١ |
| image-8e1a66df.jpg | 141–160 | 2026-12-12 | القطامية بترو سبورت، الصيد بالقطامية، العبور، أهلى م نصر، دجلة التجمع، زهور مدينة نصر، مدينة نصر |

The round is a complete **160-match schedule**, last row is 160, so nothing is missing
from the set. Dates as printed: 10 Dec for rows 1–20, 11 Dec for rows 21–40 and 61–80,
12 Dec for the rest. **Re-check each date column when transcribing**: the date is printed
sideways in one column for the whole page and is easy to misread.

Bye rows print as `by` with «لا غي» in the time and venue columns (rows 9, 35, 55, 75, 86,
115, 138, 146 on this round). They are not fixtures and must not be loaded.

## Other stages — images on disk, dates NOT yet verified

The stage-to-image grouping below came from the earlier session and is reliable as a
grouping, but **no page outside 12g has been read since the multi-page discovery**. A
fresh agent must open each page and record row range, date banner and venues before
loading anything.

- 11 بنين: image-3ef33138, image-66aeac9c, image-4a958b0e (3 pages)
- 10 بنات: image-bedbf101, image-3df34fe3, image-3b09ea3b, image-ce5f6ad3, image-b83c281f, image-3cbed365, image-4c832820, image-8ae72b5c (8 pages)
- 9 بنين: image-ee5513ea, image-2b291a18 (2 pages)
- 9 بنات: image-d8f33374, image-b84bb908, image-8ae56043, image-d1bf659c (4 pages)
- 10 بنين: image-c367c153, image-21196cb1 (2 pages)
- 12 بنين: image-3e235b0d, image-3546557a, image-fc585f16, image-26be18ff (4 pages)
- 13 بنين: image-7fe5f805, image-aa5efa23, image-f753c820, image-124ff203 (4 pages)

Page counts suggest those stages are smaller than 12g, so each page may cover a whole
round rather than a slice of one. Verify before assuming either way.

## The one true gap: ١٣ سنة بنات

There is **no sheet for 13 سنة بنات on disk at all**. Nothing in `/downloads` belongs to
that stage. The six blocked 13g results (6/12 الغابة الرياضي (أ) × المقاولون (أ),
7/12 مصر للبترول (١٣أ) × بتروسبورت) cannot be attached until a 13g sheet arrives from the
results agent or from the user. Facebook was the only online route and it now shows a
login wall to a logged-out session.

## Name mapping policy (decided by the user, 2026-12-09)

Use the name **exactly as printed on the official sheet**. Map a printed name onto an
existing team only when it is unmistakably the same club — same words, formatting only
(e.g. «مصر للبترول (١٣أ)» → «مصر للبترول أ»). Where it is not unmistakable, add a new
team with the printed name. A wrong team on a schedule shown to a club is worse than an
unfamiliar name.

Every mapping decision and every new team added must be recorded here so the user can
review and correct the list.

### Mapping decisions recorded so far

None. No sheet has been loaded since this policy was set.

### New teams that the 12g round will need (printed names, not yet added)

Read off the verified pages: م ش جمجرة، التنمية الشبابية بالجزيرة، التنمية الشبابية بالتجمع،
زهور مدينة نصر، هليوبوليس الشروق ١، هليوبوليس الشروق ٢، سيتى كلوب الشروق، سيتى كلوب العبور،
دجلة شيراتون، دجلة اللوتس، القطامية بترو سبورت، مصر للتأمين، السكة الحديد، بلاتينيوم،
دي سبورتس جاردينيا.

Check each against the existing 75 teams in `data/league.json` before adding: some are the
same club printed differently and are exact-format matches, which the policy allows.

## What a fresh agent has to do to finish the load

1. Open `data/league.json`; list the existing 75 team names and the round ids already
   present per stage (that is the baseline to compare printed names against).
2. For 12g: transcribe the 8 pages above into fixtures (160 matches), skipping `by` rows.
   Wire them into the 12g competition as a new round, keeping the existing 8 Dec round.
3. For every other stage: read each page listed above, record row range/date/venues here
   first, then transcribe and wire the same way.
4. Apply the mapping policy above; append each decision to this file.
5. Regenerate/verify `data/league.json`, push, and let CI publish (local APK builds run out
   of memory — CI is the only build route).
6. Then re-run `python3 tools/match_results.py` to see which of the blocked results CSV
   rows now find a fixture. Expect the 24 وادي دجلة النخيل rows and the 13b 30/11 unnamed
   row to stay out by decision, and the 12b 7/12 row to stay out unless a 7/12 fixture
   between زهور التجمع and هليوبوليس الشروق exists.
