# -*- coding: utf-8 -*-
"""يلزّق نتايج البوستات على المباريات اللي في الـfeed — بشروط صارمة.

بيتجاهل:
  • صفوف وادي دجلة النخيل (قرار المستخدم: بره جدول المنطقة).
  • أي صف فيه «اسم النادي غير مذكور» أو «غير مذكور».
وبيلزّق بس لما يكون فيه مرشّح واحد بس بنفس التاريخ والفريقين، والنتيجة مكتوبة.
مش بيخمّن تاريخ ولا فريق.
"""
import csv
import json
import re
import sys
import unicodedata

CSV = '/downloads/cairo-volleyball-results-nov-dec-2026-0efafb92.csv'
FEED = 'data/league.json'
ASSET = 'assets/data/league.json'
AR = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')


def norm(s):
    s = s.translate(AR)
    s = unicodedata.normalize('NFKC', s)
    for a, b in (('ى', 'ي'), ('أ', 'ا'), ('إ', 'ا'), ('آ', 'ا'), ('ة', 'ه'), ('ـ', '')):
        s = s.replace(a, b)
    s = re.sub(r'[\u064B-\u0652]', '', s)
    s = re.sub(r'[–\-—/()]', ' ', s)
    s = re.sub(r'\s+', ' ', s).strip().lower()
    for w in ('نادي', 'فريق', 'وادي', 'بنات', 'بنين', 'مواليد', 'سنة', 'تحت'):
        s = re.sub(r'\b' + w + r'\b', ' ', s)
    s = re.sub(r'\b(19|20)\d\d\b', ' ', s)
    return re.sub(r'\s+', ' ', s).strip()


def toks(s):
    return {t for t in norm(s).split() if len(t) > 1}


def sim(a, b):
    ta, tb = toks(a), toks(b)
    if not ta or not tb:
        return 0.0
    return len(ta & tb) / max(len(ta), len(tb))


def age_gender(label):
    t = label.translate(AR)
    g = 'f' if 'بنات' in t else ('m' if 'بنين' in t else '?')
    m = re.search(r'(\d+)', t)
    return (int(m.group(1)) if m else None, g)


def main():
    feed = json.load(open(FEED, encoding='utf-8'))
    write = '--write' in sys.argv
    team = {t['id']: t['name'] for t in feed['teams']}
    season_of = {age_gender(s['name']): s['id'] for s in feed['seasons']}
    rows = list(csv.DictReader(open(CSV, encoding='utf-8-sig')))

    attached, out, skipped = [], [], []
    for r in rows:
        comp = r['app_competition'].strip()
        a, b = r['team_a'].strip(), r['team_b'].strip()
        if comp in ('—', '-', '') or not comp:
            skipped.append((r, 'المرحلة مش محددة'))
            continue
        if 'النخيل' in a or 'وادي دجلة ١' in a:
            skipped.append((r, 'صف وادي دجلة النخيل — بره جدول المنطقة'))
            continue
        if 'غير مذكور' in a or 'غير مذكور' in b:
            skipped.append((r, 'اسم النادي مش مذكور'))
            continue
        sid = season_of.get(age_gender(comp))
        if not sid:
            skipped.append((r, 'المرحلة مش في الـfeed'))
            continue
        d = r['date'].strip()
        cands = []
        for m in feed['matches']:
            if m['seasonId'] != sid or m['date'][:10] != d:
                continue
            h, w = team[m['home']], team[m['away']]
            direct = (sim(a, h) + sim(b, w)) / 2
            cross = (sim(a, w) + sim(b, h)) / 2
            best = max(direct, cross)
            if best >= 0.6:
                cands.append((round(best, 2), direct >= cross, m, h, w))
        cands.sort(key=lambda x: -x[0])
        if len(cands) != 1:
            why = ('مفيش مباراة بالفريقين على التاريخ ده' if not cands
                   else 'أكتر من مباراة محتملة (%d)' % len(cands))
            out.append((r, why, [c[2]['id'] for c in cands]))
            continue
        score, same_order, m, h, w = cands[0]
        sets = re.match(r'^\s*(\d+)\s*-\s*(\d+)\s*$', r['score_sets'].strip())
        if not sets:
            out.append((r, 'النتيجة مش مكتوبة', [m['id']]))
            continue
        sa, sb = int(sets.group(1)), int(sets.group(2))
        hs, as_ = (sa, sb) if same_order else (sb, sa)
        attached.append((r, m, h, w, hs, as_, score))
        if write:
            m['status'] = 'played'
            m['homeScore'] = hs
            m['awayScore'] = as_

    for r, m, h, w, hs, as_, sc in attached:
        print('ATTACH %-28s %s | %s %d-%d %s | تشابه %s'
              % (r['date'], m['id'], h, hs, as_, w, sc))
    print('\n--- اتلزقت: %d' % len(attached))
    for r, why, ids in out:
        print('OUT %-11s %-14s | %s %s %s | %s %s'
              % (r['date'], r['app_competition'], r['team_a'], r['score_sets'],
                 r['team_b'], why, ids))
    print('\n--- بره اللعب: %d صف' % len(skipped))
    for r, why in skipped:
        print('SKIP %-11s %s — %s' % (r['date'], r['team_a'][:40], why))

    if write:
        for path in (FEED, ASSET):
            json.dump(feed, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
            open(path, 'a', encoding='utf-8').write('\n')
        print('written')


main()
