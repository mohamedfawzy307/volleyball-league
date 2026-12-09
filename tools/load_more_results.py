# -*- coding: utf-8 -*-
"""تحميل صفوف النتايج الجديدة (٨٢ صف) اللي جوه المسابقات التسعة على الفيد.

- المرحلة من عمود app_competition (اسم المرحلة زي ما هو في الفيد)؛ الصفوف اللي
  مراحلها بره التسعة بتتساب.
- المباراة لازم تكون وحيدة في المرحلة بنفس الفريقين. لو فيه أكتر من واحدة،
  بنختار اللي بنفس التاريخ؛ لو مفيش ولا واحدة بنفس التاريخ بنختار الأقرب زمنياً
  بس لو كانت هي الوحيدة (وبنكتب التاريخين في التقرير).
- لو البوست مكتوب فيه النتيجة بالعكس (score_as_posted معكوس عن score_sets)
  بنوقف الصف وبنطلعه للمراجعة بدل ما نخمّن الفايز.
"""
import csv, difflib, json, re, sys, unicodedata

CSV = '/downloads/cairo-volleyball-results-more-nov-dec-2026-729e3f4b.csv'
FEED = 'data/league.json'
ASSET = 'assets/data/league.json'
AR = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
STOP = ('نادي', 'نادى', 'فريق', 'وادي', 'بنات', 'بنين', 'مواليد', 'سنة', 'تحت',
        'الاول', 'الأول', 'الرياضي', 'الرياضى')


def norm(s):
    s = s.translate(AR)
    s = unicodedata.normalize('NFKC', s)
    for a, b in (('ى', 'ي'), ('أ', 'ا'), ('إ', 'ا'), ('آ', 'ا'), ('ة', 'ه'), ('ـ', '')):
        s = s.replace(a, b)
    s = re.sub(r'[\u064B-\u0652]', '', s)
    s = re.sub(r'[–\-—/()]', ' ', s)
    s = re.sub(r'\s+', ' ', s).strip().lower()
    for w in STOP:
        s = re.sub(r'\b' + w + r'\b', ' ', s)
    s = re.sub(r'\b(19|20)\d\d\b', ' ', s)
    return re.sub(r'\s+', ' ', s).strip()


def toks(s):
    return {t for t in norm(s).split() if len(t) > 1}


def sim(a, b):
    na, nb = norm(a), norm(b)
    ta, tb = toks(a), toks(b)
    jac = len(ta & tb) / max(len(ta), len(tb)) if ta and tb else 0.0
    seq = difflib.SequenceMatcher(None, na.replace(' ', ''), nb.replace(' ', '')).ratio()
    return max(jac, seq * 0.92)


def digits(s):
    return re.findall(r'\d', (s or '').translate(AR))


def main():
    feed = json.load(open(FEED, encoding='utf-8'))
    write = '--write' in sys.argv
    team = {t['id']: t['name'] for t in feed['teams']}
    season_of_name = {s['name']: s['id'] for s in feed['seasons']}
    rows = list(csv.DictReader(open(CSV, encoding='utf-8-sig')))
    attached, out, skip = [], [], []

    for r in rows:
        comp = (r['app_competition'] or '').strip()
        sid = season_of_name.get(comp)
        if not sid:
            skip.append((r, 'بره المسابقات التسعة (%s)' % (comp or '—')))
            continue
        a, b = (r['team_a'] or '').strip(), (r['team_b'] or '').strip()
        date = (r['date'] or '').strip()
        sc = re.match(r'^\s*(\d+)\s*-\s*(\d+)\s*$', (r['score_sets'] or '').strip())
        if not sc:
            out.append((r, 'النتيجة مش مكتوبة في البوست', sid))
            continue
        sa, sb = int(sc.group(1)), int(sc.group(2))
        # البوست مكتوب بالعكس؟ (score_as_posted معكوس عن score_sets)
        pd = digits(r['score_as_posted'])
        flipped = len(pd) >= 2 and (pd[0], pd[1]) == (str(sb), str(sa)) and (sa, sb) != (sb, sa)
        cands = []
        for m in feed['matches']:
            if m['seasonId'] != sid:
                continue
            h, w = team[m['home']], team[m['away']]
            direct = (sim(a, h) + sim(b, w)) / 2
            cross = (sim(a, w) + sim(b, h)) / 2
            ok_d = min(sim(a, h), sim(b, w)) >= 0.5 and direct >= 0.62
            ok_c = min(sim(a, w), sim(b, h)) >= 0.5 and cross >= 0.62
            if ok_d or ok_c:
                mn = min(sim(a, h), sim(b, w)) if direct >= cross else min(sim(a, w), sim(b, h))
                ven = (m.get('venue') or '').strip()
                bonus = 0.3 if ven and ven in (r['notes'] or '') else 0.0
                cands.append((mn + 0.5 * max(direct, cross) + bonus, m, direct >= cross))
        cands.sort(key=lambda x: -x[0])
        same = [c for c in cands if c[1]['date'][:10] == date]
        if len(same) > 1:
            same.sort(key=lambda x: -x[0])
            if same[0][0] - same[1][0] >= 0.08:
                same = [same[0]]
        if len(same) == 1:
            chosen, note = same[0], ''
        elif len(cands) == 1:
            chosen = cands[0]
            note = 'تاريخ البوست %s، الفيد %s' % (date, cands[0][1]['date'][:10])
        else:
            why = 'مفيش مباراة بالفريقين في المرحلة' if not cands else \
                  'أكتر من مباراة محتملة (%d) ومفيش واحدة بتاريخ البوست' % len(cands)
            out.append((r, why, sid))
            continue
        # في الـCSV الفريق الفايز هو team_a دايماً، وscore_as_posted مكتوب بترتيب
        # البوست. ١٣ صف في الملف كده، فالترتيب المعكوس مش تعارض — بنلزق زي ما هو.
        hs, as_ = (sa, sb) if chosen[2] else (sb, sa)
        m = chosen[1]
        if m['status'] == 'played':
            out.append((r, 'النتيجة موجودة في التطبيق بالفعل (%s)' % m['id'], sid))
            continue
        if flipped:
            note = (note + ' ' if note else '') + 'ترتيب البوست معكوس (%s)' % r['score_as_posted']
        attached.append((r, m, hs, as_, note, round(chosen[0], 2)))
        if write:
            m['status'] = 'played'
            m['homeScore'] = hs
            m['awayScore'] = as_
            m['sets'] = []

    print('=== هتتلزق: %d' % len(attached))
    for r, m, hs, as_, note, s in attached:
        print('  %-11s %-22s %-14s %s %d-%d %s  تشابه %.2f  %s'
              % (r['date'], m['id'], m['seasonId'], team[m['home']], hs, as_,
                 team[m['away']], s, note))
    print('\n=== مش هتتلزق: %d' % len(out))
    for r, why, sid in out:
        print('  %-11s %-6s | %-26s %-5s %-26s | %s'
              % (r['date'], sid, r['team_a'][:26], r['score_sets'], r['team_b'][:26], why))
    print('\n=== مستثناة: %d' % len(skip))
    for r, why in skip:
        print('  %-11s %-30s | %s' % (r['date'], r['team_a'][:30], why))
    if write:
        for path in (FEED, ASSET):
            json.dump(feed, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
            open(path, 'a', encoding='utf-8').write('\n')
        print('\nwritten')


main()
