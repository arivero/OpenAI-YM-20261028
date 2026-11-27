"""Check glyphtables against the built-in encodings of the embedded fonts.

For every simple (Type 1C) font embedded in the given PDFs whose name maps to
a table, every (code, glyph name) pair of the font's built-in encoding is
compared with the table row for that code.  Prints totals and any mismatch
or missing row.

usage: python3 verify_tables.py A.pdf [B.pdf ...]
"""

import sys

import pymupdf

import fontinfo
import glyphtables as gt


def main():
    total = 0
    bad = []
    fonts_seen = set()
    for path in sys.argv[1:]:
        doc = pymupdf.open(path)
        fonts = fontinfo.load_fonts(doc)
        for name, fi in sorted(fonts.items()):
            table, fam = gt.table_for_font(name)
            if table is None or not fi.simple:
                continue
            fonts_seen.add(name)
            for gid, gname in enumerate(fi.names):
                code = fi.codes[gid]
                if code is None or gname == ".notdef":
                    continue
                total += 1
                ent = table.get(code)
                if ent is None:
                    bad.append((path.rsplit("/", 1)[-1], name, "%02X" % code, gname, "missing row"))
                elif ent[0] != gname:
                    bad.append((path.rsplit("/", 1)[-1], name, "%02X" % code, gname, "table says " + ent[0]))
    print("fonts checked: %d (%s)" % (len(fonts_seen), ", ".join(sorted(fonts_seen))))
    print("encoding slots checked: %d; mismatches or missing rows: %d" % (total, len(bad)))
    for b in bad:
        print("  ", b)


if __name__ == "__main__":
    main()
