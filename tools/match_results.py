# -*- coding: utf-8 -*-
"""مطابقة صفوف نتايج فيسبوك مع مباريات الـfeed: مسابقة + الفريقين + التاريخ."""
import csv
import json
import re
import unicodedata
from datetime import date, datetime

CSV = '/downloads/cairo-volleyball-results-nov-dec-2026-0efafb92.csv'
FEED = 'data/league.json'

feed = json.load(open(FEED))
team_name = {t['id']: t['name'] for t in feed['teams']}
season_name = {s['id']: s['name'] for s in feed['seasons']}

AR_DIGITS = str.maketrans('٠١٢٣٤٥٦٧٨٩', '0123456789')


def norm(s: str) -> str:
    s = s.translate(AR_DIGITS)
    s = unicodedata.normalize('NFKC', s)
    s = s.replace('ى', 'ي').replace('أ', 'ا').replace('إ', 'ا').replace('آ', 'ا')
    s = s.replace('ة', 'ه').replace('ـ', '')
    s = re.sub(r'[\u064B-\u0652]', '', s)          # تشكيل
    s = re.sub(r'[–\-—/]', ' ', s)
    s = re.sub(r'\(|\)', ' ', s)
    s = re.sub(r'\s+', ' ', s).strip().lower()
    # شيل كلمات مش مؤثرة
    for w in ('نادي', 'وادي', 'فريق', 'بطوله', 'مباراه', 'مباريات', 'دوري',
              'منطقه', 'القاهره', 'مهرجان', 'الدور', 'اول', 'ثاني', 'ثالث',
              'رابع', 'خامس', 'الاولي', 'الثانيه'):
        s = re.sub(r'\b' + w + r'\b', ' ', s)
    s = re.sub(r'\b(19|20)\d\d\b', ' ', s)          # سنين
    s = re.sub(r'\b(2015|2016|2017|2018)\b', ' ', s)
    s = re.sub(r'\s+', ' ', s).strip()
    return s


def tokens(s: str) -> set:
    return {t for t in norm(s).split() if len(t) > 1}


def score_pair(csv_name: str, feed_team: str) -> float:
    """0..1: قد إيه اسم الفريق في البوست يشبه اسم الفريق في الـfeed."""
    a, b = tokens(csv_name), tokens(feed_team)
    if not a or not b:
        return 0.0
    inter = a & b
    if not inter:
        return 0.0
    return len(inter) / max(len(a), len(b))


rows = list(csv.DictReader(open(CSV, encoding='utf-8-sig')))
mapped = [r for r in rows if r['app_competition'].strip() not in ('—', '-', '')]

# فهرس مباريات كل مسابقة
by_season = {}
for m in feed['matches']:
    by_season.setdefault(m['seasonId'], []).append(m)
def age_gender(label: str):
    t = label.translate(AR_DIGITS)
    g = 'f' if 'بنات' in t else ('m' if 'بنين' in t else '?')
    m = re.search(r'(\d+)', t)
    return (int(m.group(1)) if m else None, g)


season_of_age = {}
for s in feed['seasons']:
    season_of_age[age_gender(s['name'])] = s['id']

out = []
for r in mapped:
    comp = r['app_competition'].strip()
    sid = season_of_age.get(age_gender(comp))
    d = r['date'].strip()
    best = []
    if sid:
        for m in by_season.get(sid, []):
            h, a = team_name[m['home']], team_name[m['away']]
            s1 = max(score_pair(r['team_a'], h), score_pair(r['team_b'], h))
            s2 = max(score_pair(r['team_a'], a), score_pair(r['team_b'], a))
            team_score = (s1 + s2) / 2
            same_date = m['date'][:10] == d
            if team_score >= 0.5:
                best.append((round(team_score, 2), same_date, m['date'][:10],
                             m['id'], h, a, m['round']))
    best.sort(key=lambda x: (-x[0], not x[1]))
    out.append((r, sid, best))

for r, sid, best in out:
    print('-' * 100)
    print(f"{r['date']} | {r['app_competition']} | {r['team_a']} {r['score_sets']} {r['team_b']}")
    if sid is None:
        print('   !! المسابقة مش موجودة في الـfeed')
    if not best:
        print('   لا يوجد أي مباراة فيها الفريقين في هذه المسابقة')
    for b in best[:4]:
        print(f"   cand {b[3]} {b[4]} × {b[5]} | {b[2]} | تشابه {b[0]} | نفس التاريخ: {b[1]}")
