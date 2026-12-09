# -*- coding: utf-8 -*-
"""يصحّح تاريخ/وقت/ملعب مباريات موجودة في الـfeed من صفوف ورقة رسمية.

المطابقة: مسابقة + الفريقين (بدون ترتيب). لو فريقين بيتقابلوا أكتر من مرة في نفس
المسابقة، لازم يتحددوا بالترتيب أو بالملعب — السكربت بيوقف لو المطابقة غامضة.

الاستخدام: python3 tools/fix_round_dates.py <tournamentId> <module> [--dry]
  <module> ملف بايثون فيه ROWS = [(sheet_row, date, time, venue, home, away), ...]
"""
import importlib
import json
import re
import sys
import unicodedata

FEED = 'data/league.json'
ASSET = 'assets/data/league.json'
AR = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')


def norm(s):
    s = s.translate(AR)
    s = unicodedata.normalize('NFKC', s)
    for a, b in (('ى', 'ي'), ('أ', 'ا'), ('إ', 'ا'), ('آ', 'ا'), ('ة', 'ه'), ('ـ', '')):
        s = s.replace(a, b)
    s = re.sub(r'[\s\u064B-\u0652]+', ' ', s)
    return s.strip().lower()


def main():
    tour = sys.argv[1]
    mod = sys.argv[2]
    dry = '--dry' in sys.argv
    rows = importlib.import_module(mod).ROWS

    feed = json.load(open(FEED, encoding='utf-8'))
    names = {t['id']: t['name'] for t in feed['teams']}
    by_pair = {}
    for m in feed['matches']:
        if m['tournamentId'] != tour:
            continue
        k = frozenset((norm(names[m['home']]), norm(names[m['away']])))
        by_pair.setdefault(k, []).append(m)

    changed = 0
    seen = set()
    for r in rows:
        _row, date, time, venue, home, away = r
        k = frozenset((norm(home), norm(away)))
        cand = by_pair.get(k, [])
        if not cand:
            print('مش لاقي مباراة في الـfeed: %s × %s (صف %s)' % (home, away, _row))
            continue
        if len(cand) > 1:
            print('غامض (أكتر من مباراة بنفس الفريقين): %s × %s' % (home, away))
            continue
        m = cand[0]
        if m['id'] in seen:
            print('الصف ده اطابق مرتين: %s' % m['id'])
            continue
        seen.add(m['id'])
        new_date = '%sT%s:00' % (date, time)
        if m['date'] != new_date or m['venue'] != venue:
            m['date'] = new_date
            m['venue'] = venue
            changed += 1

    all_t = [m for m in feed['matches'] if m['tournamentId'] == tour]
    print('مباريات المسابقة: %d | اتطابقت: %d | اتغيرت: %d' % (len(all_t), len(seen), changed))
    left = [m for m in all_t if m['id'] not in seen]
    if left:
        print('مباريات في الـfeed مش في الورقة (%d):' % len(left))
        for m in left[:10]:
            print('  %s %s %s × %s' % (m['id'], m['date'], names[m['home']], names[m['away']]))

    if dry:
        print('(تجربة فقط، لم يُكتب شيء)')
        return
    for path in (FEED, ASSET):
        with open(path, 'w', encoding='utf-8') as f:
            json.dump(feed, f, ensure_ascii=False, indent=1)
    print('اتكتب')


if __name__ == '__main__':
    main()
