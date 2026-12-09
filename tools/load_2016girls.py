"""حمّل صفوف «براعم ١١ بنات مواليد ٢٠١٦» (وهي هي ٢٠١٦ بنات) على مرحلة براعم ١٠ سنوات بنات.

المصدر: أوراق المباريات اليومية ١٩ و٢٦ نوفمبر و٣ ديسمبر، من عمود المرحلة بعد تكبيره.
المستخدم أكّد إن «١١ بنات هي هي ٢٠١٦ بنات»، ومرحلة ٢٠١٦ بنات في الفيد هي s-10g
(الورقة نفسها بتكتب شريطها «مواليد ٢٠١٦/٢٠١٧»). الصفوف اللي ليها نظير في s-10g على يوم
تاني بتتساب زي ما هي (الفيد بيمشي على الجدول)، والباقي بيتضاف بتاريخه وملعبه وتوقيته.
"""
import json

SOURCES = ["2026-11-19", "2026-11-26", "2026-12-03"]

NEW_TEAM_COLORS = {
    "الشمس": 0xFFE08A1E,
    "الغابة": 0xFF2E7D32,
    "المعادى": 0xFF6D4C41,
    "ايرو سبورت": 0xFF546E7A,
    "بلاتينيوم": 0xFF8E24AA,
    "طيران التجمع": 0xFF00838F,
    "مصر للبترول": 0xFFC62828,
}


def rows():
    out = []
    for f in SOURCES:
        d = json.load(open("tools/sheets/daily/%s.json" % f, encoding="utf-8"))
        for r in d["rows"]:
            st = r.get("stage")
            if st == "11g" or (f == "2026-11-19" and st == "10g"):
                out.append((f, r["n"], r["home"], r["away"], r["time"], r["venue"]))
    return out


def main():
    for path in ("data/league.json", "assets/data/league.json"):
        d = json.load(open(path, encoding="utf-8"))
        tn = {t["id"]: t["name"] for t in d["teams"]}
        by_name = {}
        for t in d["teams"]:
            by_name.setdefault(t["name"], t["id"])
        tour = [t for t in d["tournaments"] if t["seasonId"] == "s-10g"][0]
        roster = set(tour["teamIds"])
        next_id = max(int(t["id"][1:]) for t in d["teams"] if t["id"][1:].isdigit()) + 1
        added_teams, added, skipped = [], 0, 0
        seen_ids = {m["id"] for m in d["matches"]}

        def team_id(name):
            nonlocal next_id
            # فرق المرحلة ليها سجلاتها الخاصة، زي باقي المراحل
            for t in d["teams"]:
                if t["name"] == name and t["id"] in roster:
                    return t["id"]
            if name in NEW_TEAM_COLORS or name not in by_name:
                tid = "t%d" % next_id
                next_id += 1
                d["teams"].append({
                    "id": tid, "name": name, "shortName": name,
                    "color": NEW_TEAM_COLORS.get(name, 0xFF455A64),
                })
                tn[tid] = name
                added_teams.append(name)
            else:
                tid = by_name[name]
            roster.add(tid)
            return tid

        for f, n, h, a, tm, v in rows():
            pairs = [m for m in d["matches"]
                     if m["seasonId"] == "s-10g" and {tn[m["home"]], tn[m["away"]]} == {h, a}]
            if pairs:
                skipped += 1
                continue
            mid = "m-%s-10g-g%02d" % (f.replace("-", ""), n)
            if mid in seen_ids:
                continue
            d["matches"].append({
                "id": mid, "seasonId": "s-10g", "tournamentId": "t-10g",
                "round": "دور المجموعات",
                "date": "%sT%s:00" % (f, tm),
                "venue": v, "home": team_id(h), "away": team_id(a),
                "status": "scheduled", "sets": [],
            })
            added += 1

        tour["teamIds"] = sorted(roster)
        json.dump(d, open(path, "w", encoding="utf-8"), ensure_ascii=False, indent=2)
        print(path, "added matches:", added, "skipped (pair already in feed):", skipped,
              "new teams:", added_teams, "roster:", len(roster))


main()
