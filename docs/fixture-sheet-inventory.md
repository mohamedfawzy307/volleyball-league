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

> **CORRECTED 2026-12-09 20:50 EET.** The dates in the table below are WRONG: they were
> read off the page filename order instead of the printed «اليوم» column. See
> «Corrections applied 2026-12-09» at the end of this file. The rows, teams and venues
> below are correct; only the dates are not.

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

## Corrections applied 2026-12-09 (dates re-read from the printed «اليوم» column)

The earlier reading treated the «اليوم» column as one date per round. It is one date per
page, and on the 12g set one date per 19-row block. Every date below was read off the
sheet itself and checked against the printed weekday name.

**١٢ سنة بنات (8 pages).** Not a 10–12 Dec round. The printed dates are
٢٠٢٦/١١/١٠، ١٧، ٢٤، ٠١/١٢، ٠٨/١٢، ١٥/١٢، ٢٢/١٢، ٢٩/١٢ — eight consecutive Tuesdays,
19 rows per date, 8 `by` rows, 152 fixtures. The feed already held exactly those 152
pairs; every one of them was stamped 2026-12-08. Rewritten from `tools/sheets/g12_rows.py`
(152 matched, 133 dates changed, pairs identical in both directions, no duplicates).

**١١ سنة بنين (3 pages).** Not one date either: the 42 fixtures run on Thursdays
١٢/١١، ١٩/١١، ٢٦/١١، ٠٣/١٢، ١٠/١٢، ١٧/١٢، ٢٤/١٢ (6 per date). The feed had all 42 on
2026-12-06. Rewritten from `tools/sheets/g11b_rows.py` (42/42 matched, 42 changed). These
pages are headed «جدول المباريات (معدل)», i.e. the amended version.

**١٠ سنة بنات (8 pages, 120 rows).** Printed dates are Saturdays
٢٠٢٦/١١/٠٧، ١٤/١١، ٢١/١١، ٢٨/١١، ٠٥/١٢، ١٢/١٢، ١٩/١٢، ٢٦/١٢ — 15 rows per page. The feed
had all 120 on 2026-12-06. All 120 rows were read page by page and compared with the feed
in row order: pairs, courts and kick-off slots are identical, so only the date was wrong.
Dates rewritten by row (rows 1–15 → 7 Nov, 16–30 → 14 Nov, 31–45 → 21 Nov, 46–60 → 28 Nov,
61–75 → 5 Dec, 76–90 → 12 Dec, 91–105 → 19 Dec, 106–120 → 26 Dec). Pages are headed
«جدول مباريات (معدل)» — this is the amended 10g table.

What this changes in the app: 12g, 11b and 10g were each showing a whole season's group
schedule on a single day, so every one of those matches read as "past" with no result.
They now sit on their real dates.

Still to do: ١٣ سنة بنات (10-page preliminary table, 8 groups, 52 teams, starts 4 Nov) and
the 30 daily sheets, which are the only source for the middle rounds of these four stages.

### Method note

`tools/fix_round_dates.py <t-id> <rows-module>` matches sheet rows to existing fixtures by
competition + unordered team pair, rewrites date/time/venue and prints anything it cannot
match. Rows modules live in `tools/sheets/`. Use it whenever the pairs are already in the
feed; use `tools/add_round.py` to add fixtures the feed does not have.

## ١٣ سنة بنات — الدور التمهيدي loaded (2026-12-09 21:25 EET)

The gap is closed. The stage does have a sheet: a 10-page preliminary booklet posted
2026-10-28 (`/downloads/2026-10-28_13girls_prelim_p01..p10.jpg`, post 1555399833272258).
Pages 1–2 are the draw and the knockout structure; pages 3–10 are one group each.

- **8 groups, 52 teams** (groups 1–4 have 6 teams, groups 5–8 have 7 teams).
- **144 fixtures**, dates printed as ٢٠٢٦/١١/٠٤، ١١، ١٨، ٢٥، ٠٢/١٢، ٠٦/١٢ (الأحد)، ٠٩/١٢.
  6-team groups play 5 rounds, 7-team groups 7 rounds (one bye each round).
