"""علّم الست مباريات المؤجلة في الفيد بحالة postponed.

المصدر: أوراق المباريات اليومية، الخانة مكتوب فيها «مؤجل» بدل التوقيت والملعب:
- ١٢ بنات ١٠/١١: القاهرة × الأهلى، الصيد بالقطامية × التنمية الشبابية بالجزيرة،
  الجزيرة × الجيش (كلها في الجزيرة).
- ١٠ بنين ٧/١١: العبور × دجلة شيراتون، هليوبوليس الشروق × دجلة التجمع.
- ١٠ بنات ٧/١١: دي سبورتس × سيتى كلوب العبور.
"""
import json

IDS = [
    "m-20261208-12g-03",
    "m-20261208-12g-04",
    "m-20261208-12g-05",
    "m10b-01",
    "m10b-02",
    "m-20261206-10g-10",
]

for path in ("data/league.json", "assets/data/league.json"):
    d = json.load(open(path, encoding="utf-8"))
    seen = set()
    for m in d["matches"]:
        if m["id"] in IDS:
            m["status"] = "postponed"
            seen.add(m["id"])
    missing = [i for i in IDS if i not in seen]
    json.dump(d, open(path, "w", encoding="utf-8"), ensure_ascii=False, indent=2)
    print(path, "postponed:", len(seen), "missing:", missing)
