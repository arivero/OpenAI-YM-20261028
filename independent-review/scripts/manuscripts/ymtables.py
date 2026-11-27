"""Tables and checks quoted in note 13 that the other scripts do not print (Python 3 standard library).

Reads the outputs of ymstruct.py, ymdup.py, ymsame.py and ymdiff.py and the pdftotext text in A/text.
Writes A/parts_table.md, A/version_pairs.csv and A/summary.json, and prints:
  1. identity of the .md transcriptions' page blocks with the fresh pdftotext text
  2. glyph and defect counts of both text layers
  3. the per-Part table of sections, subsections and tokens
  4. October/November sentence counts for Parts I-VI, with edits split into prose and math-only
  5. numbered statements per Part, and those added, dropped or renamed in Parts I-VI
  6. citations from the repeated-task sections of Parts VI-VII to their Part I-III counterparts
  7. exact error constants of the six-pair inversion (October) and the equal-weight fit (November)
"""
import os
from pathlib import Path
ROOT = Path(os.environ.get("YM_RELEASE", "."))          # directory holding the archive clones
A = Path(os.environ.get("YM_ANALYSIS", ROOT / "analysis"))  # outputs; pdftotext text in A / "text"
TXT = A / "text"

import collections, csv, difflib, itertools, json, re, statistics as st
from fractions import Fraction as F

DOCS = {"oct27": ("OpenAI-informal-20261027", "yang-mills-with-qcd-and-su5"),
        "nov15": ("OpenAI-informal-20261115", "continuum-yang-mills-theory")}
summary = {}

# 1. transcription identity ------------------------------------------------------------------
def mark(s):
    return "".join(f"[U+{ord(c):04X}]" if (ord(c) < 32 and c not in "\n\t") else c for c in s)
for tag, (repo, name) in DOCS.items():
    md_path = ROOT / repo / f"{name}.md"
    fresh = (TXT / f"{name}.txt").read_text(encoding="utf-8").split("\f")
    if not md_path.exists():
        print(f"1. {name}.md not present; skipped"); continue
    md = md_path.read_text(encoding="utf-8")
    blocks = re.findall(r'### PDF page (\d+) \(\[facsimile\][^\n]*\n\n```text\n(.*?)\n```\n', md, flags=re.S)
    same = sum(body.strip("\n") == mark(fresh[int(n) - 1]).strip("\n") for n, body in blocks)
    complete = [int(n) for n, _ in blocks] == list(range(1, len(blocks) + 1))
    summary[f"{tag}_md_identity"] = {"blocks": len(blocks), "identical": same, "pages_complete": complete}
    print(f"1. {name}.md: {len(blocks)} page blocks, {same} identical to fresh pdftotext, pages 1..N complete: {complete}")

# 2. glyph counts ------------------------------------------------------------------------------
for tag, (repo, name) in DOCS.items():
    t = (TXT / f"{name}.txt").read_text(encoding="utf-8")
    c = {"sum_int_R_Z": sum(t.count(ch) for ch in "∑∫ℝℤ"), "prime": t.count("′"), "6=": t.count("6="),
         "neq": t.count("≠") + t.count("̸="), "ell": t.count("ℓ"), "backtick": t.count("`"),
         "control": sum(1 for ch in t if ord(ch) < 32 and ch not in "\n\t\f"),
         "pua": sum(1 for ch in t if 0xE000 <= ord(ch) <= 0xF8FF),
         "ligatures": sum(1 for ch in t if 0xFB00 <= ord(ch) <= 0xFB04)}
    summary[f"{tag}_glyphs"] = c
    print(f"2. {name}: {c}")

# 3. per-Part table ------------------------------------------------------------------------------
tabs = {}
for tag in DOCS:
    r = json.loads((A / f"{tag}.structure.json").read_text()); U = r["units"]
    first_part = next(u for u in U if u["kind"] == "part")
    groups = [("§1–5", 0, first_part["line"])] + [(p["title"].split(".")[0], p["line"], p["text_end_line"]) for p in U if p["kind"] == "part"]
    rows = []
    for lab, a, b in groups:
        secs = [u for u in U if u["kind"] == "section" and (u["num"] or "").isdigit() and a <= u["line"] < b]
        subs = [u for u in U if u["kind"] == "subsection" and a <= u["line"] < b]
        ss = [u for u in U if u["kind"] == "subsubsection" and a <= u["line"] < b]
        tok = sum(u["total_tokens"] for u in secs) + sum(u["own_tokens"] for u in U if u["kind"] == "part" and a <= u["line"] < b)
        rows.append((lab, len(secs), len(subs), len(ss), tok, max(u["total_tokens"] for u in secs),
                     int(st.median([u["total_tokens"] for u in secs])), int(st.median([u["own_tokens"] for u in subs])) if subs else 0))
    tabs[tag] = (r, rows)
