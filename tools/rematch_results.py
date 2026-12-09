# -*- coding: utf-8 -*-
"""إعادة مطابقة صفوف النتايج (٤٩ صف) على الفيد الكامل بعد ما اتكمّلت الجداول.

قواعد المطابقة:
  • المرحلة بتتحدد من عمود app_competition، ولو فاضي بتتقرا من نص اسم الفريق
    نفسه (مثال «مصر للبترول (تحت ١٢ سنة)») — مش تخمين.
  • المباراة لازم تكون وحيدة في المرحلة بنفس الفريقين (تشابه عالي)؛ لو فيه أكتر
    من واحدة، بنرجّح اللي بنفس التاريخ، ولو لسه فيه أكتر من واحدة بنسيبها.
  • صفوف وادي دجلة النخيل بره الحساب بقرار المستخدم، والصفوف اللي فيها نادي
    «غير مذكور» كمان.
  • مش بنخترع تاريخ ولا فريق.
"""
import csv, difflib, json, re, sys, unicodedata

CSV = '/downloads/cairo-volleyball-results-nov-dec-2026-0efafb92.csv'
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
    attached, out, skip = [], [], []

    for r in rows:
        comp = (r['app_competition'] or '').strip()
        a, b = (r['team_a'] or '').strip(), (r['team_b'] or '').strip()
        date = (r['date'] or '').strip()
        if 'النخيل' in a or 'وادي دجلة ١' in a:
            skip.append((r, 'وادي دجلة النخيل — بره جدول المنطقة بقرار المستخدم'))
            continue
        if 'غير مذكور' in a or 'غير مذكور' in b:
            skip.append((r, 'نادي «غير مذكور» في البوست'))
            continue
        label = comp if comp not in ('—', '-', '') else (a + ' ' + b)
        ag = age_gender(label)
        sid = season_of.get(ag)
        if not sid:
            skip.append((r, 'المرحلة مش واضحة من البوست (%s)' % label[:30]))
            continue
        tour = [t for t in feed['tournaments'] if t['seasonId'] == sid][0]
        roster = [team[i] for i in tour['teamIds']]
        weak = []
        for name in (a, b):
            best_name = max(roster, key=lambda n: sim(name, n))
            if sim(name, best_name) < 0.72:
                weak.append('%s (أقرب اسم في المرحلة: %s)' % (name, best_name))
        if weak:
            out.append((r, 'نادي مش في المرحلة — ' + '، '.join(weak), sid))
            continue
        cands = []
        for m in feed['matches']:
            if m['seasonId'] != sid:
                continue
            h, w = team[m['home']], team[m['away']]
            direct = (sim(a, h) + sim(b, w)) / 2
            cross = (sim(a, w) + sim(b, h)) / 2
            best = max(direct, cross)
            if best >= 0.62 and min(sim(a, h), sim(b, w)) >= 0.5 or \
               cross >= 0.62 and min(sim(a, w), sim(b, h)) >= 0.5:
                cands.append((best, m, direct >= cross))
        cands.sort(key=lambda x: -x[0])
        same = [c for c in cands if c[1]['date'][:10] == date]
        if len(same) == 1:
            chosen, note = same[0], ''
        elif len(cands) == 1:
            chosen, note = cands[0], 'تاريخ البوست %s، الفيد %s' % (date, cands[0][1]['date'][:10])
        else:
            if not cands:
                why = 'مفيش مباراة بالفريقين في المرحلة'
            else:
                why = 'أكتر من مباراة محتملة (%d)' % len(cands)
            out.append((r, why, sid))
            continue
        sc = re.match(r'^\s*(\d+)\s*-\s*(\d+)\s*$', (r['score_sets'] or '').strip())
        if not sc:
            out.append((r, 'النتيجة مش مكتوبة في البوست', sid))
            continue
        sa, sb = int(sc.group(1)), int(sc.group(2))
        hs, as_ = (sa, sb) if chosen[2] else (sb, sa)
        m = chosen[1]
        if m['status'] == 'played':
            out.append((r, 'النتيجة موجودة في التطبيق بالفعل', sid))
            continue
        attached.append((r, m, hs, as_, note, round(chosen[0], 2)))
        if write:
            m['status'] = 'played'
            m['homeScore'] = hs
            m['awayScore'] = as_
            m['sets'] = []

    print('=== اتلزقت: %d' % len(attached))
    for r, m, hs, as_, note, sc in attached:
        print('  %-11s %-22s %s %d-%d %s  تشابه %.2f  %s'
              % (r['date'], m['id'], team[m['home']], hs, as_, team[m['away']], sc, note))
    print('\n=== ما اتلزقتش: %d' % len(out))
    for r, why, sid in out:
        print('  %-11s %-22s | %s %s %s | %s' % (r['date'], sid, r['team_a'][:26],
                                                 r['score_sets'], r['team_b'][:26], why))
    print('\n=== مستثناة: %d' % len(skip))
    for r, why in skip:
        print('  %-11s %-34s | %s' % (r['date'], r['team_a'][:34], why))
    if write:
        for path in (FEED, ASSET):
            json.dump(feed, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
            open(path, 'a', encoding='utf-8').write('\n')
        print('\nwritten')


main()
