"""Assemble the text rows of one page from the extractor's lines."""

import collections

import extract as ex


class Row:
    __slots__ = ("y", "text", "line", "kind", "indent", "atoms")

    def __init__(self, y, text, line=None, kind="line", indent=0, atoms=None):
        self.y, self.text, self.line, self.kind = y, text, line, kind
        self.indent = indent
        self.atoms = atoms


def page_rows(page, fonts, stats, mark_scripts=True, events=None, page_no=0):
    items = ex.read_page(page, fonts, stats)
    items = ex.compose(items, stats)
    T = ex.text_size(items)
    ex.classify_rules(items, stats)
    lines = ex.build_lines(items, T, stats)
    lz = ex.Linearizer(mark_scripts=mark_scripts, stats=stats, events=events)
    rows = []
    for ln in lines:
        if not ln.items:
            continue
        atoms, residual = lz.line(ln, page_no)
        if not atoms and not residual:
            continue
        if atoms:
            indent = max(0, int(round((atoms[0].x0 - ex.LEFT_MARGIN) / ex.PITCH)))
            text, cols = lz.render(atoms, ln.size, with_cols=True, indent=indent)
            row = Row(ln.y, " " * indent + text, ln, "line", indent, atoms)
            row_cols = [(x0, indent + p) for (x0, p, a) in cols]
            rows.append(row)
        else:
            row_cols = []
        # residual pieces: rows at their own baselines, columns from the line
        byy = collections.defaultdict(list)
        for (y, x0, txt) in residual:
            byy[round(y, 1)].append((x0, txt))
        for y, pieces in byy.items():
            pieces.sort()
            s = ""
            for x0, txt in pieces:
                col = _col_for_x(x0, row_cols)
                if col < len(s) + (1 if s else 0):
                    col = len(s) + (1 if s else 0)
                s = s + " " * (col - len(s)) + txt
            rows.append(Row(y, s, ln, "residual"))
            stats["residual_rows"] += 1
    rows.sort(key=lambda r: r.y)
    return rows


def _col_for_x(x, row_cols):
    if not row_cols:
        return max(0, int(round((x - ex.LEFT_MARGIN) / ex.PITCH)))
    best = None
    for x0, c in row_cols:
        if x0 <= x + 0.5:
            best = (x0, c)
        else:
            break
    if best is None:
        x0, c = row_cols[0]
        return max(0, c - int(round((x0 - x) / ex.PITCH)))
    x0, c = best
    return c + max(0, int(round((x - x0) / ex.PITCH)))


def rows_to_text(rows):
    """Join rows into page text; a blank line marks large vertical gaps."""
    if not rows:
        return []
    gaps = sorted(b.y - a.y for a, b in zip(rows, rows[1:]) if b.y - a.y > 5)
    step = gaps[len(gaps) // 4] if gaps else 13.0     # about one baselineskip
    out = []
    prev = None
    for r in rows:
        if prev is not None and r.y - prev.y > 1.7 * step and r.y - prev.y > 20:
            out.append(("", None))
        out.append((r.text.rstrip(), r))
        prev = r
    return out