lines = ["| Block | Sections Oct / Nov | Subsections | Sub-subsections | Tokens | Largest section | Median section | Median subsection |", "|" + "---|" * 8]
for (lab, *o), (_, *n) in zip(tabs["oct27"][1], tabs["nov15"][1]):
    lines.append(f"| {lab} | {o[0]} / {n[0]} | {o[1]} / {n[1]} | {o[2]} / {n[2]} | {o[3]:,} / {n[3]:,} | {o[4]:,} / {n[4]:,} | {o[5]:,} / {n[5]:,} | {o[6]:,} / {n[6]:,} |")
ro, rn = tabs["oct27"][0], tabs["nov15"][0]
cnt = lambda r, k: sum(1 for u in r["units"] if u["kind"] == k and (k != "section" or (u["num"] or "").isdigit()))
lines.append(f"| Whole text | {cnt(ro,'section')} / {cnt(rn,'section')} | {cnt(ro,'subsection')} / {cnt(rn,'subsection')} | {cnt(ro,'subsubsection')} / {cnt(rn,'subsubsection')} | {ro['total_tokens_normalized']:,} / {rn['total_tokens_normalized']:,} | | | |")
(A / "parts_table.md").write_text("\n".join(lines) + "\n")
print("3. per-Part table:\n" + "\n".join(lines))

# 4. sentence counts, Parts I-VI ---------------------------------------------------------------
rows = json.loads((A / "version_diff.json").read_text())
prose = lambda s: [w.lower() for w in re.findall(r"[A-Za-z][a-z]{2,}", s)]
tot = collections.Counter()
key = lambda t: re.sub(r"[^a-z0-9]+", "", re.sub(r"^\d+\.\s*", "", t.lower()))
pairs16 = [r for r in rows if r.get("old") and r.get("new") and r["old_part"] != "Part VII"]
for r in pairs16:
    for k in ("same_sentences", "deleted", "inserted", "deleted_words", "inserted_words"):
        tot[k] += r.get(k, 0)
    for kind, a, b in r.get("ops", []):
        if kind == "edited":
            tot["edited"] += 1; tot["prose edit" if prose(a) != prose(b) else "math-only edit"] += 1
tot["pairs"] = len(pairs16)
tot["same number"] = sum(r["old"] == r["new"] for r in pairs16)
tot["same title"] = sum(key(r["old_title"]) == key(r["new_title"]) for r in pairs16)
summary["parts_I_VI_sentences"] = dict(tot)
print("4. Parts I-VI:", dict(tot))
with open(A / "version_pairs.csv", "w", newline="", encoding="utf-8") as f:
    w = csv.writer(f)
    w.writerow(["oct_section", "nov_section", "oct_title", "nov_title", "oct_part", "sentences_oct", "sentences_nov", "unchanged",
                "edited", "deleted", "inserted", "words_deleted", "words_inserted", "status"])
    for r in rows:
        if r.get("old") and r.get("new"):
            w.writerow([r["old"], r["new"], r["old_title"], r["new_title"], r["old_part"], r["old_sentences"], r["new_sentences"],
                        r.get("same_sentences", 0), r.get("edited", 0), r.get("deleted", 0), r.get("inserted", 0),
                        r.get("deleted_words", 0), r.get("inserted_words", 0), "paired"])
        else:
            w.writerow([r.get("old") or "", r.get("new") or "", r.get("old_title") or "", r.get("new_title") or "", "", "", "", "", "", "", "", "", "",
                        "October only" if r.get("old") else "November only"])

# 5. numbered statements -------------------------------------------------------------------------
pat = re.compile(r"^\s{0,4}(Theorem|Proposition|Lemma|Corollary|Definition|Remark|Assumption|Hypothesis)\s+(\d{1,3})\.(\d{1,2})(?:\s*\(([^)]{1,90})\))?[ .]", re.M)
def labels(name):
    out = {}
    for m in pat.finditer((TXT / f"{name}.txt").read_text(encoding="utf-8")):
        out.setdefault((m.group(1), f"{m.group(2)}.{m.group(3)}"), (m.group(4) or "").strip())
    return out
