"""Same-task detection, near-duplicate check and cross-reference graph (Python 3 standard library).

Inputs: analysis/<doc>.units.json and <doc>.structure.json (from ymstruct.py).
1. TF-IDF cosine between numbered sections (content words), within each version.
2. 5-word shingle containment for every pair (catches lightly reworded reuse that 8-word shingles miss).
3. Cross-references "Section/Theorem/Lemma/Proposition/Corollary/Definition/Remark N[.M]" and "§N[.M]":
   where each section points, by Part, backward/forward, and token distance.
Writes analysis/same_task.json.
"""
import os
from pathlib import Path
ROOT = Path(os.environ.get("YM_RELEASE", "."))          # directory holding the archive clones
A = Path(os.environ.get("YM_ANALYSIS", ROOT / "analysis"))  # outputs; pdftotext text in A / "text"
TXT = A / "text"
import json, math, re, collections, itertools, zlib, statistics as st
from pathlib import Path
STOP = set("""about above after again against all also although always among and any are because been before being below between
both but can could did does doing down during each either else even every few for from further had has have having here hence
how however into its itself just least less let like may might more most much must need neither nor not now off once one only
onto other others otherwise our out over own per rather same see seen shall should since some such than that the their them
then there thereby therefore these they this those though through thus too two under unless until upon use used uses using
very via was were what when where whereas whether which while who whose why will with within without would yet""".split())

def words(t):
    t = re.sub(r"\[U\+00[0-9A-F]{2}\]", " ", t).lower()
    return re.findall(r"[a-z][a-z\-]*[a-z]", t)

def load(tag):
    U = json.loads((A / f"{tag}.units.json").read_text())
    S = json.loads((A / f"{tag}.structure.json").read_text())["units"]
    parts = [u for u in S if u["kind"] == "part"]
    secs_s = {u["num"]: u for u in S if u["kind"] == "section" and (u["num"] or "").isdigit()}
    # cumulative token offset of each section start
    off, acc = {}, 0
    for u in S:
        if u["kind"] == "section" and (u["num"] or "").isdigit():
            off[u["num"]] = acc
        acc += u["own_tokens"]
    def part(num):
        s = secs_s[num]
        for p in parts:
            if p["line"] < s["line"] < p["text_end_line"]:
                return p["title"].split(".")[0]
        return "Intro" if int(num) <= 5 else "End"
    secs = []
    for u in U:
        if u["kind"] == "section" and (u["num"] or "").isdigit():
            ws = words(u["text"])
            secs.append({"num": u["num"], "title": u["title"], "part": part(u["num"]), "words": ws, "text": u["text"],
                         "tokens": secs_s[u["num"]]["total_tokens"], "offset": off[u["num"]]})
    return secs

def tfidf(secs):
    N = len(secs); df = collections.Counter()
    tfs = []
    for s in secs:
        c = collections.Counter(w for w in s["words"] if len(w) >= 3 and w not in STOP)
        tfs.append(c); df.update(c.keys())
    vecs = []
    for c in tfs:
        v = {w: (1 + math.log(n)) * math.log(N / df[w]) for w, n in c.items() if df[w] < N}
        norm = math.sqrt(sum(x * x for x in v.values())) or 1
        vecs.append({w: x / norm for w, x in v.items()})
    return vecs

def cos(a, b):
    if len(a) > len(b): a, b = b, a
    return sum(x * b.get(w, 0.0) for w, x in a.items())

def sh(ws, k=5):
    return {zlib.crc32(" ".join(ws[i:i + k]).encode()) for i in range(max(0, len(ws) - k + 1))}

REF = re.compile(r"(?:\b(?:Sections?|Theorems?|Lemmas?|Propositions?|Corollar(?:y|ies)|Definitions?|Remarks?|Hypothes[ie]s)\s+|§\s*)(\d{1,3})(?:\.(\d{1,2}))?")

