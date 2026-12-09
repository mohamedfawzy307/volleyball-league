# -*- coding: utf-8 -*-
"""الصفوف اللي مرحلتها مش مكتوبة: لو الفريقين ليهم مباراة وحيدة في كل الفيد، نلزقها.

مفيش تخمين: لازم المباراة تكون وحيدة على مستوى كل المراحل، والنتيجة مكتوبة.
"""
import csv, json, re, sys
sys.path.insert(0, 'tools')
from rematch_results import sim

CSV = '/downloads/cairo-volleyball-results-nov-dec-2026-0efafb92.csv'
FEED = 'data/league.json'
ASSET = 'assets/data/league.json'


def main():
    write = '--write' in sys.argv
    feed = json.load(open(FEED, encoding='utf-8'))
    team = {t['id']: t['name'] for t in feed['teams']}
    rows = list(csv.DictReader(open(CSV, encoding='utf-8-sig')))
    hits, miss = [], []
    for r in rows:
        comp = (r['app_competition'] or '').strip()
        a, b = (r['team_a'] or '').strip(), (r['team_b'] or '').strip()
        if comp not in ('—', '-', ''):
            continue
        if 'النخيل' in a or 'غير مذكور' in a or 'غير مذكور' in b:
            continue
        cands = []
        for m in feed['matches']:
            h, w = team[m['home']], team[m['away']]
            direct = (sim(a, h) + sim(b, w)) / 2
            cross = (sim(a, w) + sim(b, h)) / 2
            best = max(direct, cross)
            if best >= 0.62 and min(sim(a, h), sim(b, w)) >= 0.5 or \
               cross >= 0.62 and min(sim(a, w), sim(b, h)) >= 0.5:
                cands.append((best, m, direct >= cross))
        sc = re.match(r'^\s*(\d+)\s*-\s*(\d+)\s*$', (r['score_sets'] or '').strip())
        if len(cands) != 1:
            miss.append((r, 'مرشحين %d' % len(cands)))
            continue
        if not sc:
            miss.append((r, 'مفيش نتيجة في البوست'))
            continue
        best, m, same_order = cands[0]
        sa, sb = int(sc.group(1)), int(sc.group(2))
        hs, as_ = (sa, sb) if same_order else (sb, sa)
        hits.append((r, m, hs, as_, best))
        if write and m['status'] != 'played':
            m['status'] = 'played'
            m['homeScore'] = hs
            m['awayScore'] = as_
            m['sets'] = []
    for r, m, hs, as_, best in hits:
        print('PAIR %-11s %-10s %s %d-%d %s | بوست %s | تشابه %.2f'
              % (r['date'], m['id'], team[m['home']], hs, as_, team[m['away']],
                 r['date'], best))
    print('\n--- اتحددت من الفريقين: %d' % len(hits))
    for r, why in miss:
        print('  %-11s %-30s | %s' % (r['date'], r['team_a'][:30], why))
    if write:
        for path in (FEED, ASSET):
            json.dump(feed, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
            open(path, 'a', encoding='utf-8').write('\n')
        print('written')


main()
