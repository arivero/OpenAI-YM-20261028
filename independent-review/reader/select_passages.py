"""Build the nested working abridgments from the two font-aware v2 transcriptions."""

import argparse
import re
from dataclasses import dataclass, field
from pathlib import Path


OCT = "yang-mills-with-qcd-and-su5"
NOV = "continuum-yang-mills-theory"
JOINT = "wilson-lattice-to-continuum"
DATES = {OCT: "October", NOV: "November"}
ARCHIVES = {OCT: "20261027", NOV: "20261115"}
PARTS = {
    1: "The question and the construction",
    6: "I. The Euclidean measure and its continuum limit",
    20: "II. Renormalized observables and correlations",
    35: "III. Relativistic reconstruction",
    49: "IV. The operator product expansion",
    78: "V. Comparison with conventional perturbation theory",
    95: "VI. Massive six-flavor QCD",
    115: "VII. Chiral SU(5)",
}
# October passages needed in addition to November's account of the shared Parts.
OCT_VARIANTS = {4, 69, 71, 96, 108, 109}
# Readers need proportionally more space for the connecting arguments at late stages.
OVERVIEWS = {4, 6, 20, 35, 48, 49, 68, 71, 78, 87, 92, 93, 94, 95, 96,
             108, 109, 114, 115, 116, 125, 138, 139, 140, 141, 149}
DECLARATION = re.compile(r"^(Theorem|Proposition|Lemma|Corollary|Definition|Hypothesis) \d+\.\d+")
RUNNING = ("CONTINUUM YANG-MILLS THEORY", "THE EUCLIDEAN WILSON CONSTRUCTION OF YANG-MILLS FIELDS")
DISPLAY = re.compile(r"^\s*\(\d+\.\d+[a-z]?\)\s{2,}")
HEAD = re.compile(r"^(#{1,4}) (\d+(?:\.\d+)*)\.\s+(.*)")
KEY = re.compile(r"\b(Wilson|positivity|vacuum|phase|normalization|remainder|gauge|continuum|"
                 r"determinant|mass|handedness|coefficient|stress|reflection|finite|limit|"
                 r"chirality|conservation|measur\w*|interaction|subsequence|estimate)\b", re.I)
LOGIC = re.compile(r"\b(because|ensures?|implies?|requires?|whereas|therefore|in particular|"
                   r"for example|in order|in turn|so that|it follows|allows? us)\b", re.I)


def length(s):
    return len(s.split())


@dataclass(frozen=True)
class Passage:
    text: str
    size: int
    score: float
    position: int


@dataclass
class Section:
    source: str
    number: int
    title: str
    page: int
    passages: list = field(default_factory=list)

    def with_passages(self, keep):
        return Section(self.source, self.number, self.title, self.page,
                       sorted(keep, key=lambda p: p.position))


def printed_words(lines):
    return set(re.findall(r"[A-Za-z]+(?:-[A-Za-z]+)*", " ".join(lines)))


def flat(lines, vocabulary):
    result = ""
    for line in lines:
        s = " ".join(line.split()).replace("\ufe01", "")
        if result.endswith("-") and re.search(r"[a-z]{2}-$", result) and re.match(r"[A-Za-z]", s):
            # Keep real compounds such as short-distance and gauge-invariant.
            left = re.search(r"([A-Za-z]+)-$", result)[1]
            right = re.match(r"[A-Za-z]+", s)[0]
            hyphenated = left + "-" + right in vocabulary
            if hyphenated or re.search(r"\b(short|long|gauge|small|large|finite|one|two|three|low|high|non|"
                         r"fixed|weak|scale|multi|real|full|space|time|cross|off|on|tree|first)-$", result):
                result += s
            else:
                result = result[:-1] + s
        else:
            result += (" " if result else "") + s
    return result


def is_display(line):
    return bool(DISPLAY.match(line)) or len(line) - len(line.lstrip()) >= 14


