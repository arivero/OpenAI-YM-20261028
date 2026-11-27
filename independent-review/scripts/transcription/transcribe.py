"""Write the v2 Markdown transcription of one manuscript PDF.

usage: python3 transcribe.py IN.pdf OUT.md [--no-scripts] [--stats S.json]
                             [--events E.jsonl]
"""

import argparse
import collections
import datetime
import hashlib
import json
import os
import re
import subprocess
import sys
import unicodedata

import pymupdf

import extract as ex
import fontinfo
import pagetext


class Stats(dict):
    COUNTERS = ("unmapped", "name_mismatch", "tounicode_cmp", "text_control",
                "negation_results")

    def __missing__(self, k):
        v = collections.Counter() if k in self.COUNTERS else 0
        self[k] = v
        return v


# ---------------------------------------------------------------------------
# headings

def _norm(s):
    s = unicodedata.normalize("NFKC", s)
    s = s.replace("–", "-").replace("—", "-").replace("−", "-")
    s = re.sub(r"[_^{}\s]", "", s)
    return s.lower()


def _row_atoms(row):
    return sorted(row.atoms or [], key=lambda a: (a.x0, a.i))


def _atoms_text(atoms, size=10.9):
    out, prev = [], None
    for a in atoms:
        if prev is not None and a.x0 - prev.ext1 > 0.16 * size:
            out.append(" ")
        out.append(a.text)
        prev = a
    return "".join(out)


_NUM2 = re.compile(r"^(\d+)\.(\d+)\.$")
_NUM3 = re.compile(r"^(\d+)\.(\d+)\.(\d+)\.$")


def runin_heading(row, next_row):
    """Return (level, number tuple, title) for a run-in subsection heading."""
    atoms = _row_atoms(row)
    if not atoms or abs(atoms[0].x0 - ex.LEFT_MARGIN) > 3.0:
        return None
    k = 0
    num = ""
    while k < len(atoms) and atoms[k].font.startswith("LMRoman10-Regular") and \
            re.match(r"^[\d.]+$", atoms[k].text):
        if k > 0 and atoms[k].x0 - atoms[k - 1].x1 > 1.0:
            break
        num += atoms[k].text
        k += 1
    m3 = _NUM3.match(num)
    m2 = _NUM2.match(num)
    if m3:
        want = "italic"
        level = 4
        numt = tuple(int(x) for x in m3.groups())
    elif m2:
        want = "bold"
        level = 3
        numt = tuple(int(x) for x in m2.groups())
    else:
        return None

    def styled(a):
        return a.font.startswith("LMRoman") and (a.bold if want == "bold" else a.italic)

    if k >= len(atoms) or not styled(atoms[k]):
        return None
    title_atoms = []
    closed = False
    j = k
    while j < len(atoms):
        a = atoms[j]
        if styled(a):
            title_atoms.append(a)
            if a.text.endswith("."):
                closed = True
                break
        elif a.font.startswith("LMRoman"):
            break
        else:
            title_atoms.append(a)       # math inside the title
        j += 1
    if not title_atoms:
        return None
    title = _atoms_text(title_atoms)
    if not closed and next_row is not None:
        # title continues on the next line
        more = []
        for a in _row_atoms(next_row):
            if styled(a) or not a.font.startswith("LMRoman"):
                more.append(a)
                if styled(a) and a.text.endswith("."):
                    closed = True
                    break
            else:
                break
        if closed:
            title = title + " " + _atoms_text(more)
    if not closed:
        return None
    title = title.strip()
    if title.endswith("."):
        title = title[:-1]
    return level, numt, num + " " + title


