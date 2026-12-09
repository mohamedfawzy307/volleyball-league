"""Add the nine 12g fixtures printed on the sheet dated ٢٠٢٦/١١/٢٩ (Sunday 29 Nov).

Source: /downloads/2026-11-28_daily-0abe4449.jpg, rows 9-19 (band «براعم ١٢ بنات مواليد ٢٠١٥»).
None of these pairs appears anywhere in the 12g table, so they are added rather than matched.
"""
import json, sys

ROWS = [
    ("الأهلى", "هليوبوليدو", "18:00", "هليوبوليس", "الأولى"),
    ("هليوبوليس", "الشرطة", "19:30", "هليوبوليس", "الأولى"),
    ("العبور أ", "الطيران", "18:00", "دجلة المعادى", "الثانية"),
    ("دجلة المعادى", "زهور مدينة نصر", "19:30", "دجلة المعادى", "الثانية"),
    ("زهور التجمع", "بترو جيت", "18:00", "مصر للبترول", "الثالثة"),
    ("مصر للبترول", "دجلة شيراتون", "19:30", "مصر للبترول", "الثالثة"),
    ("العبور ب", "الصيد بالقطامية", "17:00", "المقاولون", "الرابعة"),
    ("دجلة التجمع", "الشمس", "18:30", "المقاولون", "الرابعة"),
    ("المقاولون", "التنمية الشبابية بالتجمع", "20:00", "المقاولون", "الرابعة"),
]

def main():
    d = json.load(open("data/league.json", encoding="utf-8"))
    by_name = {t["name"]: t["id"] for t in d["teams"]}
    have = {m["id"] for m in d["matches"]}
    added = 0
    for i, (h, a, tm, venue, grp) in enumerate(ROWS, 1):
        mid = "m-20261129-12g-%02d" % i
        if mid in have:
            continue
        d["matches"].append({
            "id": mid, "seasonId": "s-12g", "tournamentId": "t-12g",
            "round": "دور المجموعات", "group": grp,
            "date": "2026-11-29T" + tm + ":00",
            "venue": venue, "home": by_name[h], "away": by_name[a],
            "status": "scheduled", "sets": [],
        })
        added += 1
    json.dump(d, open("data/league.json", "w", encoding="utf-8"), ensure_ascii=False, indent=2)
    print("added", added)

main()