def make_passage(lines, index, sub, vocabulary):
    chunks, prose, equation = [], [], []

    def flush():
        if prose:
            chunks.append(flat(prose, vocabulary))
            prose.clear()
        if equation:
            chunks.append("```text\n" + "\n".join(x.strip() for x in equation) + "\n```")
            equation.clear()

    for line in lines:
        display = is_display(line)
        if (display and prose) or (not display and equation):
            flush()
        (equation if display else prose).append(line)
    flush()
    body = "\n\n".join(chunks)
    if not body:
        return None
    size = length(body)
    clean = " ".join(body.split())
    words = re.findall(r"\b[a-zA-Z]{3,}\b", clean)
    readable = min(1.0, len(words) / max(size, 1))
    score = 3 * readable + min(1.1, len(set(KEY.findall(clean))) * 0.14)
    score += min(1.0, len(LOGIC.findall(clean)) * 0.28)
    score += 2.3 if index == 0 else (0.85 if sub else 0)
    score += 1.25 if DECLARATION.match(clean) else 0
    score += 0.35 if 33 <= size <= 210 else -0.2
    score -= 1.4 if size < 15 or size > 550 else 0
    score -= 0.75 if clean.startswith(("Proof.", "Step ", "Indeed", "Hence", "Thus", "Finally,")) else 0
    score -= 0.65 if clean.startswith("```") else 0
    score -= min(1.0, (clean.count("Section ") + clean.count("Lemma ")) * 0.13)
    return Passage(body, size, score, index)


def read_v2(path, source):
    sections, lines = [], []
    sec = None
    page = 0
    raw_lines = path.read_text().splitlines()
    vocabulary = printed_words(raw_lines)
    first_in_sub = False
    echo = ""
    fenced = False

    def flush():
        nonlocal lines, first_in_sub
        if lines and sec is not None:
            item = make_passage(lines, len(sec.passages), first_in_sub, vocabulary)
            if item:
                sec.passages.append(item)
                first_in_sub = False
        lines = []

    for raw in raw_lines:
        if raw.startswith("<a id=\"pdf-page-"):
            page = int(re.search(r"pdf-page-(\d+)", raw)[1])
            continue
        if raw.startswith("```"):
            fenced = raw == "```text"
            continue
        if not fenced:
            if raw == "# References":
                break
            heading = HEAD.match(raw)
            if not heading:
                continue
            flush()
            _, num, title = heading.groups()
            echo = num + ". " + title
            if "." not in num:
                sec = Section(source, int(num), title, page)
                sections.append(sec)
            first_in_sub = True
            continue
        s = raw.strip()
        normal = s.replace("–", "-").replace("—", "-")
        if not s or sec is None or s == str(page) or any(n in normal for n in RUNNING):
            continue
        if echo:
            norm = " ".join(s.split())
            if norm.rstrip(".") == echo.rstrip("."):
                echo = ""
                continue
            if norm.startswith(echo + ". "):
                raw = "  " + norm[len(echo) + 2:]
            echo = ""
        if re.match(r"^\s*Part [IVX]+\.", raw):
            continue
        indent = len(raw) - len(raw.lstrip())
        start = (indent == 2 and re.match(r"[A-Z(‘“]", s)) or DECLARATION.match(s) or s.startswith("Proof.")
        if 2 <= indent <= 8 and re.match(r"^\(\d+\)\s", s):
            start = True
        if not indent and re.match(r"[A-Z][a-zA-Z -]{4,68}\. [A-Z]", s):
            start = True
        if start and lines and not lines[-1].rstrip().endswith(("-", ",", "=", ":", " and", " the", " of")):
            flush()
        lines.append(raw)
    flush()
    return sections


def link(sec):
    return (f"https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-{ARCHIVES[sec.source]}"
            f"/main/{sec.source}.pdf#page={sec.page}")


def front(name, ver):
    if name == JOINT:
        title = "The Wilson lattice and continuum fields"
        note = ("November supplies the common sections. Selected October sections record variant statements, "
                "and each chiral construction is identified by edition.")
    else:
        title = ("A Euclidean construction of four-dimensional Yang–Mills fields" if name == OCT
                 else "Continuum Yang–Mills theory")
        note = f"Passages from the {DATES[name]} manuscript follow its original section order."
    return (f"# {title} · working abridgment v{ver}\n\n{note} "
            "Section numbers refer to the original. The links identify the source PDFs. "
            "The final paper gives a continuous exposition and typeset equations.\n")


