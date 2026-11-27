"""Per-glyph font information read from the embedded font programs.

For every embedded Type 1C (CFF) font the extractor needs, for each glyph id
(the ``gid`` reported by MuPDF's text trace):

* the glyph name (CFF charset),
* the character code (inverse of the CFF built-in encoding; simple fonts only),
* the glyph's ink bounding box in text space (1/1000 em), and its advance.

CID-keyed Latin Modern text fonts carry ToUnicode maps; for them only the
glyph name and bounds are recorded.
"""

import io

from fontTools.cffLib import CFFFontSet
from fontTools.pens.boundsPen import BoundsPen


class FontInfo:
    __slots__ = ("name", "simple", "names", "codes", "bounds", "widths",
                 "scale", "has_tounicode")

    def __init__(self, name, simple, names, codes, bounds, widths, scale,
                 has_tounicode):
        self.name = name
        self.simple = simple
        self.names = names        # gid -> glyph name
        self.codes = codes        # gid -> code (simple fonts) or None
        self.bounds = bounds      # gid -> (xmin, ymin, xmax, ymax) in em/1000
        self.widths = widths      # gid -> advance in em/1000
        self.scale = scale        # FontMatrix scale (0.001 for these fonts)
        self.has_tounicode = has_tounicode


def _strip_subset(basefont):
    name = basefont.lstrip("/")
    if len(name) > 7 and name[6] == "+":
        name = name[7:]
    return name


def load_fonts(doc):
    """Return {font name as reported by MuPDF: FontInfo}."""
    fonts = {}
    for xref in range(1, doc.xref_length()):
        try:
            if doc.xref_get_key(xref, "Type")[1] != "/Font":
                continue
        except Exception:
            continue
        subtype = doc.xref_get_key(xref, "Subtype")[1]
        if subtype not in ("/Type1", "/Type0"):
            continue
        base = _strip_subset(doc.xref_get_key(xref, "BaseFont")[1])
        has_tu = doc.xref_get_key(xref, "ToUnicode")[0] == "xref"
        _name, _ext, _typ, buf = doc.extract_font(xref)
        if not buf:
            continue
        cff = CFFFontSet()
        cff.decompile(io.BytesIO(buf), None)
        top = cff[cff.fontNames[0]]
        charset = list(top.charset)
        fm = getattr(top, "FontMatrix", [0.001, 0, 0, 0.001, 0, 0])
        scale = fm[0]
        cs = top.CharStrings
        bounds, widths = [], []
        for gname in charset:
            try:
                pen = BoundsPen(cs)
                cs[gname].draw(pen)
                b = pen.bounds
                w = cs[gname].width
            except Exception:
                b, w = None, None
            bounds.append(b)
            widths.append(w)
        if subtype == "/Type1":
            enc = top.Encoding
            if isinstance(enc, str):
                enc = None
            name2code = {}
            if enc:
                for code, gname in enumerate(enc):
                    if gname != ".notdef" and gname not in name2code:
                        name2code[gname] = code
            codes = [name2code.get(g) for g in charset]
            key = base
            simple = True
        else:
            # CID-keyed: MuPDF reports the CID as "gid"; re-index by CID.
            bycid = {}
            for idx, gname in enumerate(charset):
                if gname.startswith("cid"):
                    bycid[int(gname[3:])] = idx
                elif gname == ".notdef":
                    bycid[0] = idx
            n = max(bycid) + 1 if bycid else 0
            names2 = [None] * n
            bounds2 = [None] * n
            widths2 = [None] * n
            for cid, idx in bycid.items():
                names2[cid] = charset[idx]
                bounds2[cid] = bounds[idx]
                widths2[cid] = widths[idx]
            charset, bounds, widths = names2, bounds2, widths2
            codes = [None] * len(charset)
            key = base[:-len("-Identity-H")] if base.endswith("-Identity-H") else base
            simple = False
        fonts[key] = FontInfo(key, simple, charset, codes, bounds, widths,
                              scale, has_tu)
    return fonts