- Times ٥:٠٠ / ٦:٣٠ / ٨:٠٠ = 17:00 / 18:30 / 20:00, three matches per court per round.
- Rows transcribed in `tools/sheets/g13g_rows.py`, loaded by `tools/load_g13g_prelim.py`.
- Verification: every group is a clean single round-robin — no team appears twice in a
  round, no pair repeats, each team plays exactly 5 (or 6) matches.

The feed already held 24 13g fixtures, all stamped 2026-12-09. They turned out to be the
printed **last round** of all 8 groups, pair for pair and court for court, so they were
kept and the other 120 fixtures were added around them (no duplicates: the loader skips
any pair+date already present). One small difference left as is: group 6's 9 Dec court is
in the feed as «صالة الأهلى» and prints as «الأهلى».

### 13g mapping decisions

| printed | used | why |
|---|---|---|
| التنمية الشبابية بالجزيرة (group 4) | التنمية الشبابية بالجزيرة أ | same printed name in two groups; the feed already splits them أ/ب |
| التنمية الشبابية بالجزيرة (group 6) | التنمية الشبابية بالجزيرة ب | same |
| ١٥ مايو (group 2) | 15 مايو | formatting only (Arabic vs Latin digits) |

New teams created for 13g (printed names, no existing 13g team matched): **حلوان** (group 5),
**العبور أ** (group 6), **الغابة أ** (group 7), **القطامية بترو سبورت ب** (group 8). Teams are
stage-scoped in this feed — the same printed name in another stage keeps its own id — so
these are new even where the name exists elsewhere (e.g. حلوان in 12g).

## Results attached (2026-12-09 21:25 EET)

`tools/attach_results.py` attaches a posted result only when exactly one fixture in the
stage has the same date and both teams, and the post carries a score. Dry run by default,
`--write` to apply.

Of the 31 mapped CSV rows:

- **24 وادي دجلة النخيل rows** — out by the user's decision (Nakhil is not in the region's
  table; its opponents happen to appear in the region's fixtures on the same days).
- **1 attached**: 2026-12-06 الغابة الرياضي (أ) 2-1 المقاولون (أ) → `m13g-p101`
  (group 7, 18:30, court الطيران). This is the first 13g result in the feed.
- **6 unplaceable**, and why:
  | date | stage | post | why |
  |---|---|---|---|
  | 2026-11-30 | 13b | أشبال ١٣أ (اسم النادي غير مذكور) 3-0 الطيران | no club named — excluded by the user's rule |
  | 2026-12-04 | 9g | دجلة اللوتس … النصر | no score in the post; the fixture (m9g-28) is already marked played |
  | 2026-12-04 | 9g | بنات الأهلي 3-0 هليوليدو | no 4 Dec fixture between those two teams |
  | 2026-12-07 | 13g | مصر للبترول (١٣ أ) 3-0 بتروسبورت | 7 Dec (Monday) is not a 13g round date; no such fixture |
  | 2026-12-07 | 12b | زهور التجمع × هليوبوليس الشروق | no 7 Dec fixture; 12b plays Fridays |
  | 2026-12-09 | 12g | التجمع الأول (مواليد ٢٠١٥) 3-0 الغابة | 12g plays Tuesdays; 9 Dec is a Wednesday |

So the fixtures for those six do not exist in any sheet read so far. If a daily sheet
carries one of them it will show up when the daily sheets are loaded.

## The daily sheets — read against the feed (2026-12-09 21:30 EET)

