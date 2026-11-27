r"""Font-aware page extractor for the two LaTeX/xdvipdfmx manuscripts.

Pipeline for one page
---------------------
1. ``read_page``: every glyph from MuPDF's text trace, in content-stream
   order, with font, size, origin, advance and ink box (from the embedded
   font program).  Math fonts are decoded by character code through the
   tables in ``glyphtables``; Latin Modern text fonts through their ToUnicode
   maps (MuPDF), with ligatures expanded.  Stroked TeX rules (fraction bars,
   radical bars, overlines, table rules) are read from the page drawings and
   interleaved by sequence number.
2. ``compose``: glyph-level compositions - accent over nucleus, \not over a
   relation, \mapsto, hooked and long arrows.
3. ``classify_rules``: fraction / radical / overline / underline bars,
   decided from the stream neighbours of each rule (TeX writes numerator,
   rule, denominator contiguously).
4. ``build_lines``: main baselines are baseline clusters holding text-size
   glyphs; cmex glyphs and fractions join the line whose math axis they
   centre on; the remaining (script-size) glyphs join the line of their
   stream neighbours.
5. ``Linearizer``: per line, base atoms in x order; off-baseline excursions
   are attached to their nucleus as ``_{...}`` / ``^{...}`` (stream order:
   scripts follow the nucleus, an upper limit precedes its operator, a lower
   limit follows it), fractions become ``a/b`` or ``(a)/(b)``.  With
   ``mark_scripts=False`` excursions are kept as separate layout rows.
"""

import collections
import re

import glyphtables as gt

LEFT_MARGIN = 70.866
PITCH = 4.8          # bp per output column for indentation and wide gaps


# ---------------------------------------------------------------------------
# items

class Glyph:
    __slots__ = ("i", "ch", "font", "fam", "code", "gname", "kind", "size",
                 "x0", "x1", "y", "vx0", "vy0", "vx1", "vy1", "bold",
                 "italic", "caps", "line", "frac", "dead", "pre", "post",
                 "piece", "is_rule")

    def __init__(self):
        self.is_rule = False
        self.line = None
        self.frac = None
        self.dead = False
        self.pre = ""
        self.post = ""
        self.piece = None

    @property
    def cx(self):
        return 0.5 * (self.vx0 + self.vx1)

    @property
    def cy(self):
        return 0.5 * (self.vy0 + self.vy1)

    def __repr__(self):
        return "G(%r %s %.1f @%.2f,%.2f)" % (self.ch, self.font, self.size,
                                              self.x0, self.y)


class Rule:
    __slots__ = ("i", "x0", "x1", "y", "w", "vertical", "role", "num", "den",
                 "content", "radical", "line", "frac", "dead", "is_rule",
                 "vx0", "vx1", "vy0", "vy1", "size")

    def __init__(self):
        self.is_rule = True
        self.role = "other"
        self.num = self.den = self.content = None
        self.radical = None
        self.line = None
        self.frac = None
        self.dead = False
        self.size = 0.0

    @property
    def cx(self):
        return 0.5 * (self.x0 + self.x1)

    def __repr__(self):
        return "R(%s %.1f-%.1f @%.2f)" % (self.role, self.x0, self.x1, self.y)


# ---------------------------------------------------------------------------
# 1. reading

def read_page(page, fonts, stats):
    entries = []          # (seqno, sub, item)
    sub = 0
    prev = None
    for span in page.get_texttrace():
        fname = span["font"]
        size = span["size"]
        seq = span["seqno"]
        fi = fonts.get(fname)
        table, fam = gt.table_for_font(fname)
        if table is not None and (fi is None or not fi.simple):
            table = None
        bold = "Bold" in fname
        italic = "Italic" in fname
        caps = "Caps" in fname
        for (u, gid, org, bb) in span["chars"]:
            if gid == -1 and prev is not None:
                # MuPDF emits the 2nd.. characters of a multi-character
                # ToUnicode mapping (ligatures) as zero-width followers.
                prev.ch += gt.LIGATURES.get(chr(u), chr(u))
                stats["ligature_followers"] += 1
                continue
            g = Glyph()
            g.font = fname
            g.size = size
            g.x0 = org[0]
            g.y = org[1]
            g.x1 = max(bb[2], org[0])
            g.bold, g.italic, g.caps = bold, italic, caps
            g.code = None
            g.gname = None
            g.kind = None
            if table is not None:
                g.fam = fam
                code = fi.codes[gid] if 0 <= gid < len(fi.codes) else None
                gname = fi.names[gid] if 0 <= gid < len(fi.names) else None
                g.code, g.gname = code, gname
                ent = table.get(code) if code is not None else None
                if ent is None:
                    g.ch = "[?%s:%s]" % (fname, "%02X" % code if code is not None else "gid%d" % gid)
                    stats["unmapped"][(fname, code, gname)] += 1
                else:
                    exp_name, uni, kind = ent
                    if exp_name != gname:
                        stats["name_mismatch"][(fname, code, exp_name, gname)] += 1
                    g.ch = uni
                    g.kind = kind
                    if fam == "oms" and 0x41 <= code <= 0x5A:
                        g.ch = uni + gt.CAL_VARIANT
                    elif fam == "rsfs":
                        g.ch = uni + gt.SCR_VARIANT
                    if fi.has_tounicode:
                        stats["tounicode_cmp"][(fname, code, chr(u), g.ch)] += 1
                    stats["math_glyphs"] += 1
            else:
                g.fam = "text"
                c = chr(u)
                if fi is not None and 0 <= gid < len(fi.names):
                    g.gname = fi.names[gid]
                if u < 32 or 0x7F <= u < 0xA0:
                    stats["text_control"][(fname, u)] += 1
                    c = "[U+%04X]" % u
                g.ch = gt.LIGATURES.get(c, c)
                if c in gt.LIGATURES:
                    stats["ligatures_expanded"] += 1
            # ink box from the font program
            b = None
            if fi is not None and 0 <= gid < len(fi.bounds):
                b = fi.bounds[gid]
            if b is not None:
                sc = size * fi.scale
                g.vx0 = org[0] + b[0] * sc
                g.vx1 = org[0] + b[2] * sc
                g.vy0 = org[1] - b[3] * sc
                g.vy1 = org[1] - b[1] * sc
            else:
                g.vx0, g.vx1 = org[0], max(bb[2], org[0] + 0.1)
                g.vy0, g.vy1 = org[1] - 0.6 * size, org[1]
            entries.append((seq, sub, g))
            sub += 1
            prev = g
    for d in page.get_drawings():
        w = d.get("width") or 0.0
        seq = d["seqno"]
        typ = d.get("type") or ""
        for it in d["items"]:
            r = None
            if it[0] == "l" and "s" in typ:
                p1, p2 = it[1], it[2]
                if abs(p1.y - p2.y) < 0.05 and abs(p1.x - p2.x) >= 1.0:
                    r = Rule()
                    r.vertical = False
                    r.x0, r.x1 = min(p1.x, p2.x), max(p1.x, p2.x)
                    r.y = p1.y
                    r.w = w
                elif abs(p1.x - p2.x) < 0.05 and abs(p1.y - p2.y) >= 1.0:
                    r = Rule()
                    r.vertical = True
                    r.x0 = r.x1 = p1.x
                    r.y = 0.5 * (p1.y + p2.y)
                    r.w = w
                    r.vy0, r.vy1 = min(p1.y, p2.y), max(p1.y, p2.y)
            elif it[0] == "re" and "f" in typ:
                rc = it[1]
                if rc.height < 1.5 and rc.width >= 1.0:
                    r = Rule()
                    r.vertical = False
                    r.x0, r.x1 = rc.x0, rc.x1
                    r.y = 0.5 * (rc.y0 + rc.y1)
                    r.w = rc.height
            if r is not None:
                if not r.vertical:
                    r.vx0, r.vx1 = r.x0, r.x1
                    r.vy0, r.vy1 = r.y - r.w / 2, r.y + r.w / 2
                else:
                    r.vx0, r.vx1 = r.x0 - r.w / 2, r.x0 + r.w / 2
                entries.append((seq, sub, r))
                sub += 1
    entries.sort(key=lambda e: (e[0], e[1]))
    items = [e[2] for e in entries]
    for k, it in enumerate(items):
        it.i = k
    return items


