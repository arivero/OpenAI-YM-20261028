"""Before/after symbol counts for the v1 (pdftotext) and v2 transcriptions.

Counts are taken inside the page text blocks only (fenced ``text`` blocks),
so headings and metadata do not contribute.

usage: python3 validate_counts.py OLD.md NEW.md [--json out.json]
"""

import json
import re
import sys

ITEMS = [
    ("∑ (U+2211)", "∑"), ("∫ (U+222B)", "∫"), ("ℝ (U+211D)", "ℝ"),
    ("ℤ (U+2124)", "ℤ"), ("ℂ (U+2102)", "ℂ"), ("ℕ (U+2115)", "ℕ"),
    ("⊗ (U+2297)", "⊗"), ("⨂ (U+2A02)", "⨂"), ("⊕ (U+2295)", "⊕"),
    ("⨁ (U+2A01)", "⨁"), ("∏ (U+220F)", "∏"),
    ("ϵ (U+03F5)", "ϵ"), ("ε (U+03B5)", "ε"),
    ("μ Greek mu (U+03BC)", "μ"), ("µ micro sign (U+00B5)", "µ"),
    ("′ prime (U+2032)", "′"), ("≠ (U+2260)", "≠"),
    ("\"6=\" (Poppler's ≠)", "6="), ("ℓ (U+2113)", "ℓ"), ("` backtick", "`"),
    ("∉ (U+2209)", "∉"), ("‖ (U+2016)", "‖"), ("∥ (U+2225)", "∥"),
    ("⋆ (U+22C6)", "⋆"), ("∂ (U+2202)", "∂"), ("∇ (U+2207)", "∇"),
    ("⟨ (U+27E8)", "⟨"), ("⟩ (U+27E9)", "⟩"), ("≤ (U+2264)", "≤"),
    ("≥ (U+2265)", "≥"), ("→ (U+2192)", "→"), ("∈ (U+2208)", "∈"),
    ("⊂ (U+2282)", "⊂"), ("∞ (U+221E)", "∞"), ("√ (U+221A)", "√"),
    ("ℏ (U+210F)", "ℏ"),
]


def blocks(path):
    out = []
    inside = False
    fence = None
    for line in open(path, encoding="utf-8"):
        s = line.rstrip("\n")
        if not inside:
            m = re.match(r"^(`{3,})text$", s)
            if m:
                inside = True
                fence = m.group(1)
            continue
        if s == fence:
            inside = False
            continue
        out.append(s)
    return "\n".join(out)


def counts(text):
    res = {}
    for label, pat in ITEMS:
        res[label] = text.count(pat)
    res["control markers [U+XXXX]"] = len(re.findall(r"\[U\+[0-9A-F]{4}\]", text))
    res["raw C0/C1 control characters"] = len(re.findall(r"[\x00-\x08\x0b-\x1f\x7f-\x9f]", text))
    res["Private Use Area (U+E000-F8FF)"] = len(re.findall(r"[-]", text))
    res["ligatures (U+FB00-FB06)"] = len(re.findall(r"[ﬀ-ﬆ]", text))
    res["unmapped markers [?FONT:XX]"] = len(re.findall(r"\[\?[A-Za-z0-9-]+:", text))
    res["bracket pieces (U+239B-23AD)"] = len(re.findall(r"[⎛-⎭]", text))
    res["script marks _{ / ^{"] = text.count("_{") + text.count("^{")
    res["characters"] = len(text)
    return res


def main():
    old, new = sys.argv[1], sys.argv[2]
    a = counts(blocks(old))
    b = counts(blocks(new))
    print("| item | before (v1, pdftotext) | after (v2) |")
    print("|---|---:|---:|")
    for k in a:
        print("| %s | %d | %d |" % (k, a[k], b[k]))
    if "--json" in sys.argv:
        with open(sys.argv[sys.argv.index("--json") + 1], "w") as f:
            json.dump({"before": a, "after": b}, f, ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