def render(name, ver, sections, include_text=True):
    out = [front(name, ver)]
    last = None
    for sec in sections:
        part = max(n for n in PARTS if n <= sec.number)
        group = (part, sec.source if name == JOINT and part == 115 else "")
        if group != last:
            title = PARTS[part]
            if group[1]:
                title += " · " + DATES[group[1]]
            out.append("\n## " + title + "\n")
            last = group
        out.append(f"\n### {sec.number}. {sec.title}\n\n"
                   f"[{DATES[sec.source]}, p. {sec.page}]({link(sec)})\n")
        if include_text:
            for item in sec.passages:
                out.append("\n" + item.text + "\n")
    return "".join(out)


def select(name, ver, sections, target):
    """Reserve an introduction for each section, then fill section-weighted budgets."""
    budget = target - length(render(name, ver, sections, include_text=False))
    chosen, used = [], []
    weights = [(1.35 if s.number in OVERVIEWS else 1.0) *
               sum(p.size for p in s.passages) ** 0.88 for s in sections]
    weight_sum = sum(weights)
    for sec, weight in zip(sections, weights):
        quota = budget * weight / weight_sum
        pool = sec.passages
        prefer = [p for p in pool if 18 <= p.size <= quota and not p.text.startswith("```")]
        if prefer:
            first = prefer[0]
        else:
            first = min(pool, key=lambda p: p.size)
        chosen.append({first})
        used.append(first.size)
    order = [sorted((p for p in sec.passages if p not in chosen[i]),
                    key=lambda p: (-p.score, p.position)) for i, sec in enumerate(sections)]
    for i, ranked in enumerate(order):
        quota = budget * weights[i] / weight_sum
        for item in ranked:
            if used[i] + item.size <= quota:
                chosen[i].add(item)
                used[i] += item.size
    # Late passes may have a section with one long surviving statement. Keep
    # every section and release optional text elsewhere before filling the balance.
    if sum(used) > budget:
        for i in sorted(range(len(sections)), key=lambda n: used[n] / weights[n], reverse=True):
            if sum(used) <= budget:
                break
            shortest = min(sections[i].passages, key=lambda p: p.size)
            chosen[i] = {shortest}
            used[i] = shortest.size
    room = budget - sum(used)
    # Allocate indivisible remainders first to the most under-represented sections.
    surplus = sorted(((used[i] / weights[i], -p.score, i, p.position, p)
                      for i, sec in enumerate(sections) for p in sec.passages if p not in chosen[i]))
    for _, _, i, _, item in surplus:
        if item.size <= room:
            chosen[i].add(item)
            room -= item.size
    return [sec.with_passages(chosen[i]) for i, sec in enumerate(sections)]


def fuse(october, november):
    joint = []
    for sec in november:
        if sec.number == 115:
            joint.extend(s for s in october if s.number >= 115)
        joint.append(sec)
        if sec.number in OCT_VARIANTS:
            variant = next(s for s in october if s.number == sec.number)
            normalized = {" ".join(p.text.lower().split()) for p in sec.passages}
            material = [p for p in variant.passages if " ".join(p.text.lower().split()) not in normalized]
            if material:
                joint.append(variant.with_passages(material))
    return joint


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("october_v2", type=Path)
    ap.add_argument("november_v2", type=Path)
    ap.add_argument("output", type=Path)
    args = ap.parse_args()
    args.output.mkdir(parents=True, exist_ok=True)
    last = []

    def save(name, ver, sections):
        content = render(name, ver, sections)
        path = args.output / f"{name}.v{ver}.md"
        path.write_text(content)
        print(f"{path.name}\t{length(content)}")
        return length(content)

    for name, path in [(OCT, args.october_v2), (NOV, args.november_v2)]:
        sections = read_v2(path, name)
        if [s.number for s in sections] != list(range(1, (149 if name == OCT else 141) + 1)):
            raise ValueError(f"Unexpected section order in {path}")
        count = length(path.read_text())
        print(f"{path.name}\t{count}")
        for version in range(3, 7):
            sections = select(name, version, sections, round(count / 2))
            count = save(name, version, sections)
        last.append(sections)
    sections = fuse(*last)
    count = save(JOINT, 6, sections)
    for version in [7, 8]:
        sections = select(JOINT, version, sections, round(count / 2))
        count = save(JOINT, version, sections)


if __name__ == "__main__":
    main()