# ---------------------------------------------------------------------------
# 2. glyph-level compositions

_ARROW_JOIN = {("\u2212", "\u2192"): "\u27F6", ("\u2190", "\u2212"): "\u27F5",
               ("=", "\u21D2"): "\u27F9", ("\u21D0", "="): "\u27F8",
               ("\u21D0", "\u21D2"): "\u27FA", ("\u2190", "\u2192"): "\u27F7",
               ("\u21A6", "\u2192"): "\u21A6", ("\u21A6", "\u27F6"): "\u27FC",
               ("\u21AA", "\u2192"): "\u21AA", ("\u2190", "\u21A9"): "\u21A9"}

_ACCENT_TEX = {"\u0302": "\\widehat", "\u0303": "\\widetilde",
               "\u0304": "\\overline", "\u20D7": "\\vec", "\u0307": "\\dot",
               "\u0308": "\\ddot", "\u030C": "\\check", "\u0306": "\\breve",
               "\u0301": "\\acute", "\u0300": "\\grave", "\u030A": "\\mathring",
               "\u0361": "\\overset{\u0361}", "\u030B": "\\H", "\u0327": "\\c"}


def compose(items, stats):
    glyphs = [it for it in items if not it.is_rule]
    n = len(glyphs)
    for k, g in enumerate(glyphs):
        if g.dead:
            continue
        if g.kind in (gt.KIND_ACCENT, gt.KIND_WIDE_ACCENT):
            _attach_accent(glyphs, k, stats)
        elif g.kind == gt.KIND_NEG:
            nxt = _next_live(glyphs, k)
            if nxt is not None and -1.5 <= nxt.x0 - g.x0 <= 0.9 * g.size \
                    and abs(nxt.y - g.y) < 0.6 * g.size:
                base = nxt.ch
                nxt.ch = gt.NEGATIONS.get(base, base + "\u0338")
                g.dead = True
                stats["negations_composed"] += 1
                stats["negation_results"][nxt.ch] += 1
            else:
                g.ch = "\u0338"
                stats["negations_unattached"] += 1
    # mapsto bars, hooks and long arrows: overlapping neighbours
    for k, g in enumerate(glyphs):
        if g.dead:
            continue
        if g.kind == gt.KIND_MAPSTO:
            nxt = _next_live(glyphs, k)
            if nxt is not None and abs(nxt.y - g.y) < 0.5 and nxt.x0 - g.x1 < 1.5:
                if nxt.ch == "\u2192":
                    nxt.ch = "\u21A6"
                    nxt.x0 = g.x0
                    nxt.vx0 = g.vx0
                    g.dead = True
                    stats["arrows_joined"] += 1
                    continue
                if nxt.ch == "\u2212":
                    nn = _next_live(glyphs, glyphs.index(nxt))
                    if nn is not None and nn.ch == "\u2192" and abs(nn.y - g.y) < 0.5:
                        nn.ch = "\u27FC"
                        nn.x0 = g.x0
                        nn.vx0 = g.vx0
                        g.dead = nxt.dead = True
                        stats["arrows_joined"] += 1
                        continue
            g.ch = "\u21A6"
        elif g.kind == gt.KIND_LHOOK:
            nxt = _next_live(glyphs, k)
            if nxt is not None and nxt.ch == "\u2192" and abs(nxt.y - g.y) < 0.5 \
                    and nxt.x0 - g.x1 < 1.5:
                nxt.ch = "\u21AA"
                nxt.x0 = g.x0
                nxt.vx0 = g.vx0
                g.dead = True
                stats["arrows_joined"] += 1
        elif g.kind == gt.KIND_RHOOK:
            prv = _prev_live(glyphs, k)
            if prv is not None and prv.ch == "\u2190" and abs(prv.y - g.y) < 0.5 \
                    and g.x0 - prv.x1 < 1.5:
                prv.ch = "\u21A9"
                prv.x1 = g.x1
                prv.vx1 = g.vx1
                g.dead = True
                stats["arrows_joined"] += 1
    for k, g in enumerate(glyphs):
        if g.dead or g.fam not in ("oms", "ot1"):
            continue
        nxt = _next_live(glyphs, k)
        if nxt is None or abs(nxt.y - g.y) > 0.3 or nxt.fam not in ("oms", "ot1"):
            continue
        key = (g.ch, nxt.ch)
        if key in _ARROW_JOIN and g.x1 - nxt.x0 > 0.8:      # \joinrel overlap
            nxt.ch = _ARROW_JOIN[key]
            nxt.x0 = g.x0
            nxt.vx0 = min(g.vx0, nxt.vx0)
            g.dead = True
            stats["arrows_joined"] += 1
    _stack_pieces(glyphs, stats)
    for it in items:
        if not it.is_rule and it.dead:
            it.line = None
    return [it for it in items if not it.dead]


def _stack_pieces(glyphs, stats):
    """Merge the pieces of each extensible delimiter (written top to bottom,
    contiguously, in one column) into a single glyph."""
    n = len(glyphs)
    k = 0
    while k < n:
        g = glyphs[k]
        if g.dead or g.kind != gt.KIND_PIECE:
            k += 1
            continue
        grp = [g]
        j = k + 1
        while j < n:
            h = glyphs[j]
            if h.dead:
                j += 1
                continue
            last = grp[-1]
            if h.kind == gt.KIND_PIECE and abs(h.x0 - last.x0) < 1.0 and \
                    last.vy0 - 0.5 <= h.vy0 <= last.vy1 + 3.0:
                grp.append(h)
                j += 1
                continue
            break
        roles = [gt.OMX_PIECES.get(x.code, ("?", "ext")) for x in grp]
        if len(grp) == 1 and roles[0][1] != "ext":
            stats["delimiter_pieces_lone"] += 1
            k = j
            continue
        bases = [b for b, r in roles if b not in ("{}",)]
        base = collections.Counter(bases).most_common(1)[0][0] if bases else "{"
        g.ch = base
        g.kind = gt.KIND_RADICAL if base == "\u221A" else gt.KIND_DELIM
        g.vx0 = min(x.vx0 for x in grp)
        g.vx1 = max(x.vx1 for x in grp)
        g.vy0 = min(x.vy0 for x in grp)
        g.vy1 = max(x.vy1 for x in grp)
        g.x1 = max(x.x1 for x in grp)
        g.piece = len(grp)
        for x in grp[1:]:
            x.dead = True
        stats["delimiter_stacks"] += 1
        k = j


