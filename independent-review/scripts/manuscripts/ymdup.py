"""Duplication and parallel structure in the two manuscripts (Python 3 standard library).

A. Version comparison: sections of 27 October matched to 15 November by title, content
   similarity by word 8-shingles (Jaccard and containment).
B. Near-duplicate sections inside each version: pairwise containment of 8-shingle sets.
C. Repeated sentences: sentences of at least 15 words that occur in two or more sections.
Writes analysis/duplication.json.
"""
import os
from pathlib import Path
ROOT = Path(os.environ.get("YM_RELEASE", "."))          # directory holding the archive clones
A = Path(os.environ.get("YM_ANALYSIS", ROOT / "analysis"))  # outputs; pdftotext text in A / "text"
TXT = A / "text"
import json, re, collections, itertools, zlib
from pathlib import Path
K = 8

def words(t):
    t = re.sub(r"\[U\+00[0-9A-F]{2}\]", " ", t)
    return re.findall(r"[A-Za-z0-9Ͱ-Ͽ∀-⋿]+", t.lower())

def shingles(ws, k=K):
    return {zlib.crc32(" ".join(ws[i:i + k]).encode()) for i in range(max(0, len(ws) - k + 1))}

def tkey(title):
    return re.sub(r"[^a-z0-9]+", " ", re.sub(r"^\d+\.\s*", "", title.lower())).strip()

def load(tag):
    U = json.loads((A / f"{tag}.units.json").read_text())
    secs = [u for u in U if u["kind"] == "section" and (u["num"] or "").isdigit()]
    for u in secs:
        u["words"] = words(u["text"]); u["sh"] = shingles(u["words"])
    return secs

def part_of(tag, num):
    S = json.loads((A / f"{tag}.structure.json").read_text())["units"]
    parts = [u for u in S if u["kind"] == "part"]
    sec = next(u for u in S if u["kind"] == "section" and u.get("num") == num)
    for p in parts:
        if p["line"] < sec["line"] < p["text_end_line"]:
            return p["title"].split(".")[0]
    return "Intro" if int(num) <= 5 else "-"

old, new = load("oct27"), load("nov15")
res = {"version": [], "within": {}, "repeated": {}}

# A. version comparison
nk = {tkey(u["title"]): u for u in new}
used = set()
for u in old:
    v = nk.get(tkey(u["title"]))
    if v is None:   # best content match
        best = max(new, key=lambda w: len(u["sh"] & w["sh"]) / (len(u["sh"]) or 1))
        c = len(u["sh"] & best["sh"]) / (len(u["sh"]) or 1)
        v = best if c > 0.3 else None
    if v is None:
        res["version"].append({"old": u["num"], "old_title": u["title"], "new": None, "status": "removed or merged"}); continue
    used.add(v["num"])
    inter = len(u["sh"] & v["sh"]); jac = inter / (len(u["sh"] | v["sh"]) or 1)
    status = ("identical" if jac >= 0.98 else "lightly edited" if jac >= 0.8 else "revised" if jac >= 0.4 else "rewritten")
    res["version"].append({"old": u["num"], "old_title": u["title"], "new": v["num"], "new_title": v["title"], "jaccard": round(jac, 3),
                           "old_in_new": round(inter / (len(u["sh"]) or 1), 3), "new_in_old": round(inter / (len(v["sh"]) or 1), 3),
                           "old_part": part_of("oct27", u["num"]), "new_part": part_of("nov15", v["num"]), "status": status,
                           "old_words": len(u["words"]), "new_words": len(v["words"])})
for v in new:
    if v["num"] not in used:
        res["version"].append({"old": None, "new": v["num"], "new_title": v["title"], "new_part": part_of("nov15", v["num"]), "status": "new"})

# B. near-duplicates within each version
for tag, secs in (("oct27", old), ("nov15", new)):
    pairs = []
    for a, b in itertools.combinations(secs, 2):
        inter = len(a["sh"] & b["sh"])
        if not inter:
            continue
        ca, cb = inter / (len(a["sh"]) or 1), inter / (len(b["sh"]) or 1)
        if max(ca, cb) >= 0.05:
            pairs.append({"a": a["num"], "a_title": a["title"], "a_part": part_of(tag, a["num"]), "b": b["num"], "b_title": b["title"],
                          "b_part": part_of(tag, b["num"]), "shared_shingles": inter, "a_in_b": round(ca, 3), "b_in_a": round(cb, 3)})
    pairs.sort(key=lambda p: -max(p["a_in_b"], p["b_in_a"]))
    res["within"][tag] = pairs

# C. repeated sentences inside each version
for tag, secs in (("oct27", old), ("nov15", new)):
    occ = collections.defaultdict(set); total_words = 0; rep_words = 0
    sent_of = {}
    for u in secs:
        text = re.sub(r"\s+", " ", u["text"])
        for s in re.split(r"(?<=[.!?])\s+(?=[A-Z])", text):
            ws = words(s)
            if len(ws) >= 15:
                k = " ".join(ws)
                occ[k].add(u["num"]); sent_of[k] = s.strip()[:220]
    multi = {k: v for k, v in occ.items() if len(v) >= 2}
    for u in secs:
        total_words += len(u["words"])
    for k, v in multi.items():
        rep_words += len(k.split()) * (len(v) - 1)
    top = sorted(multi.items(), key=lambda kv: -len(kv[1]))[:15]
    res["repeated"][tag] = {"distinct_repeated_sentences": len(multi), "repeated_word_share": round(rep_words / total_words, 4),
                            "top": [{"sections": sorted(v, key=int), "n": len(v), "sentence": sent_of[k]} for k, v in top]}
(A / "duplication.json").write_text(json.dumps(res, indent=1, ensure_ascii=False))

# summary
cnt = collections.Counter(r["status"] for r in res["version"])
print("version comparison:", dict(cnt))
byp = collections.defaultdict(collections.Counter)
for r in res["version"]:
    byp[r.get("old_part") or r.get("new_part")][r["status"]] += 1
for p in ("Intro", "Part I", "Part II", "Part III", "Part IV", "Part V", "Part VI", "Part VII", "-"):
    if p in byp: print("  ", p, dict(byp[p]))
for tag in ("oct27", "nov15"):
    P = res["within"][tag]
    print(tag, "| section pairs sharing >=5% of 8-word shingles:", len(P), "| >=20%:", sum(1 for p in P if max(p['a_in_b'], p['b_in_a']) >= 0.2),
          "| repeated sentences:", res["repeated"][tag]["distinct_repeated_sentences"], "| repeated-word share:", res["repeated"][tag]["repeated_word_share"])
