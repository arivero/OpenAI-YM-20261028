"""Sentence-level comparison of the 27 October and 15 November manuscripts (Python 3 standard library).

Sections are paired as in duplication.json (title match, else content containment > 0.3).
Inside a pair, sentences are aligned with difflib; replaced sentences get a word diff [-old-]{+new+}.
A replaced sentence whose only change is digits is classed as renumbering.
Glyph normalization (norm): prime -> 0, negated relation -> 6=, ell -> backtick, applied to both sides before alignment;
November's text layer has these misreadings because CMMI8/CMSY8 lack ToUnicode maps.
Usage: python3 ymdiff.py            -> statistics, writes analysis/version_diff.json
       python3 ymdiff.py OLD NEW     -> word diff of one section pair (section numbers)
       python3 ymdiff.py front       -> word diff of the front matter (title page and abstract)
"""
import os
from pathlib import Path
ROOT = Path(os.environ.get("YM_RELEASE", "."))          # directory holding the archive clones
A = Path(os.environ.get("YM_ANALYSIS", ROOT / "analysis"))  # outputs; pdftotext text in A / "text"
TXT = A / "text"
import json, re, sys, difflib, collections
from pathlib import Path

def sents(text):
    t = re.sub(r"\[U\+00[0-9A-F]{2}\]", "¿", text)
    t = " ".join(l for l in t.split("\n") if not re.fullmatch(r"\s*\d+\s*", l))
    t = re.sub(r"(\w)- (\w)", r"\1\2", t)
    t = re.sub(r"\s+", " ", t)
    return [s.strip() for s in re.split(r"(?<=[.!?])\s+(?=[A-Z(§])", t) if s.strip()]

def wdiff(a, b, ctx=5):
    wa, wb = a.split(), b.split()
    out = []
    for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, wa, wb, autojunk=False).get_opcodes():
        if op == "equal":
            seg = wa[i1:i2]
            out.append(" ".join(seg) if len(seg) <= 2 * ctx else " ".join(seg[:ctx]) + " … " + " ".join(seg[-ctx:]))
        else:
            if i2 > i1: out.append("[-" + " ".join(wa[i1:i2]) + "-]")
            if j2 > j1: out.append("{+" + " ".join(wb[j1:j2]) + "+}")
    return " ".join(out)

def norm(s):
    """Map October glyphs to the forms November's text layer gives them, so extraction differences do not count as edits."""
    s = s.replace("\u2032", "0").replace("\u0338=", "6=").replace("\u2260", "6=").replace("\u2113", "`").replace("\u0338", "6")
    return re.sub(r"\s+", " ", s)

def compare(ta, tb):
    ra, rb = sents(ta), sents(tb)
    sa, sb = [norm(s) for s in ra], [norm(s) for s in rb]
    ops = []
    st = collections.Counter()
    for op, i1, i2, j1, j2 in difflib.SequenceMatcher(None, sa, sb, autojunk=False).get_opcodes():
        if op == "equal":
            st["same_sentences"] += i2 - i1; continue
        A_, B_ = sa[i1:i2], sb[j1:j2]
        used = set()
        for a in A_:
            best, br = None, 0.0
            for k, b in enumerate(B_):
                if k in used: continue
                r = difflib.SequenceMatcher(None, a.split(), b.split(), autojunk=False).ratio()
                if r > br: best, br = k, r
            if best is not None and br >= 0.5:
                used.add(best); b = B_[best]
                kind = "renumbering" if re.sub(r"\d+", "#", a) == re.sub(r"\d+", "#", b) else "edited"
                st[kind] += 1; ops.append((kind, a, b))
            else:
                st["deleted"] += 1; st["deleted_words"] += len(a.split()); ops.append(("deleted", a, ""))
        for k, b in enumerate(B_):
            if k not in used:
                st["inserted"] += 1; st["inserted_words"] += len(b.split()); ops.append(("inserted", "", b))
    st["old_sentences"], st["new_sentences"] = len(sa), len(sb)
    return st, ops