def _next_live(glyphs, k):
    for j in range(k + 1, min(k + 6, len(glyphs))):
        if not glyphs[j].dead:
            return glyphs[j]
    return None


def _prev_live(glyphs, k):
    for j in range(k - 1, max(k - 6, -1), -1):
        if not glyphs[j].dead:
            return glyphs[j]
    return None


def _attach_accent(glyphs, k, stats):
    """Attach a math accent to its nucleus (the following glyphs below it,
    inside its horizontal span; TeX writes the accent first).  A one-glyph
    nucleus receives the combining character; a wider nucleus is wrapped as
    \\widehat{...} etc. around its base-level glyphs (scripts inside the span
    stay inside the group)."""
    a = glyphs[k]
    comb = a.ch
    wide = a.kind == gt.KIND_WIDE_ACCENT
    lo = a.vx0 - (1.5 if wide else 2.5)
    hi = a.vx1 + (1.5 if wide else 2.5)
    span = []
    for j in range(k + 1, min(k + 60, len(glyphs))):
        g = glyphs[j]
        if g.dead:
            continue
        if not span and g.kind in (gt.KIND_ACCENT, gt.KIND_WIDE_ACCENT):
            # double accent: the inner accent is the nucleus of this one
            if lo <= g.cx <= hi:
                span.append(g)
                if not wide:
                    break
                continue
            break
        if not (lo <= g.cx <= hi and g.vy1 > a.vy1 - 0.5):
            break
        span.append(g)
        if not wide:
            break
    if not span:
        a.ch = gt.ACCENT_SPACING.get(comb, comb)
        a.kind = None
        stats["accents_unattached"] += 1
        return
    first = span[0]
    base = [g for g in span if abs(g.y - first.y) < 0.3 and g.size >= first.size - 0.3]
    a.dead = True
    if len(base) == 1 and len(span) <= 1 or not wide:
        first.ch = first.ch + comb
        stats["accents_combined"] += 1
    elif len(base) == 1:
        first.ch = first.ch + comb          # wide accent over one glyph with scripts
        stats["accents_combined"] += 1
    else:
        name = _ACCENT_TEX.get(comb, "\\accent")
        base[0].pre = name + "{" + base[0].pre
        base[-1].post = base[-1].post + "}"
        stats["accents_wide_tex"] += 1


# ---------------------------------------------------------------------------
# 3. rules

def classify_rules(items, stats):
    n = len(items)
    for idx, r in enumerate(items):
        if not r.is_rule or r.vertical:
            continue
        length = r.x1 - r.x0
        # TeX math rules are 0.04 em of the current size (0.436 bp in the
        # 10.95 pt body); \arrayrulewidth rules (tables, boxes, the footnote
        # separator) are 0.398 bp and long.
        if not (0.30 <= r.w <= 0.46) or length > 300 or \
                (abs(r.w - 0.398) < 0.004 and length >= 40):
            r.role = "other"
            stats["rules_nonmath"] += 1
            continue
        # radical bar: the item before is a radical sign touching the bar
        prev = items[idx - 1] if idx > 0 else None
        if prev is not None and not prev.is_rule and prev.kind == gt.KIND_RADICAL \
                and abs(prev.vx1 - r.x0) < 2.5 and abs(prev.vy0 - r.vy0) < 2.5:
            r.role = "radical"
            r.radical = prev
            r.content = _walk(items, idx, +1, r)
            stats["radicals"] += 1
            continue
        num = _walk(items, idx, -1, r)
        den = _walk(items, idx, +1, r)
        if num and den:
            r.role = "frac"
            r.num, r.den = num, den
            stats["fractions"] += 1
        elif den:
            r.role = "over"
            r.content = den
            stats["overlines"] += 1
        elif num:
            r.role = "under"
            r.content = num
            stats["underlines"] += 1
        else:
            r.role = "other"


def _walk(items, idx, step, r):
    """Numerator (step -1) or denominator (step +1) of rule r.

    Pass 1 collects the contiguous stream neighbours lying inside the rule's
    horizontal span on the correct side of it.  Pass 2 keeps the part that is
    vertically connected to the rule: the nearest ink may be up to FIRST_GAP
    away from the rule, further ink must chain with gaps of at most 4 bp.  The
    result is the maximal stream-contiguous run (next to the rule) of
    connected items."""
    lo, hi = r.x0 - 1.2, r.x1 + 1.2
    cand = []
    j = idx + step
    while 0 <= j < len(items):
        it = items[j]
        if it.is_rule and it.vertical:
            break
        if it.is_rule:
            inside = it.x0 >= lo - 0.5 and it.x1 <= hi + 0.5
            side = (it.y < r.y - 0.3) if step < 0 else (it.y > r.y + 0.3)
            top, bot = it.y, it.y
        else:
            inside = lo <= it.cx <= hi and it.vx0 >= lo - 2.0 and it.vx1 <= hi + 2.0
            side = (it.vy1 <= r.y + 0.9) if step < 0 else (it.vy0 >= r.y - 0.9)
            top, bot = it.vy0, it.vy1
        if not inside or not side:
            break
        dist = (r.y - bot) if step < 0 else (top - r.y)
        if dist > 40:
            break
        cand.append((it, top, bot))
        j += step
    if not cand:
        return []
    first_gap = 9.5 if step < 0 else 12.0
    # connected component of ink intervals starting at the rule
    ivs = sorted(cand, key=lambda c: (-c[2]) if step < 0 else c[1])
    edge = r.y
    ok = set()
    started = False
    for it, top, bot in ivs:
        if step < 0:
            gap = edge - bot
            lim = first_gap if not started else 4.0
            if gap > lim:
                break
            edge = min(edge, top)
        else:
            gap = top - edge
            lim = first_gap if not started else 4.0
            if gap > lim:
                break
            edge = max(edge, bot)
        started = True
        ok.add(id(it))
    out = []
    for it, top, bot in cand:          # stream order, starting next to rule
        if id(it) not in ok:
            break
        out.append(it)
    if step < 0:
        out.reverse()
    return out


# ---------------------------------------------------------------------------
# 4. lines