**The filenames are one day behind the sheets.** Every page carries its own printed date in
the banner («مباريات يوم …»), and several files are named for the day they were scanned.
`2026-11-06_daily-3f9b7e86.jpg` prints ٢٠٢٦/١١/٠٧; `2026-12-09_daily-e78ce59e.jpg` prints
٢٠٢٦/١٢/١٠. Always take the printed date (the user's rule).

Each page has two stage bands, printed sideways in the المرحلة column: the long band is
usually the girls stage, the short green band the boys stage. Read the band, not the teams.

Method: rows are transcribed into `tools/sheets/daily/<printed-date>.json`, then
`python3 tools/check_daily.py` matches every row against the feed by stage + printed date +
the two teams, and prints FOUND / MISS / AMBIG plus any difference in time or court.

Pages read so far:

| file | printed | bands | result |
|---|---|---|---|
| 2026-11-04 | 2026-11-04 | 17 سنة (final, 2 rows) + 13g | 13g round 1, 24/24 found, same times and courts |
| 2026-11-06 | 2026-11-07 | 10 boys (5) + 10g (15) | 20/20 found |
| 2026-11-07 | 2026-11-08 | 12 boys + 13 boys | out of the four stages |
| 2026-11-09 | 2026-11-10 | 12g (19) | 19/19 found |
| 2026-11-10 | 2026-11-11 | 13g (24) | 24/24 found, same times and courts |
| 2026-11-11 | 2026-11-12 | 11 girls (14) + 11b (6) | 11b 6/6 found |
| 2026-11-12 | 2026-11-13 | 9 girls (8) + 9 boys (5) | out of the four stages |
| 2026-12-09 | 2026-12-10 | 11 girls (14) + 11b (6) | 11b 6/6 found |

Not one row so far is a fixture the feed lacks, and no pair is on a date the feed does not
have. The daily sheets confirm the tables already loaded rather than adding to them. The
one real difference they carry is **postponements**: a row printed «مؤجل» in the time and
court columns was called off that day, while the amended table (and so the feed) still
carries its slot.

Postponements found:

- **12g, 10/11**: القاهرة × الأهلى، الصيد بالقطامية × التنمية الشبابية بالجزيرة، الجزيرة ×
  الجيش — all three at الجزيرة, all «مؤجل» on the day. The feed has them at 17:00 / 18:30 /
  20:00 from the amended table.
- **10 boys, 7/11**: العبور × دجلة شيراتون and هليوبوليس الشروق × دجلة التجمع — «مؤجل»;
  the feed has 18:00 / 19:00 at هليوبوليس الشروق.
- **10g, 7/11**: دي سبورتس × سيتى كلوب العبور — «مؤجل»; the feed has 17:00 at م ش التجمع.

No new date is printed for any of them anywhere on the page, so nothing was changed: the
fixtures stay where the amended table puts them, and the app shows them as past with
«النتيجة لم تحدد بعد», which is the honest reading.

One time difference worth noting: 12g 10/11 دجلة المعادى × حلوان prints 6:00 on the day
sheet and sits at 17:00 in the feed (amended table). The amended table wins; the day sheet
is the earlier version.

Pages read since (all confirmed, nothing added):

| file | printed | bands | result |
|---|---|---|---|
| 2026-11-13 | 2026-11-14 | 10 boys (2) + 10g (15) | 17/17 found |
| 2026-11-16 | 2026-11-17 | 12g (19) | 19/19 found |
| 2026-11-17 | 2026-11-18 | 13g groups 2-8 (21) | 21/21 found |
| 2026-11-24 | 2026-11-25 | 13g groups 5-8 (12) | 12/12 found |
| 2026-11-30 | 2026-12-01 | 12g (16) | 16/16 found |
| 2026-12-01 | 2026-12-02 | 3 unlabelled rows + 13g (24) | 13g 24/24 found |
| 2026-12-08 | 2026-12-09 | 13g, all 8 groups (24) | 24/24 found, every time and court identical |

The 9 Dec page confirms the 24 fixtures that were already in the feed before this load, pair
for pair, court for court, including «صالة الأهلى» for group 6 — so that round needed no
correction.

**13g round 3 and 5 times.** The 18 Nov and 2 Dec day sheets print group 3 and group 7 at
٥:٣٠ / ٧:٠٠ / ٨:٣٠ (17:30 / 19:00 / 20:30) while the preliminary booklet prints
٥:٠٠ / ٦:٣٠ / ٨:٠٠ for the same blocks. The feed keeps the booklet's times. One of the two
is the true kick-off and only the region can say which.

**12g, 1-2 Dec.** The 1 Dec sheet lists 16 of the round's rows; the three at court القاهرة
(الجزيرة × القطامية بترو سبورت، التنمية الشبابية بالتجمع × التنمية الشبابية بالجزيرة، القاهرة
× الغابة) are printed on the **2 Dec** sheet instead, at the same court and the same slots.
The feed has all of them on 1 Dec from the amended table, so nothing was added: this is a
one-day shift, not a missing fixture.

**One open question — 11 boys, Friday 20 Nov.** `2026-11-19_daily-d49cd81a.jpg` prints
٢٠٢٦/١١/٢٠ and carries ten rows of «براعم ١١ بنات مواليد ٢٠١٦» (row 8 printed «ملغى») and
five rows of «براعم ١١ بنين مواليد ٢٠١٦»:

| # | match | time | court |
|---|---|---|---|
| 11 | هليوبوليس الشروق × دجلة شيراتون | 13:00 | هليوبوليس الشروق ٢ |
| 12 | دجلة التجمع × زهور مدينة نصر | 14:00 | هليوبوليس الشروق ٢ |
| 13 | الشمس × بترو جيت ب | 13:00 | مونديال |
| 14 | الأهلى × دجلة المعادى | 14:00 | مونديال |
| 15 | بترو جيت أ × العبور | 15:00 | مونديال |

None of the five is in the feed's 11b, and 11b's own amended table has no Friday round at
all — its 42 fixtures are Thursdays only. Two of the five name «بترو جيت أ» and «بترو جيت ب»
where the league has one «بترو جيت». Either this is an extra 11b round that the amended
table never carried, or a different competition printed on the same letterhead. It was left
out rather than guessed; it needs the region's word, or a later sheet that lists the same
five again.

**Sunday 22 Nov — resolved.** `2026-11-21_daily-43733046.jpg` prints ٢٠٢٦/١١/٢٢ and the
zoomed المرحلة column reads three bands: «براعم ١٢ بنين مواليد ٢٠١٥» (rows 1-8),
«أشبال ١٣ بنين مواليد ٢٠١٣/٢٠١٤» (rows 9-16) and «بنات ١٣» (rows 17-19). The earlier read of
rows 9-16 as 12 girls was wrong; «الشرطة» is a 13 boys team, which is why nothing matched.

The three «بنات ١٣» rows are group 1's **round 3**:

| # | match | time | court |
|---|---|---|---|
| 17 | زهور مدينة نصر × هليوبوليس الشروق ب | 17:00 | مدينة نصر |
| 18 | السكة الحديد × دجلة المعادى أ | 18:30 | مدينة نصر |
| 19 | مدينة نصر × أكاديمية أتاك | 20:00 | مدينة نصر |

The 18 Nov page carries groups 2-8 only, so group 1's round 3 is not on it: it was played
on **Sunday 22 Nov**, not Wednesday 18 Nov. The feed keeps the booklet's 18 Nov. Another
one-day-plus shift, same class as the 12g 1-2 Dec case; recorded, not changed.

**Friday 4 Dec — held, not loaded.** `2026-12-03_daily-11aa1110.jpg` prints ٢٠٢٦/١٢/٠٤, bands
«أشبال ١٠ بنات مواليد ٢٠١٦/٢٠١٧» (10g, rows 1-8) and «براعم ١١ بنين مواليد ٢٠١٥/٢٠١٦» (11b,
rows 9-13). All 13 rows miss on that date. In the feed 10g plays Saturdays only and 11b
Thursdays only, so a Friday sheet for both stages is a day off both ladders. Three of the
pairs do exist on other dates (دجلة التجمع × دجلة شيراتون on 5 Dec، دجلة المعادى × زهور مدينة
نصر on 28 Nov، الطيران × هليوبوليس الشروق أ on 12 Dec), which reads as a shifted print rather
than new fixtures. Held with the 27 Nov rows. Full transcription kept in
`tools/sheets/daily/2026-12-04.json`.

**Tuesday 8 Dec — all 19 rows found.** `2026-12-07_daily-a1cfbd9e.jpg` prints ٢٠٢٦/١٢/٠٨,
band «أشبال ١٢ بنات مواليد ٢٠١٥». Every row matches an existing 12g fixture on 8 Dec. Six rows
differ on start time only (sheet first, feed second), feed keeps the booklet:
التنمية الشبابية بالتجمع × الغابة 17:00 / 18:00؛ دجلة التجمع × الصيد بالقطامية 18:30 / 19:30؛
العبور أ × التنمية الشبابية بالجزيرة 17:00 / 18:30؛ الأهلى × الشمس 18:30 / 17:00؛
السكة الحديد × هليوبوليس الشروق ب 17:00 / 18:30؛ المقاولون × جرين هيلز 18:30 / 17:00.
The time cells of rows 3, 4, 11 and 12 are printed on a yellow background on the sheet.

**Two more pages, and one stage the feed does not have.**

- 8 Nov (file 11-07): 13 boys all 9 rows found, same courts and slots. The eight 12 boys
  fixtures sit on **Friday 6 Nov** in the feed, the sheet prints Sunday 8 Nov.
- 15 Nov (file 11-14): 13 boys all 9 rows found. The eight 12 boys fixtures sit on
  **Friday 13 Nov** in the feed, the sheet prints Sunday 15 Nov.
- 19 Nov (file 11-18): 11 boys all 6 rows found. The twelve rows above them are **11 girls**
  (see below).
- 26 Nov (file 11-25): 11 boys all 6 rows found. The fourteen rows above them are 11 girls.

- 3 Dec (file 12-02): 11 boys all 6 rows found. The fourteen rows above them are 11 girls
  again, same band.

**11 girls settled: it is the 2016 girls, i.e. the 10 girls stage.** He answered «١١ بنات هي
هي ٢٠١٦ بنات». The sheets put 10 girls at «مواليد ٢٠١٦/٢٠١٧» and the 12 girls header at
«مواليد ٢٠١٥», so the 2016 cohort is `s-10g` (براعم ١٠ سنوات بنات) and no other stage claims
it. The data agrees: nine of the pairs printed in the 11 girls band already sit in `s-10g` on
other dates (e.g. دجلة شيراتون × القطامية بترو سبورت, 7 Nov), so it is the same competition,
not a new one.

Loaded with `tools/load_2016girls.py`: the 40 girls rows from the 19, 26 Nov and 3 Dec pages.
Thirty-one are new fixtures, added with the printed date, court and time as
`m-20261119-10g-gNN` and so on. The other nine already exist in `s-10g` on another date; the
feed keeps the booklet, so they were left alone. Seven clubs in those rows were not in the
10 girls roster and were added with their printed names: الشمس، الغابة، المعادى، ايرو سبورت،
بلاتينيوم، طيران التجمع، مصر للبترول. The stage is now 152 matches and 37 teams.

**11 girls is a competition the feed does not carry at all.** The band reads «براعم ١١ بنات
مواليد ٢٠١٦» on both the 19 and the 26 Nov pages, and none of those pairs exists in any of the
nine seasons in `data/league.json`. The nine seasons are 9 boys and girls, 10 boys and girls,
11 boys, 12 boys and girls, 13 boys and girls. So the app is missing an entire stage; I have
not created it from daily pages alone, because that would be a season built from fragments
rather than from its own fixture table. It needs the 11 girls table.

**12 boys run on Fridays.** Three Sunday pages (8, 15 Nov and 6 Dec) print the same 12 boys
rounds the feed carries on the Friday two days earlier. The feed keeps the booklet, as agreed.

**Friday 20 Nov — held, not loaded.** `2026-11-19_daily-d49cd81a.jpg` prints ٢٠٢٦/١١/٢٠ and
carries 9 girls (rows 1-2), 10 girls (rows 3-10) and the five 11 boys rows already listed
above (rows 11-15). None of the fifteen is in the feed on 20 Nov: 10 girls play Saturdays and
11 boys Thursdays, so this is the same Friday-sheet pattern as 27 Nov and 4 Dec. Held.

One row on that page is a new state: row 8, دجلة المعادى × جرين هيلز, is printed **«ملغى»**
with «لا الغي» in the court column, i.e. the match was called off. That is not «مؤجل» and the
app has no cancelled state yet.

**Saturday 21 Nov — all 20 rows found.** `2026-11-20_daily-49823c8d.jpg` prints ٢٠٢٦/١١/٢١:
10 boys rows 1-5 and 10 girls rows 6-20, every row on that date with the same court and slot.
The sheet numbers the second band ٣-١٧ instead of ٦-٢٠, which is a printing slip on the page.

**Saturday 5 Dec — all 20 rows found.** `2026-12-04_daily-833ddb58.jpg` prints ٢٠٢٦/١٢/٠٥:
10 boys rows 1-5 and 10 girls rows 6-20, every row on that date with the same court and slot.

**Saturday 28 Nov — 20 of 24 rows found.** `2026-11-27_daily-09a70843.jpg` prints ٢٠٢٦/١١/٢٨.
The band column at full resolution shows four bands, not three: 9 girls (rows 1-2), 9 boys
(rows 3-4), 10 boys (rows 5-9) and 10 girls (rows 10-24).

- 10 boys rows 5-9: all five found on 28 Nov, same court and slot.
- 10 girls rows 10-24: all fifteen found on 28 Nov. Three differ on start time, feed keeps the
  booklet: المقاولون × الطيران 17:30 / 17:00، النصر × السكة الحديد 19:00 / 18:30،
  القاهرة × هليوبوليس 20:30 / 20:00 (all at القاهرة).
- 9 girls and 9 boys rows 1-4: the feed carries the same four fixtures on **Friday 27 Nov** at
  13:00 and 14:00, the sheet prints Saturday 28 Nov at 15:00 and 16:00. Feed keeps the booklet.

**Sunday 6 Dec — 21 of 29 rows found.** `2026-12-05_daily-ba77b697.jpg` prints ٢٠٢٦/١٢/٠٦.
Three bands: 12 boys (rows 1-8), «بنات ١٣» (rows 9-20, groups 5-8) and 13 boys (rows 21-29,
prelim groups 1-4). My first read had the last two bands the wrong way round; the pair search
against the feed put them right.

- 13g groups 5-8: all 12 rows found, 6 Dec.
- 13b prelim groups 1-4: all 9 rows found, 6 Dec.
- 12 boys: the feed carries the same eight fixtures on **Friday 4 Dec**, the sheet prints
  Sunday 6 Dec. Feed keeps the booklet. Three further differences on that round: the sheet
  has المقاولون × مصر للبترول at زهور مدينة نصر (feed: أهلى م نصر٢) and الأهلى × دجلة شيراتون
  at 18:30 زهور مدينة نصر (feed: 19:30 أهلى م نصر٢), and it prints زهور مدينة نصر × الشمس
  where the feed has الشمس × زهور مدينة نصر (home and away swapped).

**Tuesday 24 Nov — all 18 rows found.** `2026-11-23_daily-29c4a0fd.jpg` prints ٢٠٢٦/١١/٢٤,
band «أشبال ١٢ بنات مواليد ٢٠١٥». Every one of the 18 rows matches an existing 12g fixture on
24 Nov. Four rows disagree with the feed on time or court; the feed keeps the booklet and the
differences are recorded here:

| match | sheet | feed |
|---|---|---|
| المقاولون × دي سبورتس | 18:00 هليوبوليس الشروق ٢ | 18:30 هليوبوليس الشروق ٢ |
| هليوبوليس الشروق أ × الشمس | 19:30 هليوبوليس الشروق ٢ | 20:00 هليوبوليس الشروق ٢ |
| الأهلى × العبور أ | 18:00 هليوبوليس الشروق ١ | 20:00 أهلى م نصر |
| القاهرة × التنمية الشبابية بالجزيرة | 17:00 الطيران | 17:00 أهلى م نصر |
| هليوبوليدو × الصيد بالقطامية | 18:30 الطيران | 18:30 أهلى م نصر |
| الطيران × المعادى | 20:00 الطيران | 17:00 هليوبوليس الشروق ٢ |

**Sunday 29 Nov — loaded (9 fixtures).** `2026-11-28_daily-0abe4449.jpg` prints ٢٠٢٦/١١/٢٩,
bands «براعم ١٢ بنين مواليد ٢٠١٥» (rows 1-8, out of scope) and «براعم ١٢ بنات مواليد ٢٠١٥»
(rows 9-19). The 12g part carries nine matches in four printed groups, and **none of the nine
pairs exists anywhere in the 12g table**, so they are real gaps rather than reschedules:
added as `m-20261129-12g-01..09` with that date, court and time (loader
`tools/load_12g_1129.py`). Group الأولى: الأهلى × هليوبوليدو 18:00 هليوبوليس، هليوبوليس ×
الشرطة 19:30 هليوبوليس. الثانية: العبور أ × الطيران 18:00 دجلة المعادى، دجلة المعادى × زهور
مدينة نصر 19:30 دجلة المعادى. الثالثة: زهور التجمع × بترو جيت 18:00 مصر للبترول، مصر
للبترول × دجلة شيراتون 19:30 مصر للبترول. الرابعة: العبور ب × الصيد بالقطامية 17:00
المقاولون، دجلة التجمع × الشمس 18:30 المقاولون، المقاولون × التنمية الشبابية بالتجمع 20:00
المقاولون. The sheet prints no round number, so these sit outside the eight numbered 12g
rounds; standings will show them as an extra round.

**Friday 27 Nov — held, not loaded.** `2026-11-26_daily-b1147c71.jpg` prints ٢٠٢٦/١١/٢٧ and
carries ten rows on a day none of these stages has a round on:

| # | stage | match | time | court |
|---|---|---|---|---|
| 1 | 13g | الصيد بالقطامية × بلاتينيوم | 18:00 | الصيد بالقطامية |
| 2 | 12g | دجلة المعادى × هليوبوليس الشروق ب | 13:00 | دجلة اللوتس |
| 3 | 12g | دجلة شيراتون × زهور مدينة نصر | 14:00 | دجلة اللوتس |
| 4 | 12g | دجلة اللوتس × الطيران | 15:00 | دجلة اللوتس |
| 5 | 12g | الأهلى × هليوبوليس الشروق أ | 13:00 | الشمس ١ |
| 6 | 12g | دجلة التجمع × هليوبوليدو | 14:00 | الشمس ١ |
| 7 | 12g | الشمس × جرين هيلز | 15:00 | الشمس ١ |
| 8 | 11b | هليوبوليس الشروق × زهور مدينة نصر | 13:00 | الشمس ٢ |
| 9 | 11b | دجلة شيراتون × بترو جيت أ | 14:00 | الشمس ٢ |
| 10 | 11b | الشمس × الأهلى | 15:00 | الشمس ٢ |

None of the ten is in the feed on 27 Nov. Four of the 12g pairs (rows 2, 3, 6, 7) do not
appear anywhere in the 12g table, so this is either a make-up day for postponed rounds or a
ninth 12g round the amended table never carried. Held with the 20 Nov rows until the user
says what these Friday sheets are.

Pages not read yet: 11-23, 11-26, 11-27, 11-28, 12-03, 12-04, 12-05, 12-07 (filenames;
printed dates to be taken from each banner).

## Postponed matches («مؤجل»)

The daily sheets print «مؤجل» instead of a kick-off time and court for six matches. He asked
for those to carry their own «مؤجل» state in the app while keeping the date and the general
«النتيجة لم تحدد بعد» wording for anything without a result:

| match | stage | date | court (from the booklet) |
|---|---|---|---|
| القاهرة × الأهلى | 12g | 10 Nov | الجزيرة |
| الصيد بالقطامية × التنمية الشبابية بالجزيرة | 12g | 10 Nov | الجزيرة |
| الجزيرة × الجيش | 12g | 10 Nov | الجزيرة |
| العبور × دجلة شيراتون | 10b | 7 Nov | هليوبوليس الشروق |
| هليوبوليس الشروق × دجلة التجمع | 10b | 7 Nov | هليوبوليس الشروق |
| دي سبورتس × سيتى كلوب العبور | 10g | 7 Nov | م ش التجمع |

They now carry `status: "postponed"` in the feed (`tools/set_postponed.py`). The sheet prints
no new date for any of them, so their dates and courts stay as the tables have them.


## Cancelled matches («ملغى»)

One row is printed cancelled rather than postponed: دجلة المعادى × جرين هيلز, 20 Nov, with
«لا الغي» in the court column and no kick-off time. It now carries `status: "cancelled"`
(`tools/set_cancelled.py`), shows a red «ملغى» chip beside «النتيجة لم تحدد بعد», and prints
only its date, because the sheet prints no time and no court for it.

## Tally

All 30 daily pages are transcribed into `tools/sheets/daily/` and checked against the feed with
`tools/check_daily.py`. None missing.

What the pages show overall: the sheets confirm the loaded tables match by match for every
stage the feed carries, apart from the date shifts and kick-off differences recorded above.
The Friday pages are held, and the one structural gap is 11 girls, which has no season in the
feed at all.

## Results re-match (9 Dec, after the tables were completed)

The Facebook sweep's 49 result rows were matched again against the full feed
(`tools/rematch_results.py` for staged rows, `tools/rematch_unclear.py` for rows with no stage
in the post). One new result attached: 9 girls, 4 Dec, الأهلى 3-0 هليوبوليدو (`m9g-29`). The
13 girls 2-1 (الغابة أ × المقاولون أ) was already in.

Why the rest still do not attach, row by row class:

- 32 rows are وادي دجلة النخيل, out by the user's decision.
- 8 posts name no stage and the two teams do not identify one (فراشات نادي القاهرة × صيد
  القطامية، بتروجيت (ب) × دجلة التجمع، فراشات نادي القاهرة × هليوبوليس، حدائق الأهرام ×
  القاهرة، أكاديمية United Volleyball School × هليوليدو، صيد أكتوبر × القاهرة، مصر للبترول
  (تحت ١٢ سنة) × المقاولون، مدينة نصر × القاهرة).
- 3 name no club at all.
- 2 have no score posted (دجلة اللوتس × النصر، 9 girls 4 Dec; زهور التجمع × هليوبوليس الشروق،
  12 boys 7 Dec).
- 2 name a club that is not in that stage: نادي بتروسبورت (nearest in 13 girls is القطامية بترو
  سبورت أ) and التجمع الأول (not in 12 girls at all).
- 2 were already in the app.

The app now carries two real results: `m9g-29` and `m13g-p101`.

## Second results sweep (9 Dec, 82 new rows)

The wider sweep of the same pages returned 82 more rows. 22 of them are inside the nine
competitions and all 22 attached to a fixture (`tools/load_more_results.py`, `--write`); the
other 60 are outside the nine stages (بطولة الجمهورية، منطقة الجيزة، الإسكندرية، الممتاز،
كأس الأردن) and were left out.

Two rows needed care and were loaded as the post lists them:
- 10 girls, 5 Dec, زهور التجمع 3-0 التنمية الشبابية بالتجمع — the post prints the score in the
  other team order (٠/٣); the winner follows the post's own team order.
- 10 boys, 28 Nov, دجلة التجمع 0-3 الأهلى — same pattern.

One row carries a dispute: 10 girls, 5 Dec, الأهلى 3-0 العبور — a comment on the post says 2-1.
The post itself says 3-0, and that is what is loaded.

The one 13 girls row that had four candidate fixtures on 9 Dec was resolved to هليوبوليس ب ×
طيران التجمع at ملعب الغابة, which is the pair and the court the post names.

Feed after: 739 matches, 24 played, 6 postponed, 1 cancelled. نصر × دجلة اللوتس (9 girls,
4 Dec) stays as it was: the table shows it played with no sets and the post has no score.

## Wadi Degla El-Nakhil (9 Dec, user's call)

The user confirmed that «وادي دجلة النخيل» is the same club as «وادي دجلة التجمع», so the 31
El-Nakhil rows in the first sweep are league results after all. `tools/load_nakhil_results.py`
reads the club as دجلة التجمع in the stage its label names (٢٠١٦ بنات = 10 girls, ٢٠١٥ = 12,
٢٠١٧ = 10, ٢٠١٨ = 9) and matches it against that club's own fixtures only: each stage gives the
club one match per round, so the round date picks the fixture and the printed opponent has to
agree with it.

- 25 of the 31 are inside the nine stages; 23 attached. The 6 left out are 15 and 17 year old
  sides, which are بطولة الجمهورية, not region league.
- 2 rows have no fixture: 12 Nov against نادي القاهرة (10 girls group does not pair them) and
  15 Nov against نادي المعادي (no such team in 12 boys).
- The club posts a result a day or two after the printed round date, up to three days once
  (12 boys, 23 Nov post for the 20 Nov round). The fixture is fixed by the club's single match
  in that round, not by the post's timestamp.
- 18 Nov, 13 girls: the post says «بتروسبورت» and the table prints القطامية بترو سبورت أ, the
  only Petro Sport side this club meets in the stage.
