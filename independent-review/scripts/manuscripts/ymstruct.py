"""Section/subsection structure and token statistics of the two OpenAI informal manuscripts.

Input: the pdftotext -layout text of each PDF (identical to the page blocks of the existing .md
transcriptions) and the PDF outline (pypdf).  Output: analysis/<doc>.structure.json and .csv.
Tokens: o200k_base (tiktoken), counted on normalized text (running heads removed, runs of spaces
collapsed, ligatures expanded) and, for comparison, on the raw layout text.
Python 3 with pypdf and tiktoken.
"""
import os
from pathlib import Path
ROOT = Path(os.environ.get("YM_RELEASE", "."))          # directory holding the archive clones
A = Path(os.environ.get("YM_ANALYSIS", ROOT / "analysis"))  # outputs; pdftotext text in A / "text"
TXT = A / "text"
import csv, json, re, sys, unicodedata
from pathlib import Path
from pypdf import PdfReader
import tiktoken

ENC = tiktoken.get_encoding("o200k_base")
LIG = {"ﬀ": "ff", "ﬁ": "fi", "ﬂ": "fl", "ﬃ": "ffi", "ﬄ": "ffl"}
DOCS = {
    "oct27": ("OpenAI-informal-20261027/yang-mills-with-qcd-and-su5.pdf", "yang-mills-with-qcd-and-su5.txt"),
    "nov15": ("OpenAI-informal-20261115/continuum-yang-mills-theory.pdf", "continuum-yang-mills-theory.txt"),
}


def ntok(s):
    return len(ENC.encode(s, disallowed_special=()))


def norm_line(l):
    for k, v in LIG.items():
        l = l.replace(k, v)
    return re.sub(r"[ \t]+", " ", l.strip())


def key(s):
    s = unicodedata.normalize("NFKC", s)
    for k, v in LIG.items():
        s = s.replace(k, v)
    return re.sub(r"[^a-z0-9]+", "", s.lower())


def outline(pdf):
    r = PdfReader(pdf)
    out = []
    def walk(items, level):
        for it in items:
            if isinstance(it, list):
                walk(it, level + 1)
            else:
                out.append((level, it.title.strip(), r.get_destination_page_number(it)))
    walk(r.outline, 0)
    return out