class Line:
    __slots__ = ("y", "size", "items", "xmin", "xmax", "virtual", "rows",
                 "text", "groups", "atoms0", "indent", "heading", "ybs")

    def __init__(self, y, size):
        self.y = y
        self.ybs = [y]
        self.size = size
        self.items = []
        self.xmin = 1e9
        self.xmax = -1e9
        self.virtual = False
        self.heading = None

    def add(self, it):
        it.line = self
        self.items.append(it)
        x0 = it.vx0 if not it.is_rule else it.x0
        x1 = it.vx1 if not it.is_rule else it.x1
        self.xmin = min(self.xmin, x0)
        self.xmax = max(self.xmax, x1)

    @property
    def axis(self):
        return self.y - 0.25 * self.size


def text_size(items):
    c = collections.Counter(round(g.size, 1) for g in items
                            if not g.is_rule and g.fam == "text")
    if not c:
        return 10.9
    return c.most_common(1)[0][0]


def _mark_frac(r, top):
    """Mark all items of fraction / radical / overline structure r."""
    parts = []
    if r.role == "frac":
        parts = (r.num or []) + (r.den or [])
    elif r.role in ("radical", "over", "under"):
        parts = list(r.content or [])
        if r.role == "radical" and r.radical is not None:
            parts.append(r.radical)
    for it in parts:
        if it.frac is None:
            it.frac = top
        if it.is_rule and it.role in ("frac", "radical", "over", "under") and it is not r:
            _mark_frac(it, top)


def build_lines(items, T, stats):
    glyphs = [g for g in items if not g.is_rule]
    rules = [r for r in items if r.is_rule]
    # top-level structures (fractions, radicals with content, over/underlines)
    structs = [r for r in rules if r.role in ("frac", "radical", "over", "under")]
    for r in structs:
        if r.frac is None:
            r.frac = r
            _mark_frac(r, r)
    tops = [r for r in structs if r.frac is r]
    # only fractions remove glyphs from baseline detection
    def in_frac(it):
        top = it.frac
        return top is not None and top.role == "frac"

    def full(g):
        return (g.fam != "omx" and g.kind not in (gt.KIND_RADICAL,)
                and g.size >= 0.8 * T and not in_frac(g))

    # baseline clusters of full-size glyphs
    ys = sorted(g.y for g in glyphs if full(g))
    clusters = []
    for y in ys:
        if clusters and y - clusters[-1][-1] <= 0.3:
            clusters[-1].append(y)
        else:
            clusters.append([y])
    lines = []
    for cl in clusters:
        lines.append(Line(sum(cl) / len(cl), T))
    # merge clusters closer than 1.2 bp (raised colons etc.)
    merged = []
    for ln in lines:
        if merged and ln.y - merged[-1].ybs[-1] < 1.0:
            merged[-1].ybs.append(ln.y)
            continue
        merged.append(ln)
    lines = merged
    ly = [ln.y for ln in lines]

    def nearest_line_by_y(y, tol):
        best, bd = None, tol
        for ln in lines:
            d = min(abs(b - y) for b in ln.ybs)
            if d <= bd:
                best, bd = ln, d
        return best

    # assign full glyphs on main baselines
    for g in glyphs:
        if full(g):
            ln = nearest_line_by_y(g.y, 1.3)
            if ln is not None:
                ln.add(g)
    # small glyphs sitting exactly on a main baseline (running heads, \\small)
    for g in glyphs:
        if g.line is None and not in_frac(g) and g.fam != "omx" and \
                g.kind not in (gt.KIND_RADICAL,):
            ln = nearest_line_by_y(g.y, 0.3)
            if ln is not None:
                ln.add(g)
    # line sizes: dominant size of full glyphs
    for ln in lines:
        c = collections.Counter(round(g.size, 1) for g in ln.items)
        ln.size = c.most_common(1)[0][0] if c else T

    def by_axis(yc, x0, x1, tol):
        best, bd = None, tol
        for ln in lines:
            if ln.xmax < x0 - 60 or ln.xmin > x1 + 60:
                continue
            d = abs(ln.axis - yc)
            if d <= bd:
                best, bd = ln, d
        return best

    # structures: fractions to the line of their axis
    order_all = list(items)
    pos_all = {id(it): k for k, it in enumerate(order_all)}
    for r in tops:
        if r.role != "frac":
            continue
        ln = by_axis(r.y, r.x0, r.x1, 2.0)
        if ln is None:
            # a fraction inside a script: join the line of its stream context
            first = min([pos_all[id(p)] for p in (r.num or [])] or [pos_all[id(r)]])
            last = max([pos_all[id(p)] for p in (r.den or [])] or [pos_all[id(r)]])
            for j in list(range(first - 1, max(first - 40, -1), -1)) + \
                    list(range(last + 1, min(last + 40, len(order_all)))):
                it = order_all[j]
                if it.line is not None and not it.is_rule and abs(it.line.y - r.y) < 1.75 * T:
                    ln = it.line
                    stats["fractions_in_scripts"] += 1
                    break
        if ln is None:
            ln = Line(r.y + 0.25 * T, T)
            ln.virtual = True
            lines.append(ln)
            stats["virtual_lines"] += 1
        _assign_struct(r, ln)
    # overlines, underlines and radicals join the line holding their content
    for r in tops:
        if r.role == "frac" or r.line is not None:
            continue
        cnt = collections.Counter()
        for it in (r.content or []):
            if it.line is not None:
                cnt[id(it.line)] += 1
        ln = None
        if cnt:
            lid = cnt.most_common(1)[0][0]
            ln = next(l for l in lines if id(l) == lid)
        elif r.role == "radical" and r.radical is not None:
            g = r.radical
            ln = by_axis(g.cy, g.vx0, g.vx1, max(3.0, 0.45 * (g.vy1 - g.vy0)))
        if ln is not None:
            _assign_struct(r, ln)
    # cmex glyphs (big operators, delimiters, radicals) and radical signs
    for g in glyphs:
        if g.line is not None or in_frac(g):
            continue
        if (g.fam == "omx" or g.kind == gt.KIND_RADICAL) and g.size >= 0.8 * T:
            h = g.vy1 - g.vy0
            ln = by_axis(g.cy, g.vx0, g.vx1, max(3.0, 0.45 * h))
            if ln is not None:
                ln.add(g)
    # remaining glyphs and rules by stream context
    order = [it for it in items]
    pos = {id(it): k for k, it in enumerate(order)}
    pending = [it for it in order if it.line is None and not in_frac(it)]
    for it in pending:
        if it.line is not None:
            continue
        k = pos[id(it)]
        ln = _context_line(order, k, it, T)
        if ln is None and not it.is_rule:
            for cand in lines:
                if abs(cand.y - it.y) < 0.35:
                    ln = cand
                    break
        if ln is None:
            if it.is_rule:
                continue
            ln = Line(it.y, it.size)
            ln.virtual = True
            lines.append(ln)
            stats["standalone_lines"] += 1
        if it.is_rule and it.frac is it:
            _assign_struct(it, ln)
        else:
            ln.add(it)
    for it in items:
        if it.line is None and not it.is_rule:
            # e.g. glyphs of a fraction whose structure got no line
            ln = nearest_line_by_y(it.y, 30.0)
            if ln is None:
                ln = Line(it.y, it.size)
                ln.virtual = True
                lines.append(ln)
            ln.add(it)
    lines.sort(key=lambda ln: ln.y)
    return lines


