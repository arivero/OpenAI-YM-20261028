"""Draw a fixed-seed random sample of script attachments for visual checking.

For every sampled attachment (nucleus + sub/superscript or limit, as logged
by the extractor in the events file) a crop of the page is rendered and
stacked into numbered contact sheets; the extracted reading is written to a
listing with the same numbers.

usage: python3 sample_scripts.py DOC.pdf EVENTS.jsonl TAG OUTDIR
                                 [--n 60] [--limits 20] [--seed 20261127]
"""

import argparse
import json
import os
import random

import pymupdf
from PIL import Image, ImageDraw


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("pdf")
    ap.add_argument("events")
    ap.add_argument("tag")
    ap.add_argument("outdir")
    ap.add_argument("--n", type=int, default=60)
    ap.add_argument("--limits", type=int, default=20)
    ap.add_argument("--seed", type=int, default=20261127)
    ap.add_argument("--per-sheet", type=int, default=10)
    a = ap.parse_args()
    os.makedirs(a.outdir, exist_ok=True)
    ev = [json.loads(l) for l in open(a.events, encoding="utf-8")]
    scripts = [e for e in ev if e[0] == "script"]
    limits = [e for e in scripts if e[9] in ("lower", "upper")]
    rng = random.Random(a.seed)
    sample = rng.sample(scripts, a.n) + rng.sample(limits, min(a.limits, len(limits)))
    doc = pymupdf.open(a.pdf)
    crops = []
    lines = []
    for k, e in enumerate(sample, 1):
        _, page, x0, y0, x1, y1, owner, kind, txt, how = e
        rect = pymupdf.Rect(x0 - 28, y0 - 5, x1 + 28, y1 + 5)
        pix = doc[page - 1].get_pixmap(clip=rect, dpi=220)
        img = Image.frombytes("RGB", (pix.width, pix.height), pix.samples)
        crops.append((k, img))
        mark = "_" if kind == "sub" else "^"
        lines.append("#%d\tp.%d\t%s\t%s{%s}\t(%s)" % (k, page, owner, mark, txt, how))
    with open(os.path.join(a.outdir, "%s-list.txt" % a.tag), "w", encoding="utf-8") as f:
        f.write("\n".join(lines) + "\n")
    # contact sheets
    for s in range(0, len(crops), a.per_sheet):
        chunk = crops[s:s + a.per_sheet]
        w = max(img.width for _, img in chunk) + 70
        h = sum(img.height + 12 for _, img in chunk)
        sheet = Image.new("RGB", (w, h), "white")
        d = ImageDraw.Draw(sheet)
        yy = 0
        for k, img in chunk:
            d.text((4, yy + 4), "#%d" % k, fill=(200, 0, 0))
            sheet.paste(img, (64, yy))
            yy += img.height + 4
            d.line([(0, yy + 3), (w, yy + 3)], fill=(180, 180, 180))
            yy += 8
        sheet.save(os.path.join(a.outdir, "%s-sheet-%02d.png" % (a.tag, s // a.per_sheet + 1)))
    print("\n".join(lines))


if __name__ == "__main__":
    main()