def part(sec):
    s = int(sec)
    return "Intro" if s <= 5 else "I" if s <= 17 else "II" if s <= 32 else "III" if s <= 46 else "IV" if s <= 77 else "V" if s <= 94 else "VI" if s <= 114 else "VII"
LO, LN = labels(DOCS["oct27"][1]), labels(DOCS["nov15"][1])
per = collections.defaultdict(lambda: [0, 0])
for k in LO: per[part(k[1].split(".")[0])][0] += 1
for k in LN: per[part(k[1].split(".")[0])][1] += 1
srt = lambda ks: sorted(ks, key=lambda k: tuple(map(int, k[1].split("."))))
added = srt([k for k in LN if k not in LO and part(k[1].split(".")[0]) != "VII"])
dropped = srt([k for k in LO if k not in LN and part(k[1].split(".")[0]) != "VII"])
renamed = [(k, LO[k], LN[k]) for k in LO if k in LN and LO[k] and LN[k] and LO[k] != LN[k] and part(k[1].split(".")[0]) != "VII"]
summary["statements"] = {"per_part": dict(per), "added": [" ".join(k) for k in added], "dropped": [" ".join(k) for k in dropped],
                         "renamed": [f"{' '.join(k)}: {o} -> {n}" for k, o, n in renamed]}
print("5. statements per Part (Oct, Nov):", dict(per)); print("   added:", summary["statements"]["added"], "| dropped:", summary["statements"]["dropped"], "| renamed:", summary["statements"]["renamed"])

# 6. citations from repeated-task sections ---------------------------------------------------------
REF = re.compile(r"(?:\b(?:Sections?|Theorems?|Lemmas?|Propositions?|Corollar(?:y|ies)|Definitions?|Remarks?)\s+|§\s*)(\d{1,3})(?:\.(\d{1,2}))?")
checks = {"oct27": [("11", "99"), ("12", "99"), ("11", "125"), ("45", "113"), ("45", "148"), ("42", "112"), ("42", "147")],
          "nov15": [("11", "99"), ("12", "99"), ("11", "119"), ("45", "113"), ("45", "135"), ("42", "112"), ("42", "134")]}
summary["same_task_citations"] = {}
for tag, P in checks.items():
    S = {u["num"]: u for u in json.loads((A / f"{tag}.units.json").read_text()) if u["kind"] == "section" and (u["num"] or "").isdigit()}
    for a, b in P:
        refs = [m.group(1) for m in REF.finditer(S[b]["text"])]
        row = {"cites_counterpart": refs.count(a), "to_parts_I_III": sum(int(x) <= 46 for x in refs), "total": len(refs)}
        summary["same_task_citations"][f"{tag} §{b}->§{a}"] = row
        print(f"6. {tag} §{b} -> §{a}: {row}")

# 7. exact error constants of the mass conventions ------------------------------------------------
def inverse(M):
    n = len(M); M = [row[:] + [F(int(i == j)) for j in range(n)] for i, row in enumerate(M)]
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c] != 0); M[c], M[p] = M[p], M[c]
        piv = M[c][c]; M[c] = [x / piv for x in M[c]]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c]; M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    return [row[n:] for row in M]
def constants(pairs):
    Am = [[F(1) if i in p else F(0) for i in range(6)] for p in pairs]
    AtA = [[sum(r[i] * r[j] for r in Am) for j in range(6)] for i in range(6)]
    inv = inverse(AtA)
    P = [[sum(inv[i][j] * Am[k][j] for j in range(6)) for k in range(len(pairs))] for i in range(6)]
    rowsum = [sum(abs(x) for x in P[i]) for i in range(6)]
    diff = max(sum(abs(P[a][k] - P[b][k]) for k in range(len(pairs))) for a in range(6) for b in range(6) if a != b)
    return [str(x) for x in rowsum], str(diff)
six = [(0, 1), (0, 2), (1, 2), (0, 3), (0, 4), (0, 5)]          # E = {12, 13, 23, 14, 15, 16}
summary["mass_constants"] = {"october_six_pairs": constants(six), "november_equal_weight_fit": constants(list(itertools.combinations(range(6), 2)))}
print("7. per-mass row sums and worst difference constant:", summary["mass_constants"])
(A / "summary.json").write_text(json.dumps(summary, indent=1, ensure_ascii=False))