def _assign_struct(r, ln):
    ln.add(r)
    for it in (r.num or []) + (r.den or []) + (r.content or []) + \
            ([r.radical] if r.radical is not None else []):
        if it.line is None:
            ln.add(it)
        if it.is_rule and it is not r and it.role in ("frac", "radical", "over", "under"):
            _assign_struct(it, ln)


def _context_line(order, k, it, T):
    def plausible(ln):
        if ln is None:
            return False
        y = it.y
        if abs(y - ln.y) < 0.35:
            return True
        if abs(y - ln.y) > 1.75 * T:
            return False
        x0 = it.vx0 if not it.is_rule else it.x0
        return ln.xmin - 30 <= x0 <= ln.xmax + 30

    prev_ln = next_ln = None
    prev_item = nxt_item = None
    for j in range(k - 1, max(k - 60, -1), -1):
        if order[j].line is not None and not order[j].is_rule:
            prev_ln = order[j].line
            prev_item = order[j]
            break
    for j in range(k + 1, min(k + 60, len(order))):
        if order[j].line is not None and not order[j].is_rule:
            next_ln = order[j].line
            nxt_item = order[j]
            break
    x0 = it.vx0 if not it.is_rule else it.x0
    x1 = it.vx1 if not it.is_rule else it.x1
    # upper limit: next assigned item is an operator centred below us
    if nxt_item is not None and \
            (nxt_item.kind == gt.KIND_BIGOP or nxt_item.fam == "ot1") and \
            not it.is_rule and it.vy1 <= nxt_item.vy0 + 2.0 and \
            nxt_item.vx0 - 4 <= it.cx <= nxt_item.vx1 + 4 and plausible(next_ln):
        return next_ln
    # adjacency to the stream neighbours (scripts follow their nucleus,
    # pre-scripts and footnote marks precede the text they mark)
    near_prev = prev_item is not None and prev_item.vx0 - 40 <= x0 <= prev_item.x1 + 30
    near_next = nxt_item is not None and nxt_item.vx0 - 40 <= x1 <= nxt_item.x1 + 40
    if near_prev and plausible(prev_ln):
        return prev_ln
    if near_next and plausible(next_ln):
        return next_ln
    if plausible(prev_ln):
        return prev_ln
    if plausible(next_ln):
        return next_ln
    return None


# ---------------------------------------------------------------------------
# 5. linearization

class Atom:
    __slots__ = ("x0", "x1", "y", "size", "text", "i", "kind", "glyphs",
                 "subs", "sups", "primes", "op", "font", "bold", "italic",
                 "caps", "first", "src", "opx", "pres")

    def __init__(self, x0, x1, y, size, text, i, kind="g"):
        self.x0, self.x1, self.y, self.size, self.text, self.i = x0, x1, y, size, text, i
        self.kind = kind
        self.glyphs = []
        self.subs = []
        self.sups = []
        self.primes = ""
        self.op = False
        self.font = ""
        self.bold = self.italic = self.caps = False
        self.src = None
        self.opx = None
        self.pres = []

    @property
    def ext1(self):
        x = self.x1
        for s in self.subs + self.sups:
            x = max(x, s[1])
        return x


_OPNAMES = re.compile(r"^(max|min|sup|inf|lim|liminf|limsup|lim sup|lim inf|det|Pr|gcd|argmax|argmin|esssup|ess sup|osc)$")
_SIMPLE = re.compile(r"^(?:\d+(?:\.\d+)?|[^\s+\u2212=,/()\[\]{}<>\u00B1\u2213\u22C5\u00D7\u2264\u2265:;|]\u0338?[\u0300-\u036F\u20D7\uFE00\uFE01]*\u2032*(?:[_^]\{[^{}]*\})*)$")


def _simple(s):
    return bool(_SIMPLE.match(s))