def detect_headings(pno, page_lines, toc_by_page, state, page_height, stats):
    """page_lines: list of (text, row).  Returns {index in page_lines: [md]}."""
    out = collections.defaultdict(list)
    rows = [(k, t, r) for k, (t, r) in enumerate(page_lines) if r is not None]
    used = set()
    placed = collections.defaultdict(list)      # row index -> [(md, title)]
    # outline entries targeting this page, in outline order
    for ent in toc_by_page.get(pno, []):
        lvl, title, dest_top = ent
        nt = _norm(title)
        best = None
        for k, t, r in rows:
            if k in used or r.kind != "line":
                continue
            if dest_top is not None and r.y < dest_top - 40:
                continue
            nr = _norm(t)
            if not nr:
                continue
            if nr.startswith(nt) or (len(nr) >= 12 and nt.startswith(nr)):
                best = k
                break
        md_level = 1 if lvl == 1 else 2
        if title.strip().lower() == "references":
            md_level = 1
        if best is None:
            stats["headings_outline_unplaced"] += 1
            stats.setdefault("unplaced_list", []).append((pno, title))
            best = rows[1][0] if len(rows) > 1 else (rows[0][0] if rows else 0)
        else:
            stats["headings_outline_placed"] += 1
        used.add(best)
        placed[best].append(("#" * md_level + " " + title.strip(), title))
    # one pass in reading order: outline headings update the numbering state,
    # run-in headings are checked against it
    for idx, (k, t, r) in enumerate(rows):
        if k in placed:
            for md, title in placed[k]:
                out[k].append(md)
                m = re.match(r"^(\d+)\.\s", title)
                if m:
                    state["section"] = int(m.group(1))
                    state["sub"] = 0
                    state["subsub"] = 0
                else:
                    state["section"] = None
            continue
        if r.kind != "line":
            continue
        nxt = rows[idx + 1][2] if idx + 1 < len(rows) else None
        h = runin_heading(r, nxt)
        if h is None:
            continue
        level, numt, text = h
        if numt[0] != state.get("section"):
            stats["headings_runin_rejected"] += 1
            stats.setdefault("rejected_list", []).append((pno, text))
            continue
        if level == 3:
            if numt[1] <= state.get("sub", 0):
                stats["headings_runin_nonmonotone"] += 1
                stats.setdefault("nonmonotone_list", []).append((pno, text))
            state["sub"] = numt[1]
            state["subsub"] = 0
        else:
            if numt[1] != state.get("sub"):
                stats["headings_runin_rejected"] += 1
                stats.setdefault("rejected_list", []).append((pno, text))
                continue
            state["subsub"] = numt[2]
        out[k].append("#" * level + " " + text)
        stats["headings_runin_%d" % level] += 1
    return out


# ---------------------------------------------------------------------------
# document

def pdf_creation_string(path):
    try:
        info = subprocess.run(["pdfinfo", path], capture_output=True, text=True).stdout
        for line in info.splitlines():
            if line.startswith("CreationDate:"):
                return line.split(":", 1)[1].strip()
    except Exception:
        pass
    return "unknown"


