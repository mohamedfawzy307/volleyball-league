# -*- coding: utf-8 -*-
"""تحميل النتايج الحقيقية من CSV فيسبوك + شيل النتايج التجريبية."""
import json

feed = json.load(open('data/league.json'))
by_id = {m['id']: m for m in feed['matches']}

# ١) شيل النتيجتين التجريبيتين
for mid in ('m13b-01', 'm13b-02'):
    m = by_id[mid]
    m['status'] = 'scheduled'
    m['sets'] = []
    m.pop('homeScore', None)
    m.pop('awayScore', None)

# ٢) النتايج اللي اتأكدت من مطابقتها (نفس الفريقين + نفس التاريخ)
#    m9g-28: النصر × دجلة اللوتس — ٤ ديسمبر ٢٠٢٦ — البوست مذكرش النتيجة
by_id['m9g-28']['status'] = 'played'
by_id['m9g-28']['sets'] = []
by_id['m9g-28'].pop('homeScore', None)
by_id['m9g-28'].pop('awayScore', None)

#    m9g-29: الأهلى × هليوبوليدو — ٤ ديسمبر ٢٠٢٦ — «بنات الأهلي 3-0 نادي هليوليدو»
by_id['m9g-29']['status'] = 'played'
by_id['m9g-29']['sets'] = []
by_id['m9g-29']['homeScore'] = 3
by_id['m9g-29']['awayScore'] = 0

for path in ('data/league.json', 'assets/data/league.json'):
    with open(path, 'w', encoding='utf-8') as f:
        json.dump(feed, f, ensure_ascii=False, indent=1)

played = [m['id'] for m in feed['matches'] if m.get('status') == 'played']
print('played now:', played)
print('total matches', len(feed['matches']), 'competitions', len(feed['tournaments']))
