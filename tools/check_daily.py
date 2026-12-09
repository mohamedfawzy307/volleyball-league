# -*- coding: utf-8 -*-
"""يقارن صفوف ورقة اليوم الواحد (tools/sheets/daily/*.json) بمباريات الـfeed.

لكل صف: بيدوّر على مباراة في نفس المرحلة بنفس تاريخ الورقة المطبوع ونفس الفريقين.
بيقول FOUND + رقم المباراة، أو MISS. الصفوف اللي مرحلتها مش من المراحل الأربعة
بتتطبع SKIP من غير أي حكم.
"""
import json
import re
import sys
import unicodedata
from pathlib import Path

FEED = 'data/league.json'
SCOPE = {k: 's-' + k for k in ('13g', '12g', '11b', '10g', '9b', '9g', '10b', '12b', '13b')}
AR = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')


def norm(s):
    s = s.translate(AR)
    s = unicodedata.normalize('NFKC', s)
    for a, b in (('ى', 'ي'), ('أ', 'ا'), ('إ', 'ا'), ('آ', 'ا'), ('ة', 'ه'), ('ـ', '')):
        s = s.replace(a, b)
    s = re.sub(r'[\u064B-\u0652]', '', s)
    s = re.sub(r'[–\-—/()]', ' ', s)
    s = re.sub(r'\s+', ' ', s).strip().lower()
    for w in ('نادي', 'فريق', 'وادي'):
        s = re.sub(r'\b' + w + r'\b', ' ', s)
    return re.sub(r'\s+', ' ', s).strip()


def toks(s):
    return {t for t in norm(s).split() if len(t) > 1}


def sim(a, b):
    ta, tb = toks(a), toks(b)
    return 0.0 if not ta or not tb else len(ta & tb) / max(len(ta), len(tb))


def main():
    feed = json.load(open(FEED, encoding='utf-8'))
    team = {t['id']: t['name'] for t in feed['teams']}
    files = sys.argv[1:] or sorted(str(p) for p in Path('tools/sheets/daily').glob('*.json'))
    for f in files:
        page = json.load(open(f, encoding='utf-8'))
        date = page['printed']
        print('=' * 90)
        print('PAGE %s  (image %s)' % (date, page.get('image', '?')))
        for row in page['rows']:
            st = row['stage']
            if 'home' not in row or st not in SCOPE:
                print('  SKIP %-2s %s' % (st, row.get('note', '')))
                continue
            sid = SCOPE[st]
            cands = []
            for m in feed['matches']:
                if m['seasonId'] != sid or m['date'][:10] != date:
                    continue
                h, a = team[m['home']], team[m['away']]
                s = max((sim(row['home'], h) + sim(row['away'], a)) / 2,
                        (sim(row['home'], a) + sim(row['away'], h)) / 2)
                if s >= 0.6:
                    cands.append((round(s, 2), m, h, a))
            cands.sort(key=lambda x: -x[0])
            if len(cands) == 1:
                m = cands[0][1]
                ok = m['date'][11:16] == row['time'] and norm(m['venue']) == norm(row['venue'])
                print('  FOUND %s | %s %s × %s | %s %s | %s'
                      % (m['id'], row['home'], row['away'], row['time'], row['venue'],
                         'نفس التوقيت والملعب' if ok else
                         'الفرق: الfeed %s %s' % (m['date'][11:16], m['venue']), st))
            elif not cands:
                print('  MISS  %s × %s | %s %s | %s'
                      % (row['home'], row['away'], row['time'], row['venue'], st))
            else:
                print('  AMBIG %s × %s | %s %s | %s | %s'
                      % (row['home'], row['away'], row['time'], row['venue'],
                         [c[1]['id'] for c in cands], st))


main()