def analyse(tag):
    pdf, txt = DOCS[tag]
    pages = (TXT / txt).read_text(encoding="utf-8").split("\f")
    if pages and not pages[-1].strip():
        pages = pages[:-1]
    # flat list of lines with (page, line) coordinates; mark running heads
    lines = []
    for pi, p in enumerate(pages):
        pl = p.split("\n")
        first = next((i for i, l in enumerate(pl) if l.strip()), None)
        for li, l in enumerate(pl):
            head = (li == first and re.fullmatch(r"\s*(?:\d+\s+)?[A-Z][A-Z0-9 ,:–—'’.-]{8,}(?:\s+\d+)?\s*", l) is not None)
            lines.append((pi, li, l, head))
    # locate outline headings at their line
    ol = outline(str(ROOT / pdf))
    marks = []   # (global line index, level, number, title)
    gidx = {}
    for gi, (pi, li, l, h) in enumerate(lines):
        gidx.setdefault(pi, []).append(gi)
    for level, title, page in ol:
        k = key(title)
        cands = [gi for p in (page, page + 1) for gi in gidx.get(p, []) if k and k[: min(len(k), 40)] in key(lines[gi][2])]
        if not cands:   # try the first words only (titles may wrap)
            kk = key(" ".join(title.split()[:4]))
            cands = [gi for p in (page, page + 1) for gi in gidx.get(p, []) if kk and kk in key(lines[gi][2])]
        gi = cands[0] if cands else gidx[page][0]
        m = re.match(r"(?:Part\s+([IVX]+)\.|(\d+)\.)", title)
        num = (m.group(1) or m.group(2)) if m else None
        marks.append({"line": gi, "kind": "part" if title.startswith("Part") else ("section" if level == 1 or (m and m.group(2)) else "other"),
                      "level": level, "num": num, "title": title, "page": page + 1, "located": bool(cands)})
    marks.sort(key=lambda d: d["line"])
    # subsections and sub-subsections inside numbered sections
    subs = []
    for i, mk in enumerate(marks):
        if mk["kind"] != "section" or not (mk["num"] or "").isdigit():
            continue
        end = marks[i + 1]["line"] if i + 1 < len(marks) else len(lines)
        n = mk["num"]; expect = 1
        for gi in range(mk["line"] + 1, end):
            l = lines[gi][2]
            m3 = re.match(rf"^({n})\.(\d+)\.(\d+)\.\s+([A-Z][^\n]*)", l)
            m2 = re.match(rf"^({n})\.(\d+)\.\s+([A-Z][^\n]*)", l)
            if m3:
                t = re.split(r"(?<=[a-z0-9)])\.\s", m3.group(4), maxsplit=1)[0]
                subs.append({"line": gi, "kind": "subsubsection", "num": f"{n}.{m3.group(2)}.{m3.group(3)}", "title": t[:100], "page": lines[gi][0] + 1, "parent": n})
            elif m2 and int(m2.group(2)) in (expect, expect + 1):
                t = re.split(r"(?<=[a-z0-9)])\.\s", m2.group(3), maxsplit=1)[0]
                subs.append({"line": gi, "kind": "subsection", "num": f"{n}.{m2.group(2)}", "title": t[:100], "page": lines[gi][0] + 1, "parent": n})
                expect = int(m2.group(2)) + 1
    allm = sorted(marks + subs, key=lambda d: d["line"])
    # text and tokens of each unit (from its heading to the next heading of any kind)
    def span_text(a, b, raw=False):
        if raw:
            return "\n".join(lines[g][2] for g in range(a, b))
        return "\n".join(norm_line(lines[g][2]) for g in range(a, b) if not lines[g][3] and lines[g][2].strip())
    for i, u in enumerate(allm):
        b = allm[i + 1]["line"] if i + 1 < len(allm) else len(lines)
        u["own_tokens"] = ntok(span_text(u["line"], b))
        u["own_tokens_raw"] = ntok(span_text(u["line"], b, raw=True))
        u["end_line"] = b
    # inclusive totals: section = own text before first subsection + its subsections
    for i, u in enumerate(allm):
        if u["kind"] in ("part", "section", "other"):
            nxt = next((allm[j]["line"] for j in range(i + 1, len(allm)) if allm[j]["kind"] in ("part", "section", "other") and
                        (u["kind"] != "part" or allm[j]["kind"] in ("part", "other"))), len(lines))
            u["total_tokens"] = ntok(span_text(u["line"], nxt))
            u["n_subsections"] = sum(1 for s in subs if u["line"] < s["line"] < nxt and s["kind"] == "subsection")
            u["text_end_line"] = nxt
    front = ntok(span_text(0, allm[0]["line"]))
    total_norm = ntok(span_text(0, len(lines)))
    total_raw = ntok(span_text(0, len(lines), raw=True))
    res = {"doc": tag, "pdf": pdf, "pages": len(pages), "front_matter_tokens": front, "total_tokens_normalized": total_norm,
           "total_tokens_raw_layout": total_raw, "units": allm,
           "unlocated_outline_entries": [m["title"] for m in marks if not m["located"]]}
    out = A
    (out / f"{tag}.structure.json").write_text(json.dumps(res, indent=1, ensure_ascii=False))
    with open(out / f"{tag}.structure.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.writer(f)
        w.writerow(["kind", "num", "title", "pdf_page", "own_tokens", "total_tokens", "n_subsections"])
        for u in allm:
            w.writerow([u["kind"], u.get("num"), u["title"], u["page"], u["own_tokens"], u.get("total_tokens", ""), u.get("n_subsections", "")])
    # export plain text per unit for the similarity analysis
    (out / f"{tag}.units.json").write_text(json.dumps([{"kind": u["kind"], "num": u.get("num"), "title": u["title"], "page": u["page"],
        "text": span_text(u["line"], u.get("text_end_line", u["end_line"])) if u["kind"] in ("section", "other", "part") else span_text(u["line"], u["end_line"])}
        for u in allm], ensure_ascii=False))
    return res


if __name__ == "__main__":
    for tag in DOCS:
        r = analyse(tag)
        units = r["units"]
        kinds = {}
        for u in units:
            kinds[u["kind"]] = kinds.get(u["kind"], 0) + 1
        print(tag, "| pages", r["pages"], "| units", kinds, "| tokens normalized", r["total_tokens_normalized"], "| raw", r["total_tokens_raw_layout"],
              "| front", r["front_matter_tokens"], "| unlocated", r["unlocated_outline_entries"][:5])
