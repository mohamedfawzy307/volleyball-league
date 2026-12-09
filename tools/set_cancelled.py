"""ضيف المباراة الملغاة اللي في ورقة ٢٠ نوفمبر: دجلة المعادى × جرين هيلز.

الورقة بتطبع في خانة التوقيت «ملغى» وفي خانة الملعب «لا الغي»، فالمباراة بتتسجل بتاريخها
من غير توقيت ومن غير ملعب، وحالتها cancelled. مفيش توقيت ولا ملعب مخترعين.
"""
import json

HOME, AWAY = "دجلة المعادى", "جرين هيلز"
MID = "m-20261120-10g-c01"

for path in ("data/league.json", "assets/data/league.json"):
    d = json.load(open(path, encoding="utf-8"))
    tour = [t for t in d["tournaments"] if t["seasonId"] == "s-10g"][0]
    roster = set(tour["teamIds"])
    tn = {t["id"]: t["name"] for t in d["teams"]}
    hid = next(i for i in roster if tn[i] == HOME)
    aid = next(i for i in roster if tn[i] == AWAY)
    if any(m["id"] == MID for m in d["matches"]):
        print(path, "already there")
        continue
    d["matches"].append({
        "id": MID, "seasonId": "s-10g", "tournamentId": "t-10g",
        "round": "دور المجموعات", "date": "2026-11-20T00:00:00",
        "venue": "", "home": hid, "away": aid,
        "status": "cancelled", "sets": [],
    })
    json.dump(d, open(path, "w", encoding="utf-8"), ensure_ascii=False, indent=2)
    print(path, "cancelled fixture added")
