# -*- coding: utf-8 -*-
"""تحميل نتايج وادي دجلة النخيل بعد ما المستخدم أكّد إنه نفس «وادي دجلة التجمع».

- «وادي دجلة النخيل – <فئة>» = «دجلة التجمع» في مرحلته.
- المرحلة من app_competition، ولو فاضية من فئة النادي: ٢٠١٨ = ٩، ٢٠١٧ = ١٠،
  ٢٠١٦ بنات = ١٠ و٢٠١٦ بنين = ١١، ٢٠١٥ = ١٢. فئات ١٥ و١٧ بره المسابقات التسعة.
- المطابقة على مباريات «دجلة التجمع» في المرحلة بس: المرحلة فيها مباراة واحدة
  له في كل دور، فالتاريخ هو اللي بيحدد المباراة، واسم الخصم لازم يطابقه.
- مفيش تخمين: لو الخصم مش في المرحلة أو مفيش مباراة قريبة، الصف بيتساب.
"""
import csv, difflib, json, re, sys, unicodedata
from datetime import date as D

CSV = '/downloads/cairo-volleyball-results-nov-dec-2026-0efafb92.csv'
FEED = 'data/league.json'
ASSET = 'assets/data/league.json'
AR = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')
STOP = ('نادي', 'نادى', 'فريق', 'وادي', 'بنات', 'بنين', 'مواليد', 'سنة', 'تحت',
        'الاول', 'الأول', 'الرياضي', 'الرياضى')
CLUB = 'دجلة التجمع'


def norm(s):
    s = (s or '').translate(AR)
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


def cohort(label):
    """(سنّة, نوع) من ليبل زي «١٠ سنوات بنات» أو «٢٠١٦بنات»."""
    t = (label or '').translate(AR)
    g = 'f' if 'بنات' in t else ('m' if 'بنين' in t else '?')
    y = re.search(r'20\d\d', t)
    if y:
        year = int(y.group(0))
        n = {2018: 9, 2017: 10, 2016: (10 if g == 'f' else 11),
             2015: 12, 2014: 13, 2013: 13}.get(year)
        return (n, g)
    m = re.search(r'(\d{1,2})', t)
    return (int(m.group(1)) if m else None, g)


def stage_id(label, feed):
    for s in feed['seasons']:
        if s['name'].strip() == (label or '').strip():
            return s['id']
    n, g = cohort(label)
    if not n or n in (15, 16, 17):
        return None
    for s in feed['seasons']:
        if cohort(s['name']) == (n, g):
            return s['id']
    return None


def main():
    feed = json.load(open(FEED, encoding='utf-8'))
    write = '--write' in sys.argv
    team = {t['id']: t['name'] for t in feed['teams']}
    rows = list(csv.DictReader(open(CSV, encoding='utf-8-sig')))
    attached, out, skip = [], [], []

    for r in rows:
        a, b = (r['team_a'] or '').strip(), (r['team_b'] or '').strip()
        if 'النخيل' not in a and 'النخيل' not in b:
            continue
        label = (r['app_competition'] or '').strip()
        sid = stage_id(label if label not in ('—', '-', '') else a.split('–')[-1], feed)
        if not sid:
            skip.append((r, 'بره المسابقات التسعة (%s)' % (label or a)))
            continue
        if 'النخيل' in a:
            a, opp = CLUB, b
        else:
            b, opp = CLUB, a
        date = (r['date'] or '').strip()
        sc = re.match(r'^\s*(\d+)\s*-\s*(\d+)\s*$', (r['score_sets'] or '').strip())
        if not sc:
            out.append((r, 'النتيجة مش مكتوبة في البوست', sid))
            continue
        sa, sb = int(sc.group(1)), int(sc.group(2))
        # مباريات دجلة التجمع في المرحلة
        mine = [m for m in feed['matches'] if m['seasonId'] == sid and
                CLUB in (team[m['home']], team[m['away']])]
        cands = []
        for m in mine:
            home_is_club = team[m['home']] == CLUB
            other = team[m['away']] if home_is_club else team[m['home']]
            s = sim(opp, other)
            ven = (m.get('venue') or '').strip()
            bonus = 0.05 if ven and ven in (r['notes'] or '') else 0.0
            cands.append((s + bonus, m, home_is_club, other))
        exact = [c for c in cands if c[1]['date'][:10] == date]
        chosen, note = None, ''
        if exact:
            chosen = exact[0]
            if chosen[0] < 0.55:
                out.append((r, 'مباراة اليوم ده لسه خصمها مش مطابق (%s) — مش هخمّن'
                            % chosen[3], sid))
                continue
        else:
            near = sorted(cands, key=lambda c: (c[0] < 0.72,
                                                abs((D.fromisoformat(c[1]['date'][:10]) -
                                                     D.fromisoformat(date)).days)))
            strong = [c for c in cands if c[0] >= 0.72]
            if len(strong) == 1:
                chosen = strong[0]
            elif len(strong) > 1:
                strong.sort(key=lambda c: abs((D.fromisoformat(c[1]['date'][:10]) -
                                               D.fromisoformat(date)).days))
                d0 = abs((D.fromisoformat(strong[0][1]['date'][:10]) - D.fromisoformat(date)).days)
                d1 = abs((D.fromisoformat(strong[1][1]['date'][:10]) - D.fromisoformat(date)).days)
                if d0 <= 4 and d1 - d0 >= 5:
                    chosen = strong[0]
                else:
                    out.append((r, 'أكتر من مباراة محتملة بنفس الخصم (%d) ومش قادر أحدد'
                                % len(strong), sid))
                    continue
            else:
                why = 'مفيش مباراة للفريقين في المرحلة'
                if mine:
                    best = min(mine, key=lambda m: abs(
                        (D.fromisoformat(m['date'][:10]) - D.fromisoformat(date)).days))
                    other = team[best['away']] if team[best['home']] == CLUB else team[best['home']]
                    why += ' — أقرب مباراة %s مع %s' % (best['date'][:10], other)
                out.append((r, why, sid))
                continue
            chosen = chosen
            note = 'تاريخ البوست %s، الفيد %s' % (date, chosen[1]['date'][:10])
        m = chosen[1]
        if m['status'] == 'played':
            out.append((r, 'النتيجة موجودة بالفعل (%s)' % m['id'], sid))
            continue
        hs, as_ = (sa, sb) if chosen[2] else (sb, sa)
        attached.append((r, m, hs, as_, note, round(chosen[0], 2), chosen[3]))
        if write:
            m['status'] = 'played'
            m['homeScore'] = hs
            m['awayScore'] = as_
            m['sets'] = []

    print('=== هتتلزق: %d' % len(attached))
    for r, m, hs, as_, note, s, other in attached:
        print('  %-11s %-6s %-24s %-12s %d-%d %-20s خصم الفيد: %-18s %.2f %s'
              % (r['date'], m['seasonId'], m['id'], team[m['home']], hs, as_,
                 team[m['away']], other, s, note))
    print('\n=== مش هتتلزق: %d' % len(out))
    for r, why, sid in out:
        print('  %-11s %-6s | %-24s %-5s %-22s | %s'
              % (r['date'], sid, r['team_a'][:24], r['score_sets'], r['team_b'][:22], why))
    print('\n=== مستثناة: %d' % len(skip))
    for r, why in skip:
        print('  %-11s %-32s | %s' % (r['date'], r['team_a'][:32], why))
    if write:
        for path in (FEED, ASSET):
            json.dump(feed, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
            open(path, 'a', encoding='utf-8').write('\n')
        print('\nwritten')


main()