def units(tag):
    return {u["num"]: u for u in json.loads((A / f"{tag}.units.json").read_text()) if u["kind"] == "section" and (u["num"] or "").isdigit()}

def front(tag, fname):
    S = json.loads((A / f"{tag}.structure.json").read_text())["units"]
    pages = (TXT / fname).read_text(encoding="utf-8").split("\f")
    first = S[0]["page"]
    return "\n".join(pages[: first - 1]) + "\n" + "\n".join(pages[first - 1].split("\n")[:5])

def show(st, ops, limit=60000):
    print(dict(st)); n = 0
    for kind, a, b in ops:
        if kind == "renumbering": continue
        line = {"edited": lambda: "~ " + wdiff(a, b), "deleted": lambda: "- " + a, "inserted": lambda: "+ " + b}[kind]()
        print(line[:1500]); n += len(line)
        if n > limit: print("[output truncated]"); break

if __name__ == "__main__":
    old, new = units("oct27"), units("nov15")
    if len(sys.argv) == 3:
        show(*compare(old[sys.argv[1]]["text"], new[sys.argv[2]]["text"]))
    elif len(sys.argv) == 2 and sys.argv[1] == "front":
        show(*compare(front("oct27", "yang-mills-with-qcd-and-su5.txt"), front("nov15", "continuum-yang-mills-theory.txt")))
    else:
        V = json.loads((A / "duplication.json").read_text())["version"]
        rows = []
        for r in V:
            if r.get("old") and r.get("new"):
                st, ops = compare(old[r["old"]]["text"], new[r["new"]]["text"])
                rows.append({**{k: r[k] for k in ("old", "new", "old_title", "new_title", "old_part", "new_part")}, **st,
                             "ops": [o for o in ops if o[0] != "renumbering"]})
            else:
                rows.append({k: r.get(k) for k in ("old", "new", "old_title", "new_title", "status", "new_part")})
        (A / "version_diff.json").write_text(json.dumps(rows, indent=1, ensure_ascii=False))
        tot = collections.Counter()
        for r in rows:
            for k in ("same_sentences", "renumbering", "edited", "deleted", "inserted", "deleted_words", "inserted_words"):
                tot[k] += r.get(k, 0)
        print("all matched pairs:", dict(tot))
        byp = collections.defaultdict(collections.Counter)
        for r in rows:
            if r.get("old") and r.get("new"):
                c = byp[r["old_part"]]; c["pairs"] += 1
                for k in ("same_sentences", "renumbering", "edited", "deleted", "inserted", "inserted_words", "deleted_words"):
                    c[k] += r.get(k, 0)
                c["untouched"] += (r.get("edited", 0) + r.get("deleted", 0) + r.get("inserted", 0) == 0)
        for p, c in byp.items():
            print(f"  {p:9s} pairs {c['pairs']:3d} untouched-or-renumbered {c['untouched']:3d} | sentences same {c['same_sentences']:5d} renum {c['renumbering']:4d} edited {c['edited']:4d} del {c['deleted']:4d} ins {c['inserted']:4d} | words -{c['deleted_words']} +{c['inserted_words']}")
        print("largest changes (inserted+deleted words):")
        for r in sorted([r for r in rows if r.get("old") and r.get("new")], key=lambda r: -(r.get("inserted_words", 0) + r.get("deleted_words", 0)))[:22]:
            print(f"  §{r['old']}->§{r['new']} {r['old_title'][:52]:54s} edited {r.get('edited',0):3d} del {r.get('deleted',0):3d}/{r.get('deleted_words',0):5d}w ins {r.get('inserted',0):3d}/{r.get('inserted_words',0):5d}w of {r['old_sentences']}->{r['new_sentences']}")
        print("unmatched:", [(r.get("old"), r.get("new"), (r.get("old_title") or r.get("new_title"))[:40]) for r in rows if not (r.get("old") and r.get("new"))][:70])
