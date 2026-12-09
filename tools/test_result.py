# -*- coding: utf-8 -*-
"""نتيجتين تجريبيتين في الـfeed عشان نثبت إن النتايج بتمشي من غير rebuild.
القيم دي مؤقتة للاختبار وهتتبدّل بالنتايج الحقيقية من صفحات فيسبوك."""
import json

feed = json.load(open('data/league.json'))

by_id = {m['id']: m for m in feed['matches']}

# ١) نتيجة بتفاصيل الأشواط (3-1)
m1 = by_id['m13b-01']
m1['status'] = 'played'
m1['sets'] = [
    {'home': 25, 'away': 20},
    {'home': 22, 'away': 25},
    {'home': 25, 'away': 18},
    {'home': 25, 'away': 21},
]
m1.pop('homeScore', None)
m1.pop('awayScore', None)

# ٢) نتيجة إجمالية بس (3-2) من غير تفاصيل أشواط
m2 = by_id['m13b-02']
m2['status'] = 'played'
m2['sets'] = []
m2['homeScore'] = 3
m2['awayScore'] = 2

for path in ('data/league.json', 'assets/data/league.json'):
    with open(path, 'w', encoding='utf-8') as f:
        json.dump(feed, f, ensure_ascii=False, indent=1)

print('m13b-01 =>', m1['date'], m1['status'], m1['sets'])
print('m13b-02 =>', m2['date'], m2['status'], m2.get('homeScore'), '-', m2.get('awayScore'))
