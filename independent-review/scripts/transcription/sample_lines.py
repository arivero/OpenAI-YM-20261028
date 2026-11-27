"""Draw a fixed-seed random sample of whole typeset lines that contain at
least MIN script marks, render each line, and list its v2 reading.

usage: python3 sample_lines.py DOC.pdf TAG OUTDIR [--n 12] [--min 3] [--seed S]
"""

import argparse
import collections
import os
import random

import pymupdf
from PIL import Image, ImageDraw

import fontinfo
import pagetext
from transcribe import Stats


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("pdf")
    ap.add_argument("tag")
    ap.add_argument("outdir")
    ap.add_argument("--n", type=int, default=12)
    ap.add_argument("--min", type=int, default=3)
    ap.add_argument("--seed", type=int, default=7)
    a = ap.parse_args()
    os.makedirs(a.outdir, exist_ok=True)
    doc = pymupdf.open(a.pdf)
    fonts = fontinfo.load_fonts(doc)
    rng = random.Random(a.seed)
    picked = []
    tries = 0
    while len(picked) < a.n and tries < 400:
        tries += 1
        pno = rng.randrange(3, doc.page_count - 2)
        rows = pagetext.page_rows(doc[pno - 1], fonts, Stats(), page_no=pno)
        cand = [r for r in rows if r.kind == "line" and
                r.text.count("_{") + r.text.count("^{") >= a.min]
        if not cand:
            continue
        r = rng.choice(cand)
        items = [it for it in r.line.items if not it.is_rule]
        if not items:
            continue
        x0 = min(it.vx0 for it in items) - 6
        x1 = max(it.vx1 for it in items) + 6
        y0 = min(it.vy0 for it in items) - 4
        y1 = max(it.vy1 for it in items) + 4
        picked.append((pno, (x0, y0, x1, y1), r.text.strip()))
    sheets = []
    lines = []
    for k, (pno, bb, text) in enumerate(picked, 1):
        pix = doc[pno - 1].get_pixmap(clip=pymupdf.Rect(*bb), dpi=170)
        img = Image.frombytes("RGB", (pix.width, pix.height), pix.samples)
        sheets.append((k, img))
        lines.append("#%d\tp.%d\t%s" % (k, pno, text))
    with open(os.path.join(a.outdir, "%s-lines.txt" % a.tag), "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    for s in range(0, len(sheets), 4):
        chunk = sheets[s:s + 4]
        w = max(img.width for _, img in chunk) + 60
        h = sum(img.height + 14 for _, img in chunk)
        sheet = Image.new("RGB", (w, h), "white")
        d = ImageDraw.Draw(sheet)
        yy = 0
        for k, img in chunk:
            d.text((4, yy + 4), "#%d" % k, fill=(200, 0, 0))
            sheet.paste(img, (56, yy))
            yy += img.height + 6
            d.line([(0, yy + 3), (w, yy + 3)], fill=(180, 180, 180))
            yy += 8
        sheet.save(os.path.join(a.outdir, "%s-lines-%02d.png" % (a.tag, s // 4 + 1)))
    print("\n".join(lines))


if __name__ == "__main__":
    main()
