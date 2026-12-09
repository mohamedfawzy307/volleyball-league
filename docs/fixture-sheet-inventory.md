# Fixture sheet inventory (source evidence)

What we actually have on disk, and what each sheet says. Written 2026-12-09 while the
Facebook route was blocked by a login wall. Nothing here is inferred: every line marked
**verified** was read off the image in this session.

## Why this file exists

The four stages `13g`, `12g`, `11b`, `10g` were loaded into `data/league.json` from a
single round each, which is why most November/December results in the results CSV could
not be attached to a fixture. The 35 sheet images in `/downloads` were assumed to be
single-round pages. That assumption is wrong: they are **consecutive pages of long,
multi-page round schedules**, and the app is missing the rounds they carry.

## 12 سنة بنات — verified pages

Header on every page: «مرحلة / براعم ١٢ سنة بنات مواليد ٢٠١٥» + «الجدول بعد اعتذار نادى
المقطم». Columns: م (row), اليوم (date, printed sideways), الفريقان, التوقيت, الملعب.

| image | rows | date on sheet | notes |
|---|---|---|---|
| image-1057fda9.jpg | 1–20 | 2026-12-10 | venues: ١٥ مايو، الجزيرة، العبور، الغابة، المعادى، طيران التجمع، هليوبوليس |
| image-262abd49.jpg | 21–40 | 2026-12-11 | venues: حلوان، الصيد بالقطامية، العبور، النصر، م ش التجمع، م ش الجزيرة، مصر للبترول |
| image-250b9835.jpg | 41–60 | 2026-12-12 | venues: القطامية بترو سبورت، الجيش، أهلى م نصر، زهور التجمع، مدينة نصر، هليوبوليس الشروق ١/٢ |
| image-366d69f8.jpg | 81–100 | 2026-12-12 | venues: بلاتينيوم، الطيران، دجلة التجمع، دجلة اللوتس، دجلة شيراتون، زهور مدينة نصر، هليوبوليس |
| image-ecd39e93.jpg | 101–120 | 2026-12-12 | venues: زهور التجمع، العبور، المعادى، المقاولون، مصر للبترول، مصر للتأمين، هليوبوليس |

| image-e7b00caf.jpg | 121–140 | 2026-12-12 | venues: هليوبوليس الشروق ٢، الجزيرة، الشمس، القاهرة، دجلة المعادى، دجلة شيراتون، هليوبوليس الشروق ١ |
| image-8e1a66df.jpg | 141–160 | 2026-12-12 | venues: القطامية بترو سبورت، الصيد بالقطامية، العبور، أهلى م نصر، دجلة التجمع، زهور مدينة نصر، مدينة نصر |

The eighth image (`image-41ccbc22.jpg`) has not been read yet; by elimination it is rows
61–80. The round is therefore a complete **160-match schedule over 10–12 Dec 2026**, far
more than the single 8 Dec round that is currently in the feed. Row count is confirmed:
the last page ends at row 160.

Bye rows print as `by` with «لا غي» in the time and venue columns (e.g. row 9, row 35, row
55, row 86, row 115) and must not become fixtures.

## Other stages

Stage-to-image grouping from the earlier session (not re-verified this session):

- 11 بنين: image-3ef33138, 66aeac9c, 4a958b0e
- 10 بنات: image-bedbf101, 3df34fe3, 3b09ea3b, ce5f6ad3, b83c281f, 3cbed365, 4c832820, 8ae72b5c
- 9 بنين: image-ee5513ea, 2b291a18
- 9 بنات: image-d8f33374, b84bb908, 8ae56043, d1bf659c
- 10 بنين: image-c367c153, 21196cb1
- 12 بنين: image-3e235b0d, 3546557a, fc585f16, 26be18ff
- 13 بنين: image-7fe5f805, aa5efa23, f753c820, 124ff203
- 13 بنات: **no image on disk at all**

## What is not available anywhere on disk

- Any sheet for 13 سنة بنات.
- Any round of any stage before the ones already in the feed.

## Team names on the 12g sheet that are not in `data/league.json`

Read off the verified pages: م ش جمجرة، التنمية الشبابية بالجزيرة، التنمية الشبابية بالتجمع،
زهور مدينة نصر، هليوبوليس الشروق ١، هليوبوليس الشروق ٢، سيتى كلوب الشروق، سيتى كلوب العبور،
دجلة شيراتون، دجلة اللوتس، القطامية بترو سبورت، مصر للتأمين، السكة الحديد، بلاتينيوم.
Loading this round needs a name-mapping decision, not a guess: several of these are the
same club printed differently from the feed.
