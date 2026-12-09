# -*- coding: utf-8 -*-
"""يضيف جولة (أو عدة جولات) لمباريات مرحلة موجودة، من ملف JSON مكتوب من ورقة رسمية.

لا يلمس أي مباراة موجودة (فالنتايج الحقيقية م9ج-٢٨/٢٩ بتفضل زي ما هي).
لا يخترع تاريخ أو ملعب أو فريق: أي حقل ناقص في الصفوف يوقف السكربت.

الاستخدام:
    python3 tools/add_round.py rows.json [--dry]

شكل rows.json:
{
  "stage": "s-12g",
  "tournament": "t-12g",
  "idPrefix": "m-20261210-12g-r2",
  "rounds": {"2026-12-10": "الجولة ٢ — الخميس ١٠/١٢"},   # اختياري: اسم الجولة لكل تاريخ
  "defaultRound": "الجولة ٢ (١٠-١٢ ديسمبر ٢٠٢٦)",
  "map": {"مصر للبترول (١٣أ)": "مصر للبترول أ"},          # قرارات الربط المعتمدة
  "rows": [
    {"sheetRow": 1, "date": "2026-12-10", "time": "17:00", "venue": "الجزيرة",
     "home": "التنمية الشبابية بالجزيرة", "away": "العبور", "group": null}
  ]
}
"""
import json
import re
import sys
import unicodedata

FEED = 'data/league.json'
ASSET = 'assets/data/league.json'
PALETTE = [0xFFC62828, 0xFF1E3A8A, 0xFF2E7D32, 0xFFEF6C00, 0xFF6A1B9A, 0xFF00838F,
           0xFF37474F, 0xFF9E7C0C, 0xFF8E24AA, 0xFF00897B, 0xFF5D4037, 0xFF455A64]
REQUIRED = ('date', 'time', 'venue', 'home', 'away')


def norm(s):
    s = s.translate(str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789'))
    s = unicodedata.normalize('NFKC', s)
    for a, b in (('ى', 'ي'), ('أ', 'ا'), ('إ', 'ا'), ('آ', 'ا'), ('ة', 'ه'), ('ـ', '')):
        s = s.replace(a, b)
    s = re.sub(r'[\u064B-\u0652]', '', s)
    s = re.sub(r'[\s\-–—/()]+', ' ', s)
    return s.strip().lower()


def main():
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    spec = json.load(open(sys.argv[1], encoding='utf-8'))
    dry = '--dry' in sys.argv[2:]

    feed = json.load(open(FEED, encoding='utf-8'))
    season = spec['stage']
    tour = spec['tournament']
    if not any(s['id'] == season for s in feed['seasons']):
        sys.exit('مرحلة غير موجودة: ' + season)
    if not any(t['id'] == tour for t in feed['tournaments']):
        sys.exit('بطولة غير موجودة: ' + tour)

    # فهرس الأسماء الموجودة
    by_name = {}
    for t in feed['teams']:
        by_name.setdefault(norm(t['name']), t['id'])
        if t.get('shortName'):
            by_name.setdefault(norm(t['shortName']), t['id'])

    explicit = {norm(k): v for k, v in spec.get('map', {}).items()}
    id_of = {}
    for k, v in explicit.items():
        hit = next((t['id'] for t in feed['teams'] if norm(t['name']) == norm(v)), None)
        if not hit:
            sys.exit('الاسم في map مش موجود في الـfeed: ' + v)
        id_of[k] = hit

    nums = [int(m.group(1)) for t in feed['teams'] for m in [re.match(r't(\d+)$', t['id'])] if m]
    next_t = (max(nums) + 1) if nums else 1

    new_teams, decisions = [], []
    for r in spec['rows']:
        missing = [k for k in REQUIRED if not str(r.get(k) or '').strip()]
        if missing:
            sys.exit('صف ناقص (%s) عند صف الورقة %s' % (','.join(missing), r.get('sheetRow')))
        for key in ('home', 'away'):
            printed = r[key].strip()
            n = norm(printed)
            if n in id_of:
                continue
            if n in by_name:
                id_of[n] = by_name[n]
                decisions.append((printed, 'طابق تام بعد التنسيق', by_name[n]))
                continue
            tid = 't%03d' % next_t
            next_t += 1
            feed['teams'].append({'id': tid, 'name': printed, 'shortName': printed,
                                  'color': PALETTE[(next_t) % len(PALETTE)]})
            by_name[n] = tid
            id_of[n] = tid
            new_teams.append((printed, tid))

    existing = {(m['date'][:10], m['home'], m['away']) for m in feed['matches']}
    existing_rev = {(m['date'][:10], m['away'], m['home']) for m in feed['matches']}

    prefix = spec['idPrefix']
    n0 = 0
    for m in feed['matches']:
        mm = re.match(re.escape(prefix) + r'-(\d+)$', m['id'])
        if mm:
            n0 = max(n0, int(mm.group(1)))

    added = []
    for r in spec['rows']:
        date = r['date']
        home, away = id_of[norm(r['home'].strip())], id_of[norm(r['away'].strip())]
        if home == away:
            sys.exit('فريق ضد نفسه في صف الورقة %s' % r.get('sheetRow'))
        if (date, home, away) in existing or (date, away, home) in existing_rev:
            print('متخطى (موجود بالفعل): %s %s × %s' % (date, r['home'], r['away']))
            continue
        n0 += 1
        match = {
            'id': '%s-%03d' % (prefix, n0),
            'seasonId': season, 'tournamentId': tour,
            'round': r.get('round') or spec.get('rounds', {}).get(date) or spec.get('defaultRound'),
            'date': '%sT%s:00' % (date, r['time']),
            'venue': r['venue'].strip(),
            'home': home, 'away': away,
            'status': 'scheduled', 'sets': [],
        }
        if r.get('group'):
            match['group'] = r['group']
        feed['matches'].append(match)
        added.append(match)

    print('مباريات مضافة: %d' % len(added))
    print('فرق جديدة: %d' % len(new_teams))
    for name, tid in new_teams:
        print('  + %s (%s)' % (name, tid))
    if decisions:
        print('قرارات ربط: %d' % len(decisions))
        for printed, why, tid in decisions:
            print('  = %s → %s (%s)' % (printed, tid, why))

    if dry:
        print('(تجربة فقط، لم يُكتب شيء)')
        return
    for path in (FEED, ASSET):
        with open(path, 'w', encoding='utf-8') as f:
            json.dump(feed, f, ensure_ascii=False, indent=1)
    print('اتكتب في %s و %s' % (FEED, ASSET))


if __name__ == '__main__':
    main()
