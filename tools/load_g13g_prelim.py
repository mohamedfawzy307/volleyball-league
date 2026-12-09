# -*- coding: utf-8 -*-
"""يحمّل الدور التمهيدي لمرحلة ١٣ سنة بنات (٨ مجموعات، ٥٢ فريق، ١٤٤ مباراة).

المصدر: كتيّب منطقة القاهرة — /downloads/2026-10-28_13girls_prelim_p01..p10.jpg
الصفوف مقروءة في tools/sheets/g13g_rows.py. السكربت لا يلمس أي مباراة موجودة،
ولا يخترع تاريخ أو ملعب أو فريق.
"""
import json
import re
import sys
import unicodedata

sys.path.insert(0, 'tools/sheets')
import g13g_rows as SRC  # noqa: E402

FEED = 'data/league.json'
ASSET = 'assets/data/league.json'
SEASON = 's-13g'
TOUR = 't-13g'
PREFIX = 'm13g-p'
PALETTE = [0xFFC62828, 0xFF1E3A8A, 0xFF2E7D32, 0xFFEF6C00, 0xFF6A1B9A, 0xFF00838F,
           0xFF37474F, 0xFF9E7C0C, 0xFF8E24AA, 0xFF00897B, 0xFF5D4037, 0xFF455A64]

# أسماء مطبوعة بنفس الكلمات لكن لازم تفصل بين فريقين مختلفين في مجموعتين
OVERRIDE = {
    ('التنمية الشبابية بالجزيرة', 4): 'التنمية الشبابية بالجزيرة أ',
    ('التنمية الشبابية بالجزيرة', 6): 'التنمية الشبابية بالجزيرة ب',
    ('١٥ مايو', 2): '15 مايو',
}


def norm(s):
    s = s.translate(str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789'))
    s = unicodedata.normalize('NFKC', s)
    for a, b in (('ى', 'ي'), ('أ', 'ا'), ('إ', 'ا'), ('آ', 'ا'), ('ة', 'ه'), ('ـ', '')):
        s = s.replace(a, b)
    s = re.sub(r'[\u064B-\u0652]', '', s)
    s = re.sub(r'[\s\-–—/()]+', ' ', s)
    return s.strip().lower()


def main():
    feed = json.load(open(FEED, encoding='utf-8'))
    tour = next(t for t in feed['tournaments'] if t['id'] == TOUR)

    # الفرق بتاعة المرحلة بس هي اللي بنعيد استخدامها؛ نفس الاسم في مرحلة تانية
    # بيتعمل له فريق جديد عشان ترتيب المرحلة يفضل قايم لوحده (زي باقي المراحل).
    by_name = {}
    for t in feed['teams']:
        if t['id'] in tour['teamIds']:
            by_name.setdefault(norm(t['name']), t)
    nums = [int(m.group(1)) for t in feed['teams'] for m in [re.match(r't(\d+)$', t['id'])] if m]
    state = {'next': max(nums) + 1}

    def team_id(printed, group):
        target = OVERRIDE.get((printed, group), printed)
        hit = by_name.get(norm(target))
        if hit:
            return hit['id'], None
        tid = 't%02d' % state['next']
        col = PALETTE[(state['next'] - 1) % len(PALETTE)]
        feed['teams'].append({'id': tid, 'name': target, 'shortName': target, 'color': col})
        by_name[norm(target)] = feed['teams'][-1]
        state['next'] += 1
        return tid, target

    existing = {}
    for m in feed['matches']:
        if m['tournamentId'] != TOUR:
            continue
        key = (frozenset((m['home'], m['away'])), m['date'][:10])
        existing[key] = m['id']

    new_matches, added, skipped, new_teams, order = [], 0, 0, [], []
    for gnum in sorted(SRC.GROUPS):
        g = SRC.GROUPS[gnum]
        ids = {}
        for name in g['teams']:
            tid, created = team_id(name, gnum)
            ids[name] = tid
            if tid not in order:
                order.append(tid)
            if created:
                new_teams.append((tid, created, gnum))
        for date, time, venue, home, away in g['rows']:
            missing = [x for x in (date, time, venue, home, away) if not x]
            if missing:
                sys.exit('صف ناقص في مجموعة %d: %r' % (gnum, (date, time, venue, home, away)))
            h, a = ids[home], ids[away]
            key = (frozenset((h, a)), date)
            if key in existing:
                skipped += 1
                continue
            new_matches.append({
                'id': '%s%03d' % (PREFIX, len(new_matches) + 1),
                'seasonId': SEASON, 'tournamentId': TOUR, 'round': g['name'], 'group': g['name'],
                'date': '%sT%s:00' % (date, time), 'venue': venue,
                'home': h, 'away': a, 'status': 'scheduled', 'sets': [],
            })
            existing[key] = new_matches[-1]['id']
            added += 1

    feed['matches'].extend(new_matches)
    tour['teamIds'] = order
    tour['startDate'] = '2026-11-04'
    tour['format'] = ('الدور التمهيدي — ٨ مجموعات (٤ مجموعات ٦ فرق، ٤ مجموعات ٧ فرق) '
                      '— ٣ مباريات في الملعب (٥:٠٠ / ٦:٣٠ / ٨:٠٠ م)')
    tour['note'] = '١٤٤ مباراة من جدول الدور التمهيدي (٨ مجموعات، ٥٢ فريق).'
    feed['updated'] = '2026-12-09'

    print('new matches', added, 'skipped (already in feed)', skipped)
    print('teams in tournament', len(order))
    print('new teams', new_teams)
    print('total matches', len(feed['matches']))

    if '--dry' in sys.argv:
        return
    for path in (FEED, ASSET):
        json.dump(feed, open(path, 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
        open(path, 'a', encoding='utf-8').write('\n')
    print('written', FEED, ASSET)


main()