out = {}
for tag in ("oct27", "nov15"):
    secs = load(tag); vecs = tfidf(secs); shs = [sh(s["words"]) for s in secs]
    pairs = []
    for i, j in itertools.combinations(range(len(secs)), 2):
        c = cos(vecs[i], vecs[j])
        inter = len(shs[i] & shs[j])
        pairs.append({"a": secs[i]["num"], "b": secs[j]["num"], "a_title": secs[i]["title"], "b_title": secs[j]["title"],
                      "a_part": secs[i]["part"], "b_part": secs[j]["part"], "cos": round(c, 3),
                      "sh5_a_in_b": round(inter / (len(shs[i]) or 1), 4), "sh5_b_in_a": round(inter / (len(shs[j]) or 1), 4)})
    cs = sorted(p["cos"] for p in pairs)
    maxsh = max(pairs, key=lambda p: max(p["sh5_a_in_b"], p["sh5_b_in_a"]))
    cross = sorted([p for p in pairs if p["a_part"] != p["b_part"]], key=lambda p: -p["cos"])
    within = sorted([p for p in pairs if p["a_part"] == p["b_part"]], key=lambda p: -p["cos"])
    # cross-references
    nums = {s["num"] for s in secs}; by = {s["num"]: s for s in secs}
    cat = collections.Counter(); cited = collections.Counter(); part_flow = collections.Counter(); dist = []
    for s in secs:
        for m in REF.finditer(s["text"]):
            t = m.group(1)
            if t not in nums: continue
            cited[t] += 1
            same_part = by[t]["part"] == s["part"]
            if t == s["num"]: k = "own section"
            elif int(t) < int(s["num"]): k = "earlier, same Part" if same_part else "earlier, other Part"
            else: k = "later, same Part" if same_part else "later, other Part"
            cat[k] += 1
            if t != s["num"]:
                part_flow[(s["part"], by[t]["part"])] += 1
                dist.append(abs(s["offset"] - by[t]["offset"]))
    out[tag] = {"cos_quantiles": {q: cs[int(q * (len(cs) - 1))] for q in (0.5, 0.9, 0.99, 1.0)},
                "max_sh5_pair": maxsh, "top_cross_part": cross[:30], "top_within_part": within[:30],
                "refs": dict(cat), "most_cited": cited.most_common(15), "part_flow": {f"{a} -> {b}": n for (a, b), n in part_flow.most_common()},
                "ref_token_distance": {"n": len(dist), "median": int(st.median(dist)), "p90": sorted(dist)[int(0.9 * (len(dist) - 1))],
                                       "share_beyond_200k": round(sum(d > 200000 for d in dist) / len(dist), 3)}}
    o = out[tag]
    print(f"=== {tag}: cosine quantiles {o['cos_quantiles']}")
    print(f"  most overlapping pair by 5-word shingles: §{maxsh['a']} / §{maxsh['b']}  {maxsh['sh5_a_in_b']:.4f} / {maxsh['sh5_b_in_a']:.4f}")
    print("  references:", o["refs"], "| total", sum(o["refs"].values()))
    print("  reference distance in tokens:", o["ref_token_distance"])
    print("  most cited sections:", ", ".join(f"§{n} ({c})" for n, c in o["most_cited"][:12]))
    print("  Part-to-Part flow (top):", "; ".join(f"{k}: {v}" for k, v in list(o["part_flow"].items())[:14]))
    print("  top cross-Part pairs by cosine:")
    for p in cross[:14]:
        print(f"    {p['cos']:.3f} sh5 {max(p['sh5_a_in_b'], p['sh5_b_in_a']):.3f} | {p['a_part']} {p['a_title'][:46]} || {p['b_part']} {p['b_title'][:46]}")
    print("  top within-Part pairs by cosine:")
    for p in within[:8]:
        print(f"    {p['cos']:.3f} sh5 {max(p['sh5_a_in_b'], p['sh5_b_in_a']):.3f} | {p['a_part']} {p['a_title'][:46]} || {p['b_title'][:46]}")
(A / "same_task.json").write_text(json.dumps(out, indent=1, ensure_ascii=False))