class Linearizer:
    def __init__(self, mark_scripts=True, stats=None, events=None):
        self.mark = mark_scripts
        self.stats = stats if stats is not None else collections.Counter()
        self.events = events

    # -- helpers --------------------------------------------------------
    @staticmethod
    def dominant_baseline(items):
        gl = [g for g in items if not g.is_rule and g.fam != "omx"
              and g.kind != gt.KIND_RADICAL]
        if not gl:
            gl = [g for g in items if not g.is_rule]
        if not gl:
            return None, None
        smax = max(g.size for g in gl)
        # the nucleus comes first in stream order: take the baseline of the
        # first glyph of the largest size
        first = min((g for g in gl if g.size >= smax - 0.3), key=lambda g: g.i)
        y = first.y
        ys = [g.y for g in gl if abs(g.y - y) < 0.3]
        return sum(ys) / len(ys), smax

    # -- main entry -------------------------------------------------------
    def line(self, ln, page_no):
        """Linearize a line: returns (segments, residual) where segments is a
        list of (x0, x1, text, atom) at top level and residual a list of
        (y, x0, text) pieces that could not be attached."""
        items = sorted(ln.items, key=lambda it: it.i)
        self.page_no = page_no
        residual = []
        atoms = self.lin(items, ln.y, ln.size, residual, top=True, ybs=ln.ybs)
        return atoms, residual

    def lin(self, items, yb, sb, residual, top=False, ybs=None):
        """Return list of atoms (with scripts attached) for items whose base
        baseline is yb and base size sb."""
        if not ybs:
            ybs = [yb]
        items = [it for it in items if not getattr(it, "dead", False)]
        inside = set()
        atoms = []
        # composites: outermost structures among the items
        idset = set(id(it) for it in items)
        structs = []
        for it in items:
            if it.is_rule and it.role in ("frac", "radical", "over", "under"):
                structs.append(it)
        # remove nested structures (contained in another struct's parts)
        nested = set()
        for r in structs:
            for p in (r.num or []) + (r.den or []) + (r.content or []):
                if p.is_rule:
                    nested.add(id(p))
                    nested.update(self._nested_ids(p))
        deferred = []
        for r in structs:
            if id(r) in nested:
                continue
            parts = (r.num or []) + (r.den or []) + (r.content or [])
            if r.radical is not None:
                parts = parts + [r.radical]
            if r.role == "frac" and abs(r.y - (yb - 0.25 * sb)) > max(2.0, 0.3 * sb):
                # a fraction belonging to a script of this level: handled
                # inside the excursion that contains its parts
                deferred.append(r)
                continue
            if not all(id(p) in idset for p in parts):
                # parts were split across lines: keep the rule as nothing
                inside.add(id(r))
                continue
            inside.add(id(r))
            for p in parts:
                inside.add(id(p))
                if p.is_rule:
                    inside.update(self._nested_ids(p))
            atoms.append(self.struct_atom(r, yb, sb, residual))
        # delimiter piece stacks
        rest = [it for it in items if id(it) not in inside]
        rest = self.stack_pieces(rest, atoms, inside)
        # base atoms
        others = []
        self._prev_glyph = {}
        _p = None
        for it in items:
            if not it.is_rule:
                self._prev_glyph[id(it)] = _p
                _p = it
        for it in rest:
            if it.is_rule:
                continue          # stray rules (table lines etc.)
            g = it
            on_base = min(abs(g.y - b) for b in ybs) <= 0.35 and \
                (g.size >= 0.78 * sb or top and g.size >= 0.6 * sb
                 and not self._after_excursion(g, items, ybs))
            big = (g.fam == "omx" or g.kind == gt.KIND_RADICAL) and g.size >= 0.75 * sb
            if on_base or big:
                a = Atom(g.x0, g.x1, g.y, g.size, g.pre + g.ch + g.post, g.i)
                a.glyphs = [g]
                a.font, a.bold, a.italic, a.caps = g.font, g.bold, g.italic, g.caps
                a.src = g
                if g.fam == "omx":
                    a.kind = "omx"
                    a.op = g.kind == gt.KIND_BIGOP
                    a.x0 = min(a.x0, g.vx0)
                atoms.append(a)
            else:
                others.append(g)
        # mark operator names (\max, \sup, ...) as limit-taking operators
        self.mark_opnames(atoms)
        if others:
            saved = getattr(self, "new_atoms", None)
            self.new_atoms = []
            self.deferred = deferred
            self.attach(others, atoms, yb, sb, residual)
            atoms.extend(self.new_atoms)
            self.new_atoms = saved
        atoms.sort(key=lambda a: (a.x0, a.i))
        return atoms

    def _after_excursion(self, g, items, ybs):
        """True if the stream item before g is off the base line (g then
        belongs to that excursion even though it touches the base line)."""
        prev = self._prev_glyph.get(id(g))
        if prev is None:
            return False
        return min(abs(prev.y - b) for b in ybs) > 0.35 and prev.fam != "omx"

    def _nested_ids(self, r):
        out = set()
        for p in (r.num or []) + (r.den or []) + (r.content or []) + \
                ([r.radical] if r.radical is not None else []):
            out.add(id(p))
            if p.is_rule:
                out.update(self._nested_ids(p))
        return out

    def mark_opnames(self, atoms):
        # consecutive upright roman letters forming an operator name
        ot = sorted([a for a in atoms if a.src is not None and a.src.fam == "ot1"
                     and a.text.isalpha()], key=lambda a: a.x0)
        run = []
        def flush():
            if run:
                word = "".join(a.text for a in run)
                if _OPNAMES.match(word):
                    ext = (run[0].x0, run[-1].x1)
                    for a in run:
                        a.op = True
                        a.opx = ext
        for a in ot:
            if run and (a.x0 - run[-1].x1 > 0.6 or abs(a.y - run[-1].y) > 0.2):
                flush()
                run = []
            run.append(a)
        flush()

    def struct_atom(self, r, yb, sb, residual):
        if r.role == "frac":
            yn, sn = self.dominant_baseline(r.num)
            yd, sd = self.dominant_baseline(r.den)
            nat = self.lin(r.num, yn, sn, residual)
            dat = self.lin(r.den, yd, sd, residual)
            ntext = self.render(nat, sn)
            dtext = self.render(dat, sd)
            if self.mark:
                n = ntext if _simple(ntext) else "(" + ntext + ")"
                d = dtext if _simple(dtext) else "(" + dtext + ")"
                text = n + "/" + d
                self.stats["fractions_linearized"] += 1
            else:
                text = ntext + "/" + dtext
            a = Atom(r.x0, r.x1, yb, sb, text, r.i, "frac")
            if self.events is not None:
                self.events.append(("frac", self.page_no, r.x0, min(g.vy0 for g in r.num if not g.is_rule) if any(not g.is_rule for g in r.num) else r.y - 8,
                                    r.x1, max(g.vy1 for g in r.den if not g.is_rule) if any(not g.is_rule for g in r.den) else r.y + 8, text))
            return a
        if r.role == "radical":
            content = r.content or []
            rad = r.radical
            if content:
                yc, sc = self.dominant_baseline(content)
                cat = self.lin(content, yc, sc, residual)
                ctext = self.render(cat, sc)
            else:
                ctext = ""
            if _simple(ctext):
                text = "\u221A" + ctext
            else:
                text = "\u221A(" + ctext + ")"
            x0 = rad.vx0 if rad is not None else r.x0
            a = Atom(x0, r.x1, yb, sb, text, rad.i if rad is not None else r.i, "rad")
            self.stats["radicals_linearized"] += 1
            return a
        # over / underline
        content = r.content or []
        yc, sc = self.dominant_baseline(content)
        cat = self.lin(content, yc, sc, residual)
        ctext = self.render(cat, sc)
        comb = "\u0305" if r.role == "over" else "\u0332"
        if len(ctext) == 1 or (len(ctext) == 2 and ctext[1] in "\uFE00\uFE01"):
            text = ctext + comb
        else:
            text = ("\\overline{" if r.role == "over" else "\\underline{") + ctext + "}"
        x0 = min([r.x0] + [g.x0 for g in content if not g.is_rule])
        a = Atom(x0, r.x1, yb if yc is None else yc, sb, text, min([r.i] + [g.i for g in content]), r.role)
        self.stats[r.role + "lines_linearized"] += 1
        return a

    def stack_pieces(self, rest, atoms, inside):
        pieces = [g for g in rest if not g.is_rule and g.kind == gt.KIND_PIECE]
        if not pieces:
            return rest
        pieces.sort(key=lambda g: g.i)
        groups = []
        for g in pieces:
            base, role = gt.OMX_PIECES.get(g.code, ("?", "ext"))
            if groups:
                last = groups[-1]
                lg = last[-1]
                if abs(g.vx0 - lg.vx0) < 1.5 and g.i - lg.i <= 2 and g.vy0 < lg.vy1 + 3.0:
                    last.append(g)
                    continue
            groups.append([g])
        for grp in groups:
            bases = [gt.OMX_PIECES.get(g.code, ("?", "ext")) for g in grp]
            chars = [b for b, role in bases if b not in ("{}",)]
            if chars:
                ch = collections.Counter(chars).most_common(1)[0][0]
            else:
                ch = "{"
            if ch == "{}":
                ch = "{"
            if len(grp) == 1 and bases[0][1] != "ext":
                # a lone top/bottom piece: keep the piece character
                ch = grp[0].ch
                self.stats["delimiter_pieces_lone"] += 1
            else:
                self.stats["delimiter_stacks"] += 1
            x0 = min(g.vx0 for g in grp)
            x1 = max(g.vx1 for g in grp)
            y = grp[0].line.y if grp[0].line is not None else grp[0].y
            a = Atom(x0, x1, y, grp[0].size, ch, grp[0].i, "omx")
            a.glyphs = grp
            a.src = grp[0]
            atoms.append(a)
            for g in grp:
                inside.add(id(g))
        return [it for it in rest if id(it) not in inside]

    # -- attaching excursions -----------------------------------------------
    def attach(self, others, atoms, yb, sb, residual):
        others.sort(key=lambda g: g.i)
        # excursions: maximal runs of non-atom glyphs contiguous in stream
        # order relative to the atoms
        atom_idx = sorted(atoms, key=lambda a: a.i)
        aidx = [a.i for a in atom_idx]
        import bisect
        exc = []
        for g in others:
            k = bisect.bisect_left(aidx, g.i)
            key = k
            if exc and exc[-1][0] == key:
                exc[-1][1].append(g)
            else:
                exc.append((key, [g]))
        deferred = getattr(self, "deferred", []) or []
        self.deferred = []
        for key, glist in exc:
            prev_atom = atom_idx[key - 1] if key - 1 >= 0 else None
            next_atom = atom_idx[key] if key < len(atom_idx) else None
            blocks = self.split_blocks(glist)
            for r in deferred:
                ids = set(id(p) for p in (r.num or []) + (r.den or []))
                best, bn = None, 0
                for b in blocks:
                    n = sum(1 for g in b["g"] if id(g) in ids)
                    if n > bn:
                        best, bn = b, n
                if best is not None:
                    best.setdefault("rules", []).append(r)
                    for p in (r.num or []) + (r.den or []):
                        if p.is_rule:
                            best["rules"].append(p)
                    # keep all parts of the fraction in the same block
                    have = set(id(g) for g in best["g"])
                    for b in blocks:
                        if b is best:
                            continue
                        moved = [g for g in b["g"] if id(g) in ids]
                        if moved:
                            b["g"] = [g for g in b["g"] if id(g) not in ids]
                            best["g"].extend(g for g in moved if id(g) not in have)
                    best["g"].sort(key=lambda g: g.i)
            blocks = [b for b in blocks if b["g"]]
            owner_prev_blocks = []
            for bi, blk in enumerate(blocks):
                self.place_block(blk, bi, blocks, prev_atom, next_atom, yb, sb,
                                 residual, owner_prev_blocks)

    def split_blocks(self, glist):
        blocks = []
        cur = None
        for g in glist:
            if cur is None:
                cur = {"g": [g], "y": g.y, "s": g.size, "x0": g.vx0, "x1": g.x1,
                       "first": g, "bx1": g.x1, "lx1": g.x1,
                       "prov": g.fam == "omx"}
                blocks.append(cur)
                continue
            if g.fam == "omx" and g.x0 >= cur["x1"] - 2.5 and g.x0 - cur["x1"] < 2.0 * cur["s"] \
                    and abs(g.cy - cur["y"]) < 1.5 * cur["s"]:
                # a big operator inside a script: transparent for the baseline
                cur["g"].append(g)
                cur["x1"] = max(cur["x1"], g.x1)
                cur["lx1"] = g.x1
                continue
            if cur.get("prov") and g.fam != "omx" and g.size >= cur["s"] - 0.3:
                # first ordinary glyph after a leading operator fixes the base
                cur["y"], cur["prov"] = g.y, False
                cur["g"].append(g)
                cur["x1"] = max(cur["x1"], g.x1)
                cur["bx1"] = cur["lx1"] = g.x1
                continue
            same_base = abs(g.y - cur["y"]) <= 0.35 and abs(g.size - cur["s"]) <= 0.35
            if same_base and g.x0 >= cur["x1"] - 1.0 and g.x0 - cur["x1"] < 3.0 * cur["s"]:
                cur["g"].append(g)
                cur["x1"] = max(cur["x1"], g.x1)
                cur["bx1"] = g.x1
                cur["lx1"] = g.x1
                continue
            smaller = g.size < cur["s"] - 0.3 or (g.fam == "omx")
            if smaller and g.x0 >= min(cur["x1"], cur["bx1"]) - 2.5 and \
                    g.x0 - cur["x1"] < 2.0 * cur["s"] and abs(g.y - cur["y"]) < 1.2 * cur["s"]:
                cur["g"].append(g)
                cur["x1"] = max(cur["x1"], g.x1)
                cur["lx1"] = g.x1
                continue
            if g.size <= 6.6 and abs(g.size - cur["s"]) <= 0.35 and \
                    abs(g.y - cur["y"]) > 0.8 and \
                    min(abs(g.x0 - cur["bx1"]), abs(g.x0 - cur["lx1"])) < 1.5 and \
                    abs(g.y - cur["y"]) < 1.2 * cur["s"]:
                # scripts at scriptscript size keep that size: nested script
                cur["g"].append(g)
                cur["x1"] = max(cur["x1"], g.x1)
                cur["lx1"] = g.x1
                continue
            if smaller and g.x0 >= cur["x0"] - 1.0 and g.x1 <= cur["x1"] + 1.0 \
                    and abs(g.y - cur["y"]) < 1.2 * cur["s"]:
                # nested limit inside a script (e.g. sum in a superscript)
                cur["g"].append(g)
                continue
            cur = {"g": [g], "y": g.y, "s": g.size, "x0": g.vx0, "x1": g.x1,
                   "first": g, "bx1": g.x1, "lx1": g.x1, "prov": g.fam == "omx"}
            blocks.append(cur)
        for b in blocks:
            b["x0"] = min(x.vx0 if x.fam == "omx" else x.x0 for x in b["g"])
            b["x1"] = max(x.x1 for x in b["g"])
            yy, ss = self.dominant_baseline(b["g"])
            if yy is not None:
                b["y"], b["s"] = yy, ss
        return blocks

    def place_block(self, blk, bi, blocks, prev_atom, next_atom, yb, sb,
                    residual, done):
        s = blk["s"]
        y = blk["y"]
        bx0, bx1 = blk["x0"], blk["x1"]
        bcx = 0.5 * (bx0 + bx1)
        k = sb / 10.9

        def owner_base(a):
            if a.kind in ("omx", "frac", "rad"):
                return yb
            return a.y

        # upper limit of the following operator
        if next_atom is not None and next_atom.op:
            na = next_atom
            nx0, nx1 = na.opx if na.opx else (na.x0, na.x1)
            ink_top = min(g.vy0 for g in na.glyphs) if na.glyphs else na.y - na.size
            if abs(bcx - 0.5 * (nx0 + nx1)) <= 0.5 * (nx1 - nx0) + 3.0 * k and \
                    max(g.vy1 for g in blk["g"]) <= ink_top + 2.0:
                self.add_script(na, blk, "sup", residual, "upper")
                blk["role"] = "upper"
                return
        a = prev_atom
        if a is not None and a.kind == "omx" and a.glyphs:
            # scripts of a big operator / delimiter: compare ink centres
            oc = 0.5 * (min(g.vy0 for g in a.glyphs) + max(g.vy1 for g in a.glyphs))
            bc = 0.5 * (min(g.vy0 for g in blk["g"]) + max(g.vy1 for g in blk["g"]))
            gap = bx0 - a.x1
            if not a.op or not (abs(bcx - 0.5 * (a.x0 + a.x1)) <= 0.5 * (a.x1 - a.x0) + 3.0 * k
                                and min(g.vy0 for g in blk["g"]) >= max(g.vy1 for g in a.glyphs) - 2.5):
                if -3.0 * k <= gap <= 8.0 * k and abs(bc - oc) > 0.1 * s:
                    self.add_script(a, blk, "sup" if bc < oc else "sub", residual, "script")
                    blk["owner"] = a
                    done.append(blk)
                    return
        if a is not None and a.kind != "omx" and abs(y - owner_base(a)) <= 0.35:
            # same baseline as its neighbour: smaller inline text
            for na in self.lin(blk["g"] + blk.get("rules", []), y, s, residual):
                self.new_atoms.append(na)
            self.stats["inline_small_blocks"] += 1
            return
        if a is not None:
            ob = owner_base(a)
            dy = y - ob
            # lower limit below an operator
            if a.op:
                ax0, ax1 = a.opx if a.opx else (a.x0, a.x1)
                ink_bot = max(g.vy1 for g in a.glyphs) if a.glyphs else a.y
                if abs(bcx - 0.5 * (ax0 + ax1)) <= 0.5 * (ax1 - ax0) + 3.0 * k and \
                        min(g.vy0 for g in blk["g"]) >= ink_bot - 2.5:
                    self.add_script(a, blk, "sub", residual, "lower")
                    blk["role"] = "lower"
                    return
            # sibling of a previous script block of the same nucleus
            for pb in done:
                if pb.get("owner") is a and abs(bx0 - pb["x0"]) <= 4.5 * k and \
                        (y - ob) * (pb["y"] - ob) < 0:
                    self.add_script(a, blk, "sup" if dy < 0 else "sub", residual, "script")
                    blk["owner"] = a
                    done.append(blk)
                    return
            gap = bx0 - a.x1          # scripts start at the nucleus advance
            if (a.subs or a.sups) and -1.5 * k <= bx0 - a.ext1 <= 2.5 * k and \
                    s <= a.size + 0.4 and abs(dy) > 0.1 * a.size:
                # a further script after the existing ones, e.g. {d'_1}^\star
                self.add_script(a, blk, "sup" if dy < 0 else "sub", residual, "script")
                blk["owner"] = a
                done.append(blk)
                return
            if -3.0 * k <= gap <= 4.5 * k and s <= a.size + 0.4:
                if dy < -0.1 * a.size or (a.kind == "omx" and y < yb - 0.1 * sb):
                    self.add_script(a, blk, "sup", residual, "script")
                    blk["owner"] = a
                    done.append(blk)
                    return
                if dy > 0.05 * a.size:
                    self.add_script(a, blk, "sub", residual, "script")
                    blk["owner"] = a
                    done.append(blk)
                    return
            # display limits of an omx operator placed to the right (integrals)
            if a.kind == "omx" and -3.0 * k <= gap <= 8.0 * k:
                self.add_script(a, blk, "sup" if y < yb else "sub", residual, "script")
                blk["owner"] = a
                done.append(blk)
                return
        # pre-superscript / pre-subscript of the following atom (footnote
        # marks at the start of a footnote, left scripts)
        if next_atom is not None and -1.5 * k <= next_atom.x0 - bx1 <= 3.0 * k and \
                s < next_atom.size - 0.3 and abs(y - owner_base(next_atom)) > 0.1 * s:
            atoms = self.lin(blk["g"] + blk.get("rules", []), y, s, residual)
            txt = self.render(atoms, s)
            if self.mark:
                next_atom.pres.append(("^{" if y < owner_base(next_atom) else "_{") + txt + "}")
                self.stats["prescripts"] += 1
                return
        # unattached
        self.stats["unattached_blocks"] += 1
        atoms = self.lin(blk["g"] + blk.get("rules", []), y, s, residual)
        txt = self.render(atoms, s)
        residual.append((y, bx0, txt))
        if self.events is not None:
            self.events.append(("unattached", self.page_no, bx0, min(g.vy0 for g in blk["g"]),
                                bx1, max(g.vy1 for g in blk["g"]), txt))

    def add_script(self, owner, blk, kind, residual, how):
        atoms = self.lin(blk["g"] + blk.get("rules", []), blk["y"], blk["s"], residual)
        txt = self.render(atoms, blk["s"])
        if not self.mark and not (kind == "sup" and set(txt) <= {"\u2032"}):
            residual.append((blk["y"], blk["x0"], txt))
            self.stats["layout_scripts"] += 1
            return
        entry = (blk["x0"], blk["x1"], txt, how)
        if kind == "sup":
            owner.sups.append(entry)
        else:
            owner.subs.append(entry)
        self.stats["scripts_" + how + "_" + kind] += 1
        if self.events is not None:
            self.events.append(("script", self.page_no, min(owner.x0, blk["x0"]),
                                min(min(g.vy0 for g in blk["g"]), owner.y - owner.size * 0.75),
                                max(owner.x1, blk["x1"]),
                                max(max(g.vy1 for g in blk["g"]), owner.y + owner.size * 0.25),
                                owner.text, kind, txt, how))

    # -- rendering ------------------------------------------------------------
    def atom_text(self, a):
        t = a.text
        sups = sorted(a.sups, key=lambda e: e[0])
        subs = sorted(a.subs, key=lambda e: e[0])
        suptext = "".join(e[2] for e in sups)
        subtext = "".join(e[2] for e in subs)
        primes = ""
        m = re.match(r"^(\u2032+)(.*)$", suptext)
        if m:
            primes, suptext = m.group(1), m.group(2)
            self.stats["primes_inline"] += len(primes)
        out = "".join(a.pres) + t + primes
        if subtext:
            out += "_{" + subtext + "}"
        if suptext:
            out += "^{" + suptext + "}"
        return out

    def render(self, atoms, size, with_cols=False, indent=0):
        out = []
        cols = []
        prev = None
        pos = 0
        for a in atoms:
            txt = self.atom_text(a)
            if prev is not None:
                gap = a.x0 - prev.ext1
                thr = 0.16 * size
                if any(e[3] == "script" for e in prev.subs + prev.sups) and \
                        not (a.src is not None and a.src.fam == "ot1" and a.text[:1].isalpha()):
                    thr += 1.0          # \scriptspace after scripts is not a space
                if prev.kind == "frac" and self.mark and txt[:1] not in ",.;:)]}|\u2016" \
                        and gap <= thr:
                    gap = 0.5 * size     # keep "1/2 a" apart from "1/2a"
                if gap > thr:
                    n = 1
                    if gap > 2.0 * PITCH and with_cols:
                        n = 2
                    if gap > 3.2 * PITCH and with_cols:
                        # wide gaps: keep their width (at most 6 columns), and
                        # align to the absolute column when that gives more
                        target = int(round((a.x0 - LEFT_MARGIN) / PITCH))
                        n_rel = min(6, max(2, int(round(gap / PITCH))))
                        n = max(n_rel, target - (indent + pos))
                    out.append(" " * n)
                    pos += n
            cols.append((a.x0, pos, a))
            out.append(txt)
            pos += len(txt)
            prev = a
        s = "".join(out)
        if with_cols:
            return s, cols
        return s