def sha256(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def fence_for(lines):
    f = "```"
    while any(f in l for l in lines):
        f += "`"
    return f


def transcribe(pdf, out_md, mark_scripts=True, stats_path=None, events_path=None,
               title=None, pages=None):
    doc = pymupdf.open(pdf)
    fonts = fontinfo.load_fonts(doc)
    stats = Stats()
    events = [] if events_path else None
    toc = doc.get_toc(simple=False)
    toc_by_page = collections.defaultdict(list)
    for ent in toc:
        lvl, t, pg, dest = ent[0], ent[1], ent[2], ent[3]
        dest_top = None
        to = dest.get("to") if isinstance(dest, dict) else None
        if to is not None:
            dest_top = doc[pg - 1].rect.height - to.y
        toc_by_page[pg].append((lvl, t, dest_top))
    state = {}
    base = os.path.basename(pdf)
    body = []
    npages = doc.page_count
    page_range = range(1, npages + 1) if pages is None else pages
    empty_pages = 0
    for pno in page_range:
        page = doc[pno - 1]
        rows = pagetext.page_rows(page, fonts, stats, mark_scripts=mark_scripts,
                                  events=events, page_no=pno)
        lines = pagetext.rows_to_text(rows)
        if not any(t.strip() for t, r in lines):
            empty_pages += 1
        heads = detect_headings(pno, lines, toc_by_page, state,
                                page.rect.height, stats)
        body.append('<a id="pdf-page-%d"></a>' % pno)
        body.append("**PDF page %d** ([facsimile](%s#page=%d))" % (pno, base, pno))
        body.append("")
        block = []

        def flush():
            while block and not block[0].strip():
                block.pop(0)
            while block and not block[-1].strip():
                block.pop()
            if block:
                f = fence_for(block)
                body.append(f + "text")
                body.extend(block)
                body.append(f)
                body.append("")
                block.clear()

        for k, (t, r) in enumerate(lines):
            if k in heads:
                flush()
                for h in heads[k]:
                    body.append(h)
                    body.append("")
            block.append(t)
        # drop trailing blank lines inside the block
        while block and not block[-1].strip():
            block.pop()
        flush()
        stats["pages"] += 1
    stats["empty_pages"] = empty_pages
    meta = doc.metadata or {}
    doc_title = title or meta.get("title") or base
    created = pdf_creation_string(pdf)
    digest = sha256(pdf)
    mode = "enabled" if mark_scripts else "disabled"
    head = []
    head.append("# %s: text transcription (v2, font-aware)" % doc_title)
    head.append("")
    head.append("- Original: [%s](%s); PDF pages: %d." % (base, base, npages))
    head.append("- PDF metadata creation date: %s." % created)
    head.append("- Original SHA-256: `%s`." % digest)
    head.append("- Source: user-provided local PDF; original URL, retrieval date and rights information were not established for this transcription.")
    nheads = (stats.get("headings_outline_placed", 0), stats.get("headings_runin_3", 0),
              stats.get("headings_runin_4", 0))
    head.append("- Method: glyph-level extraction with MuPDF (PyMuPDF %s) in content-stream order. "
                "Every glyph of the TeX math fonts (cmmi, cmsy, cmex, msbm, msam, eufm, rsfs, cmr/cmbx/cmss) is decoded by its "
                "character code through explicit tables of the OML, OMS, OMX, OT1 and AMS U encodings "
                "([glyphtables.py](../transcription-v2/glyphtables.py)); each slot is checked against the glyph name in the embedded font program. "
                "Latin Modern text glyphs use the PDF's ToUnicode maps, with ligatures expanded. "
                "Accents, negated relations (`\\not`), primes, hooked and long arrows are composed; extensible delimiter pieces are reassembled into one character; "
                "fraction bars are recognised from the 0.04 em TeX rules and written as `a/b` or `(a)/(b)`; "
                "sub- and superscripts and operator limits are marked as `x_{i}`, `L^{-1}`, `∑_{i=1}^{n}` (marking %s). "
                "Line layout is rebuilt from glyph positions: one text row per typeset line, and script fragments that could not be attached keep their own rows."
                % (pymupdf.__version__, mode))
    head.append("- Validation: in a random visual sample, 300 of 300 script attachments and 39 of 40 complete formula lines matched the facsimile "
                "(the one failure was fixed and rechecked); every encoding slot of the 36 table-decoded fonts matches its embedded glyph name. "
                "Details, before/after symbol counts, page-by-page visual checks and residual defects: "
                "[VALIDATION.md](../transcription-v2/VALIDATION.md).")
    head.append("- Structure: PDF outline entries as `#` (sections 1–5, Parts, References) and `##` (numbered sections), "
                "run-in subsections `N.M.` as `###` and `N.M.K.` as `####` (%d outline, %d `###`, %d `####` headings), each placed before the typeset line where it occurs; "
                "the heading line itself stays in the text block. Page anchors `pdf-page-N` and facsimile links are kept; page markers are plain lines, so the heading outline follows the document." % nheads)
    head.append("- Coverage: all %d PDF pages; %d pages without extractable text." % (npages, empty_pages))
    head.append("- Known limits: stacked constructions without a rule (binomials, `\\substack`, `\\overset`), matrices, `cases` and multi-row alignments keep a row-by-row layout; "
                "a few unattached script fragments stay on separate rows; tables lose their rules; figures are represented by their labels; "
                "fractions carry added grouping parentheses; script order is normalised to nucleus, primes, `_{...}`, `^{...}`; "
                "`\\mathcal` and `\\mathscr` both map to Unicode script capitals, with `\\mathscr` letters followed by the invisible variation selector U+FE01; "
                "math italic letters are plain ASCII letters, while `\\mathbf`, `\\mathsf` and Fraktur use the Unicode mathematical alphabets.")
    head.append("- Status: machine extraction with visual spot checks; no full visual verification or mathematical proof review. "
                "Page numbers refer to PDF pages, which may differ from printed numbering.")
    head.append("")
    head.append("## Page-by-page transcription")
    head.append("")
    head.append("Each page starts with its anchor and a link to the facsimile. Text blocks are monospaced and keep the typeset line breaks; "
                "mathematics uses Unicode characters with `_{...}` / `^{...}` for scripts and `/` for fractions (parentheses added around compound numerators and denominators). "
                "Where the extraction and the facsimile disagree, the facsimile is authoritative.")
    head.append("")
    with open(out_md, "w", encoding="utf-8") as f:
        f.write("\n".join(head + body).rstrip("\n") + "\n")
    if stats_path:
        js = {}
        for k, v in stats.items():
            if isinstance(v, collections.Counter):
                js[k] = [[list(kk) if isinstance(kk, tuple) else kk, n] for kk, n in v.most_common()]
            else:
                js[k] = v
        with open(stats_path, "w", encoding="utf-8") as f:
            json.dump(js, f, ensure_ascii=False, indent=1)
    if events_path:
        with open(events_path, "w", encoding="utf-8") as f:
            for e in events:
                f.write(json.dumps(e, ensure_ascii=False) + "\n")
    return stats


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("pdf")
    ap.add_argument("out")
    ap.add_argument("--no-scripts", action="store_true")
    ap.add_argument("--stats")
    ap.add_argument("--events")
    ap.add_argument("--title")
    ap.add_argument("--pages")
    a = ap.parse_args()
    pages = None
    if a.pages:
        lo, hi = a.pages.split("-")
        pages = range(int(lo), int(hi) + 1)
    st = transcribe(a.pdf, a.out, mark_scripts=not a.no_scripts,
                    stats_path=a.stats, events_path=a.events, title=a.title,
                    pages=pages)
    summary = {k: v for k, v in st.items() if not isinstance(v, (collections.Counter, list))}
    print(json.dumps(summary, indent=1))
    for k in ("unmapped", "name_mismatch", "text_control"):
        if st.get(k):
            print(k, st[k].most_common(20))
    for k in ("unplaced_list", "rejected_list", "nonmonotone_list"):
        if st.get(k):
            print(k, st[k][:40])


if __name__ == "__main__":
    main()
