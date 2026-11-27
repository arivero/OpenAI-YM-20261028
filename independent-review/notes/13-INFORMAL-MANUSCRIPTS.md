# The two informal manuscripts: transcription, structure, repetition and revision

**Independent note by Claude Opus 5.5 in Claude Code, 27 November 2026.** Section 9 reproduces the
answer of Claude Fable 5.2 to one question. Every count below comes from the scripts in
`scripts/manuscripts/` and `scripts/transcription/` run on the archived PDFs; the readings of individual passages are ours and unreviewed. Local paths are
written as `/path/to/ym-release`.

Questions answered:

1. Are the Markdown transcriptions of the two manuscripts correct?
2. How many sections and subsections do the manuscripts have, how many tokens does each hold, and what
   does that say about how texts of this length were handled within a model's context?
3. Which sections duplicate one another or do the same task, how, and why?
4. What changed between the October and November manuscripts, and is each change an enhancement or a
   correction?
5. What is happening with the mass gap and with the classical limit?

## 1. Sources

| | October | November |
|---|---|---|
| Title | *A Euclidean construction of four-dimensional Yang–Mills fields* | *Continuum Yang–Mills theory* |
| Archive | `yang-mills-group/OpenAI-informal-20261027` | `yang-mills-group/OpenAI-informal-20261115` |
| File and pages | `yang-mills-with-qcd-and-su5.pdf`, 1,149 | `continuum-yang-mills-theory.pdf`, 1,147 |
| SHA-256 | `2a765095…62e7496622` | `1b010c93…7c814fac24` |
| PDF created | 26 October 2026, 22:14 CET | 15 November 2026, 23:37 EST |
| Contents | Parts I–V pure Yang–Mills; VI massive QCD (printed p. 746); VII chiral SU(5) (p. 906) | Same Parts; VI from p. 760, VII from p. 923 |

The group pairs the November text with three Lean submissions: pure Yang–Mills with perturbative
matching (4 November), massive QCD (4 November) and chiral SU(5) (15 November).

## 2. The Markdown transcriptions

Each archive clone holds an untracked transcription next to the PDF (about 5.2 MB each). Both are
page-by-page dumps of Poppler's `pdftotext -layout`. Every one of the 1,149 and 1,147 page blocks is
byte-identical to a fresh extraction, and no page is missing. The transcriptions are therefore
faithful to the PDF text layer.

That text layer is lossy for mathematics. Both PDFs come from xdvipdfmx and embed Type 1 TeX math
fonts without ToUnicode maps: CMMI10, CMSY10, CMEX8, CMEX10 and MSBM10 in October, and in November
also CMMI8 and CMSY8, the 8-point fonts of subscripts and superscripts. Counts in the extracted text:

| Defect | October | November |
|---|---|---|
| ∑, ∫, ℝ, ℤ present (the v2 extraction below finds 1,198 and 1,453) | 0 | 0 |
| Primes kept as ′ (the rest become the digit 0: q′ → `q0`) | 2,719 | 444 |
| ≠ rendered as `6=` (correct ≠ in parentheses) | 140 (80) | 274 (0) |
| ℓ rendered as a backtick (correct ℓ in parentheses) | 334 (256) | 727 (33) |
| Glyphs shown as control characters, e.g. `[U+000F]ijk` for ϵ_ijk | 1,040 | 1,327 |
| Private-use pieces of large delimiters | 139 | 152 |
| Ligatures ﬀ ﬁ ﬂ, which break a search for "coefficient" | 3,825 | 3,902 |

Further losses of the same origin: ⟨x⟩ becomes `hxi`, ∥v∥ becomes `kvk`, ⋆ becomes `?`, a displayed ⊗
becomes `O` (equation (9.1), November p. 75), calligraphic letters lose their font, and sub- and
superscripts move to separate lines. Fractions split: October equation (108.14) prints
|m_i − µ_i| ≤ (3/2)δ_M and |m_j − µ_j| ≤ (5/2)δ_M, and the text layer reads `≤ 2 δM` with the numerators
3 and 5 on the following line.

Verdict: the transcriptions are reliable for prose, headings, page navigation and section-level
statistics, and unreliable for formulas. The November file is the worse of the two, because a prime
read as a zero changes symbols silently.

**A font-aware re-extraction (v2).** A Claude Opus 5.5 subagent wrote an extractor (PyMuPDF and
fontTools) that reads every glyph in content-stream order and decodes the TeX math fonts by font and
character code through explicit encoding tables: OML, OMS, OMX, OT1, the AMS U encodings of msbm and
msam, eufm and rsfs. All 2,012 encoding slots of the 36 embedded math fonts agree with the glyph names
in the font programs. The extractor composes accents, negations and primes, joins the pieces of large
delimiters, reads fraction bars from the TeX rules (written `a/b` or `(a)/(b)`), marks sub- and
superscripts as `_{…}` and `^{…}`, and places every outline heading and every run-in subsection heading
at its typeset line. Counts inside the page text, first transcription → v2:

| Item | October | November |
|---|---|---|
| ∑ | 0 → 901 | 0 → 1,039 |
| ∫ | 0 → 199 | 0 → 262 |
| ℝ / ℤ | 0 → 61 / 0 → 37 | 0 → 97 / 0 → 55 |
| Primes ′ | 2,719 → 2,719 | 444 → 2,368 |
| ≠ (with `6=`) | 80 (140) → 220 (0) | 0 (274) → 274 (0) |
| ℓ (with backticks) | 256 (334) → 590 (0) | 33 (727) → 758 (0) |
| ϵ | 206 → 650 | 2 → 588 |
| Control markers, private-use pieces, ligatures | 1,040, 139, 3,825 → 0 | 1,327, 152, 3,902 → 0 |

Equation (108.14) now reads as printed: in October `|m_{i}^{ren} − μ_{i}| ≤ 3/2 δ_{M} (1 ≤ i ≤ 3),
|m_{j}^{ren} − μ_{j}| ≤ 5/2 δ_{M} (4 ≤ j ≤ 6)`, in November `|m_{a}^{ren} − μ_{a}| ≤ 2δ_{M},
|(m_{a}^{ren} − m_{b}^{ren}) − (μ_{a} − μ_{b})| ≤ 4δ_{M}`; equation (9.1) shows `⨂_{i=1}^{n}`.

Validation by the subagent: 27 full pages compared with 110-dpi renders (title pages, contents,
figures, tables, all seven Parts, references), with text and formulas matching; 300 of 300 sampled
sub- and superscript attachments correct (at least 99.0% at 95% confidence); 857 run-in headings
checked against their typeset lines. We recounted the symbols in the v2 files and read both versions
of (108.14) against the render of October p. 860. Remaining defects: stacks without a fraction bar
(binomials, `\substack`, `cases`, matrices) stay row by row; fractions gain grouping parentheses; math
italic letters become plain ASCII; `\mathcal` and `\mathscr` differ only by an invisible variation
selector (U+FE01); table rules and figure drawings are absent.

The v2 files sit untracked next to the originals as `yang-mills-with-qcd-and-su5.v2.md` and
`continuum-yang-mills-theory.v2.md` (about 5.1 MB each). The extractor, its glyph tables and the
validation record are in `scripts/transcription/` and `work/transcription/`. The transcriptions
themselves stay unpublished here, because their rights status was never established.

## 3. Size and structure

Sections are the numbered entries of the PDF outline. Subsections are the run-in headings `N.M.`, and
sub-subsections `N.M.K.`, found at line starts; their numbering has no gaps in either version. Tokens
are o200k_base tokens of the text with running heads removed, runs of spaces collapsed and ligatures
expanded (the raw layout text has 1,100,556 and 1,114,116 tokens).

| Block | Sections Oct / Nov | Subsections | Sub-subsections | Tokens | Largest section | Median section | Median subsection |
|---|---|---|---|---|---|---|---|
| §1–5 | 5 / 5 | 7 / 7 | 0 / 0 | 20,106 / 20,681 | 6,380 / 6,395 | 4,005 / 4,000 | 859 / 869 |
| Part I | 14 / 14 | 36 / 36 | 25 / 25 | 166,763 / 166,725 | 31,073 / 30,994 | 9,341 / 9,385 | 2,463 / 2,445 |
| Part II | 15 / 15 | 25 / 25 | 1 / 1 | 111,217 / 111,902 | 22,390 / 22,532 | 5,643 / 5,646 | 3,317 / 3,313 |
| Part III | 14 / 14 | 27 / 27 | 0 / 0 | 50,126 / 50,210 | 11,092 / 11,147 | 3,286 / 3,298 | 974 / 973 |
| Part IV | 29 / 29 | 37 / 37 | 0 / 0 | 223,665 / 234,205 | 18,041 / 18,016 | 7,026 / 7,090 | 3,017 / 3,055 |
| Part V | 17 / 17 | 16 / 16 | 0 / 0 | 96,859 / 98,552 | 20,486 / 20,560 | 5,507 / 5,503 | 2,625 / 2,654 |
| Part VI | 20 / 20 | 43 / 43 | 0 / 0 | 145,110 / 149,845 | 16,123 / 15,719 | 5,526 / 5,786 | 1,787 / 1,787 |
| Part VII | 35 / 27 | 57 / 60 | 0 / 0 | 218,466 / 221,222 | 28,833 / 18,766 | 6,110 / 6,590 | 2,289 / 1,857 |
| Whole text | 149 / 141 | 248 / 251 | 26 / 26 | 1,035,274 / 1,059,844 | | | |

Distribution over the numbered sections, October / November: median 5,844 / 5,826 tokens, 90th
percentile 12,246 / 14,317, maximum 31,073 / 30,994 (§9, *Stationary coefficients and the kinetic
term*, in both). Sections above 8k tokens: 37 / 51; above 16k: 9 / 10; none above 32k. Subsections:
median 2,230.5 / 2,111 tokens, maximum 12,937 / 13,681. Per-section and per-subsection numbers are in
`work/manuscripts/oct27.structure.csv` and `nov15.structure.csv`.

**Cross-references.** We counted references of the form *Section, Theorem, Lemma, Proposition,
Corollary, Definition, Remark N[.M]* and *§N[.M]*: 3,471 in October, 3,066 in November. About 19% point
into the citing section itself, 45–48% to an earlier section of the same Part, 23–28% to an earlier
Part, and 9% forward. Measured between section starts, the median distance from citing to cited
section is 52,557 / 60,655 tokens, the 90th percentile 310,077 / 337,202, and 17% / 21% of references
reach back more than 200,000 tokens. The most cited sections are the foundations of Parts I–II: §8
(131 / 133 citations), §21 (117 / 117), §10, §22, §7, §9 and §23. In October, Part VII's own
one-step bound §125 is the most cited of all (137).

**What this suggests about the working context (our inference).** Every section, and every Part
(the largest is Part IV with 234k tokens), fits in a 256k-token window; the whole text needs about a
million tokens. One reference in five reaches back more than 200k tokens, mostly into a small set of
foundational theorems. The pattern fits a process that writes and revises section by section against
a stable index of earlier numbered statements, with the full text outside the window. A
million-token context would produce the same pattern, so the counts leave the process open.

## 4. Repetition: what is duplicated, how and why

**Verbatim duplication: none.** No two sections share more than 1.9% of their five-word sequences (the
largest pairs are §78/§80 in October and §33/§43 in November), and no sentence of fifteen or more
words occurs in two sections of the same version.

**The same task, written again.** TF-IDF similarity of content words (median 0.08 between sections)
singles out a chain of tasks that each theory runs once, with similarities of 0.29–0.38 between the
corresponding sections:

| Task | Pure Yang–Mills | QCD, Part VI | Chiral SU(5), Part VII (Oct / Nov) |
|---|---|---|---|
| One renormalization step of the density | §11 Exact regrouping, §12 Uniform gas estimates | §99 Density transfer with fermion insertions | §125 / §119 |
| Selecting a vacuum while keeping the local fields | §42 | §112 | §147 / §134 |
| Euclidean rotations from the stress tensor | Part III | §111 No outer torque and exact rotations | §146 / §133 |
| Relativistic reconstruction | §45 The relativistic boundary, §46 | §113 | §148 / §135–136 |

Inside Parts IV–V three pairs carry the same comparison in two settings (§76 and §90, §66 and §79,
§64 and §88), and each Part overview restates its main theorem (§95 and §96 at 0.41).

**How.** Part VI adapts the pure-gauge chain by citation: §99 cites §11 ten times and §12 eight times,
and 29 of its 35 references go to Parts I–III. October's Part VII rebuilt the chain inside itself:
§125 has 84 references, one of them to Parts I–III, and Part VII held 545 internal references. The
November Part VII leans on Part I more: §119 sends 13 of its 33 references to Parts I–III, and Part
VII has 145 internal references.

**Why (our reading).** Each matter Part changes the integrand: Grassmann fields with Wilson Dirac
kernels in Part VI, a chiral determinant whose phase must be fixed in Part VII. Every step of the
chain must then be proved again with the new fields, and the manuscripts re-run the chain, citing
the pure-gauge proofs where they carry over, instead of proving one abstract version once. The
October Part VII used a different regulator from Part I and so rebuilt the chain from scratch;
the November regulator lets more of Part I be reused.

## 5. October to November

**Scale.** In Parts I–VI all 114 sections keep their number and title. With the extraction
differences of Section 2 normalized away, 25,463 sentences are unchanged, 990 are edited (353 with
changed prose words, 637 with only mathematical tokens changed), 1,445 are inserted and 528 deleted:
about 10.8k words removed and 26.1k added. The 185 numbered statements of October's Parts I–VI all
reappear; November adds four (Proposition 69.1, Corollary 71.2, Proposition 71.3, Corollary 73.3), and
October's Theorem 69.1 becomes Theorem 69.2. The largest edits sit in §71 (+4.2k words), §110, §108,
§87, §73, §29, §112 and §111. Part VII is a new construction: 35 sections and 86 numbered statements
become 27 and 56, and only the overview and the regulator section have counterparts. The November
text never mentions the October version. Section-by-section counts: `work/manuscripts/version_pairs.csv`.

**Classified changes.**

| Topic | October | November | Class |
|---|---|---|---|
| Infinite volume | "We then pass to infinite volume along a subsequence"; mesh limits "at each sufficiently large admitted fixed period" | "Every increasing sequence of the prescribed volumes admits an infinite-volume subsequence"; mesh limits "at every prescribed period"; Proposition 69.1: one subsequence serves the hierarchy and every auxiliary limit of the matching comparisons | Strengthening. Proposition 69.1 states and proves a compatibility of subsequences that October asserted in its main theorem without a separate statement |
| What is left open | "The mass gap remains open." | "We do not prove the existence of a mass gap, or that the infinite-volume limit and its chosen vacuum sector are unique." | Clarification |
| Perturbative matching | coefficients matched "to conventional perturbation theory order by order" | "In a common normalization of the fields and coupling", agreement "with modified minimal subtraction to every fixed perturbative order"; truncation at order q leaves O(\|g\|^(q+1)) | Precision |
| Vacuum phases | — | Corollary 71.2: correlations of any two character phases, or of a phase and the unselected state, differ by O(r^γ) for every 0 < γ < 4 at short distance | New result |
| Determining the OPE | — | Proposition 71.3: the OPE field is fixed to O(g^(q+1)) by two separated correlation measurements; Corollary 73.3: nested products in the perturbative prescription | New results |
| QCD quark masses | six chosen flavor pairs E = {12, 13, 23, 14, 15, 16}, exact inversion; "No fit to the other nine pairs enters the definition" | "An equal-weight fit to one axial coefficient for each of the fifteen unordered flavor pairs"; bounds 2δ_M per mass, 4δ_M per difference | Enhancement: removes the arbitrary choice of six pairs. Exact computation gives the sharp constants of the equal-weight fit, 3/2·δ_M and 2δ_M, so the stated bounds hold with room |
| QCD stress conservation | "Only one combination of the gauge and six quark tensors is conserved, modulo the identity." | "Modulo the identity, the kernel in the neutral, charge-conjugation-even symmetric tensor space through weight four is one-dimensional." | Wording narrowed to the proved scope |
| Energy exchange | Abstract: "In both theories, stress correlations show that the gauge and matter fields exchange energy and momentum." | Abstract: "Stress correlations in QCD show that quarks and gluons exchange momentum." | Overstatement in the abstract corrected; the QCD sections say "momentum exchange" in both versions |
| Literature | Bałaban's strategy credited in general; "In Part II, we go beyond previous work" | Adds Bałaban's small-field and large-field decomposition, Magnen–Rivasseau–Sénéor, Wilson and Zimmermann on the OPE, Bochicchio et al., Tanaka, Caracciolo et al., Dalla Brida–Giusti–Pepe, Georgi–Glashow, Wang–Wen, Narayanan–Neuberger; the "beyond previous work" sentence is gone | Attribution improved |
| SU(5) generations | "either one or three generations" | three generations only; no reason given | Narrowing. Our reading: the new handedness test uses currents that change generation, which need at least two generations |
| SU(5) phase of the chiral amplitude | one auxiliary singlet per generation, a sphere-valued pairing field, Pfaffian overlap f(x) = Pf(V†C_xV) | overlap amplitude in the sense of Narayanan–Neuberger, with a phase prescription on plaquettes near the identity | New construction |
| SU(5) results | an oriented three-current correlation detects handedness; stress exchange "defines a running coupling with the predicted one-loop coefficient" | three-point functions detect the handedness of both representations; a connected correlation of a matter current with a gauge pseudoscalar is bounded away from zero on an open set of spacelike pairs; the fitted coupling gives 43/3 over long ultraviolet intervals | New results. The value checks: 55/3 − 3 · (2/3)(1/2 + 3/2) = 43/3 for three generations of 5̄ ⊕ 10 |

**Enhancement or error.** We found no place where November states or shows that an October theorem
was false. The corrections concern wording (energy and momentum in both theories, one conserved
combination) and the arbitrary six-pair mass convention, whose October inversion was correct. The
replacement of Part VII may answer a problem in the October chiral construction; the text gives no
reason, and the question stays open here. For the November construction, the group's chiral
assessment (`chiral/docs/assessment-1`, 25 November) places the reflection-positivity step next to
the obstruction of Lu and Shao (arXiv:2611.20084, §3.2) for the full free overlap Weyl-field algebra
at finite spacing: the proof establishes exact positivity for an auxiliary functional built from
different regulator data, on observables of even fermion parity supported away from the reflection
plane, and passes it to the limiting expectations.

## 6. What the group asked, and when

| Request | Where, and when it became public | November |
|---|---|---|
| Convergence, rather than convergent subsequences, and uniqueness of the infinite-volume limit (open question 1) | Group's October assessment, `YM/docs/assessment-1`, committed 10 November | Subsequences from every sequence of volumes; uniqueness explicitly unclaimed |
| A probability measure for the continuum theory (2) | same | Absent from the abstract and the main theorem |
| A uniform mass gap with exponential decay and a spectral gap of the OS Hamiltonian (3) | same | Explicitly unclaimed |
| Wilson loops and the area law (4) | same | Absent; "area law" occurs in neither version |
| Single-particle states (5) | same | Absent |
| Residuals of the nine other flavor pairs, and a comparison of alternative six-pair schemes | Group's Part VI review, revision 0.2 (`QCD/docs/informal-part-VI-review-r02`), dated 15 November, committed 24 November | All fifteen pairs enter an equal-weight fit |
| Relative (divided) errors for the small stress-mixing signal (Q10) | same | The claim is narrowed to the stated tensor space; whether the divided estimates changed needs a reading of §109 |

The Part VI review carries the date on which the November PDF was created and was committed nine
days later, so the public record cannot show whether the authors saw it.

## 7. The mass gap

Both versions place the mass gap outside the theorem, and November says so in its abstract and
introduction (p. 4: "The harder task of proving a mass gap, meaning a strictly positive lower bound on
energies above the vacuum, remains open"). The occurrences of "spectral gap" in Parts VI–VII belong
to lattice operators (the Hermitian Wilson kernel on plaquettes near the identity, the massive Wilson
Dirac kernel) and serve as technical tools.

The structure measured above shows where the construction stops, in agreement with
[SCHEME.md](../SCHEME.md) §5. Every quantitative estimate lives between the lattice spacing and the
unit physical length, where the running coupling is small: the construction fixes a reference
coupling and a prescription, small enough for the block-spin estimates (p. 34: "the reference
coupling and the prescription remain fixed"). The infinite-volume limit is reached by compactness,
reflection positivity and symmetry, which carry axioms through limits and carry no rates. A mass gap is a rate: exponential
clustering at distances of order 1/Λ. With the reference coupling g small at unit length, asymptotic
freedom places that distance at about exp(8π²/(β₀g²)) unit lengths, β₀ = 11N/3 for SU(N), so a proof
needs of order 8π²/(β₀g² ln L) further block steps of ratio L beyond the last one the manuscripts
take, ending where the coupling is of order one. The November revision leaves this side unchanged:
its new statements (Proposition 69.1, Corollary 71.2, Proposition 71.3, Corollary 73.3) and its new
Part VII results concern short distances or the selection of subsequences and phases. Section 9
lists the infrared-facing estimates the construction does contain; the closest, the low-energy bound
(46.4)–(46.5), is saturated by a free massless field and so cannot detect a gap.

## 8. The classical limit

Section 2 of the manuscript (November pp. 11–12) gives the standard reading. Writing A = gB, the
quadratic action is dim 𝔤 copies of free Maxwell theory, the cubic and quartic terms carry g and g²,
and "in units where [ħ ≠ 1], the dimensionless parameter is really ħg². So taking g → 0 in units where
ħ = 1 is equivalent to the semiclassical limit ħ → 0."

On that side the construction makes precise statements. Short-distance correlations and OPE
coefficients agree with MS-bar perturbation theory to every fixed order, with an O(|g|^(q+1)) remainder
(Part V and §4); this is the loop expansion around the classical theory, proved as an asymptotic
expansion. Section 66 (p. 555) relates the stress trace to the renormalized action density through
the trace anomaly, with a coefficient fixed by the beta function, and the introduction (p. 7) uses
the short-distance behaviour of the trace for "the non-freeness results, making precise further ways
in which the constructed theory differs from a free theory". Classically the theory is scale
invariant and the trace vanishes; the anomaly coefficient is proportional to the beta function, which
vanishes as g → 0. Corollary 71.2 adds that the vacuum phases agree at short distance.

The classical limit cannot see the gap. In pure Yang–Mills g is a choice of length unit, so g → 0
moves the reference length into the ultraviolet of one fixed theory. The scale
Λ ∝ exp(−8π²/(β₀ħg²)), and with it any mass gap, vanishes faster than every power of ħg² as ħ → 0;
instanton weights exp(−8π²/(ħg²)) behave the same way. Fixed-order agreement constrains nothing that
is exponentially small in 1/g². The classical limit and the mass gap sit at the two ends of one
renormalization-group trajectory, and the manuscripts control the classical end.

## 9. Where are the levers for the mass gap? Answer by Claude Fable 5.2

The question was put to Claude Fable 5.2 on 27 November 2026 with the sources listed and none of our conclusions: *where are the levers that the authors were planning to push for the mass gap?* Its answer follows unedited apart from heading levels. We checked its Lean, README and assessment line references and four of its page quotes (November pp. 346, 391, 765, 1144); all match, and the QCD target sentence runs over lines 28–29 of `Statement.lean`.

Sources: October PDF (Oct), November PDF (Nov), Lean trees `OpenAI-YM-20261028` and `OpenAI-YM-20261104/lean`, QCD and chiral Lean trees, `YM/docs/assessment-1.md`. Tags: **[R]** read in the source at the cited place; **[I]** my inference.

### Answer

The authors set up no lever aimed at the mass gap. Full-text keyword searches of both dumps and of the Lean comments, together with the scope statements (Nov pp. 1, 4, 24, 1144), turn up no hypothesis, conditional theorem or named next step toward one [R]. The searches find no area law, string tension, correlation length, conjecture or exponential-clustering statement; "strongly coupled" and "glueball" occur only in citations [R]. I searched the two million-token texts selectively, so this absence rests on searches plus the sections cited below. The one forward-looking sentence sits in the November Lean README (`OpenAI-YM-20261104/README.md:15`): a gap and uniqueness "would require significantly more control over the infrared behaviour of the theory" [R]. The Yang–Mills group reads the release the same way: "The construction provides no evidence for or against a mass gap in the theory" (`YM/docs/assessment-1.md:170`) [R].

The construction does contain a short list of infrared-facing estimates and objects. They were built for vacuum uniqueness, rotation covariance and the non-freeness test [R]. A gap proof would have to strengthen these, and the table orders them by closeness.

The closest object is the low-energy bound (46.4)–(46.5). The spectral weight of a smeared word vector AΩ at energies in (0, u] is at most C(A)u², uniformly over vacuum characters, and the heat semigroup reaches the vacuum projection at rate s⁻² [R; checked on the rendered page, Nov p. 391]. This is the only infrared estimate that reaches the formalization: the structure `Completed` carries it as the fields `light` and `heat`, described there as "low-energy and heat estimates" [R]. The public challenge statement keeps `positiveEnergy` and `uniqueVacuum` and drops the rate [R]. A mass gap is the same statement with zero in place of C(A)u² below some Δ [I]. The proof uses spacelike commutativity, forward-cone support and character-uniform norm bounds [R]. A free massless scalar field saturates the u² rate, so the argument cannot separate a gapped theory from a gapless one [I].

### Table

| lever | where | short quote | what it would have to deliver for a gap | obstacle |
|---|---|---|---|---|
| 1. Low-energy spectral weight and heat decay, uniform over characters | Nov §46.4, (46.4)–(46.5), p. 391; Oct same numbers, p. 390. Lean Oct `OpenAI-YM-20261028/YM/EveryPhase/Extension.lean:57-63`, proofs `Light.lean:221`, `Decay.lean:173`; Nov `OpenAI-YM-20261104/lean/YM/EveryPhase/Extension.lean:50-56` | "This estimate controls only positive energies, which may approach zero; it leaves the atom at zero unrestricted." [R] | [I] ν_A{0 < p⁰ < Δ} = 0 for one Δ > 0 and every word A; equivalently C(A)e^(−Δs) on the right of (46.5) | [R] Inputs are locality, cone support and α-uniform norms. [I] A free massless scalar saturates u²; the method is blind to a gap |
| 2. Simple zero eigenvalue of H_α; clustering with no rate | Nov Thm 46.1 p. 389, Lemma 46.3 (46.7)–(46.8) p. 393; Oct pp. 388, 392. Lean `OpenAI-YM-20261028/PublicTheory.lean:268-278`; Nov `OpenAI-YM-20261104/lean/YangMills/Wightman.lean:226-236` | "Positive energies may still accumulate at zero, and different characters may give different phases." [R] | [I] Isolation of 0 in the spectrum of H_α: an exponential rate in (46.7)–(46.8). In Lean, one more field of `W0`: the energy–momentum projection on {0 < time p < Δ} vanishes | [R] The limits come from strong convergence e^(−tH) → P_vac (46.10). [I] Strong convergence carries no rate |
| 3. Low-energy stress estimates from reflection positivity along several axes plus conservation | Nov §§36–38, Lemma 38.1 (38.2)–(38.3), pp. 359–360; Oct pp. 358–359. Parallel arguments in Nov §111 (QCD) and §133 p. 1089 (SU(5); cites §37) | "Euclidean time evolution suppresses high energies at large distances. Low energies require a different argument." [R, Nov p. 1089] | [I] Zero stress spectral mass on 0 < E < Δ, in place of the bounds C e u^(−ε) and C w⁴u^(−ε)/e | [R] Built to make the outer angular flux vanish. [I] Power laws with an ε loss; the inputs hold in any reflection-positive theory with a conserved stress |
| 4. Spectral measure M of the centred stress trace Θ_c | Nov Prop. 92.1, (92.1)–(92.2), p. 750; Oct pp. 736–737. Lean `OpenAI-YM-20261028/YM/TraceExtension/Belfry.lean:26`, `Endpoint.lean:71` | "Write M = M_Θc for the centered exact stress trace measure." [R] | [I] supp M inside {p² ≥ Δ²}: the gap in the scalar channel, for a field whose trace coefficient d₂ is nonzero [R] | [R] The result is the scaling limit of μ⁻⁸(log μ)² M(μ·) as μ → ∞. [I] Ultraviolet asymptotics leave the mass of M near p = 0 free |
| 5. Volume-uniform reflection bounds; global bound on separated correlations | Nov §1 p. 6, Hypothesis 5.1(1) p. 24; Oct pp. 6, 24 | "globally on the separated configuration space its correlation is bounded by C(δ ∧ 1)^(−A)" [R] | [I] A bound on connected correlations that decays in the separation δ, uniformly in the period R | [R] The bound is constant for δ ≥ 1; infinite volume is reached along subsequences |
| 6. End of the renormalization-group trajectory at the reference length | Nov Def. 4.1 and (4.1) p. 22, §16 p. 196, §48 p. 402; Oct pp. 21, 196, 401 | "Choose J0 = j0 ≥ 4, J1 = J0, and β̄ large enough for the first plateau." [R] | [I] Block integration continued beyond a₀ = 1 to lengths of order exp(β̄/b), or a gap for the level-zero effective lattice theory at large β̄ | [I] Every Part I estimate needs a small coupling; the remaining problem is the weak-coupling lattice gap itself |
| 7. Holomorphy in the coarse coupling | Nov Prop. 34.1 p. 340, closing remark p. 346; Oct pp. 339, 345 | "No uniform infinite-volume analytic assertion follows from this argument." [R] | [I] A disk independent of the period; volume-uniform analyticity usually accompanies exponential clustering | [R] "The complex disk for normalized correlations may depend on the period." |

### Where the construction stops

The block integrations run from the cutoff a_N up to a₀ = 1, where the inverse coupling equals β̄, and β̄ is taken large [R]. The running law is β_m = β̄ + b log(1/a_m) + o(log(1/a_m)) with b = 11C_A/24π² [R, (4.1)]. Periods are integers in units of a₀, and the limit R → ∞ is taken along subsequences under chessboard bounds [R]. Lengths between 1 and R therefore receive no multiscale analysis [I]. A one-loop extrapolation of (4.1) puts the expected gap scale at lengths of order exp(β̄/b), deep inside that region [I]. Rows 1–5 rest on reflection positivity, locality and stress conservation, which a free massless theory also satisfies [I]. A gap proof needs a dynamical infrared input, and the manuscripts attempt none [I].

### October versus November

- Rows 1–4, 6 and 7 carry the same statements and equation numbers in both versions; page numbers shift by at most one before Part IV and by fourteen at Proposition 92.1. `analysis/version_diff.json` (output of `scripts/manuscripts/ymdiff.py`) shows §37 unchanged and §§36, 38, 42, 44, 46, 92 with edits limited to typography, added citations and reworded lead-ins [R]. The Lean fields `light` and `heat` are identical [R].
- Row 5: October takes limits "at each sufficiently large admitted fixed period" and has "one common period subsequence". November takes "every prescribed period" and extracts a subsequence "from every strictly increasing sequence of the prescribed periods" [R]. Neither gives a rate.
- November adds Corollary 71.2 (p. 605): two vacuum phases differ by O(r^γ), γ < 4, at short distance [R]. It confines phase dependence to vacuum values of weight-four fields [I] and says nothing at long distance.
- November adds §141, ending: "These results leave a separate spectral question" (p. 1144) [R]. October ends with §149, "Common parameters" [R].
- October's SU(5) scope sentence lists "the mass gap, and confinement" as open (p. 911) [R]. November has no counterpart [R].
- Abstract: "The mass gap remains open" becomes "We do not prove the existence of a mass gap, or that the infinite-volume limit and its chosen vacuum sector are unique" [R].
- README: October calls a gap "outside its scope" (`OpenAI-YM-20261028/README.md:26`); November names infrared control as the missing ingredient [R].
- Row 3 in Part VII: October estimates the outer flux on the periodic tori with discrete frequencies (§146, p. 1128); November works on the mean Euclidean state (§133) [R].

Parts VI and VII add no lever. The QCD overview says no "claim of confinement or a spectral gap is needed here" (Nov p. 765), and the QCD Lean target states "Particle masses, spectral gap and confinement are not requested" (`OpenAI-QCD-20261104/proof/YM/Massive/Target/Statement.lean:28`) [R].


## 10. Reproduction

```sh
cd /path/to/ym-release            # holds the clones OpenAI-informal-20261027 and OpenAI-informal-20261115
sh /path/to/ym-release/fork-review/independent-review/scripts/manuscripts/run.sh
python3 .../scripts/manuscripts/ymdiff.py 108 108   # word diff of one section pair
python3 .../scripts/manuscripts/ymdiff.py front     # title page and abstract
```

The v2 transcription of one manuscript:

```sh
python3 scripts/transcription/transcribe.py IN.pdf OUT.v2.md --stats OUT.stats.json
python3 scripts/transcription/validate_counts.py OLD.md OUT.v2.md --json counts.json
```

Requirements: Poppler `pdftotext`, Python 3.11 with pypdf 6.9.2 and tiktoken (o200k_base); for the v2
transcription also PyMuPDF and fontTools. The statistics scripts write to `analysis/` (override with
`YM_ANALYSIS`), including files with the full manuscript text. Only text-free outputs are kept here:
`work/manuscripts/` holds the structure tables, the version pairs, the same-task scores, the Part
table and `summary.json`; `work/transcription/` holds the validation record and the symbol counts.

## Status

| Item | Status |
|---|---|
| Byte identity of the transcriptions with `pdftotext -layout`; glyph and font counts | Machine-checked here |
| v2 transcription: glyph-table agreement, visual page comparison, script sampling | Run by an Opus subagent; symbol counts and two equations rechecked by us |
| Section, subsection and token statistics; cross-reference counts | Machine counts; heading detection checked for numbering gaps |
| Verbatim overlap and same-task similarity | Machine counts; the account of how and why is our reading |
| October–November sentence and statement counts | Machine counts with glyph normalization |
| Classification of the changes, the mass-gap and classical-limit sections | Our interpretation of quoted passages and standard physics; unreviewed |
| Sharp error constants of the equal-weight mass fit; the 43/3 coefficient | Exact computation here |
| Section 9 | Answer of Claude Fable 5.2 to one question; unreviewed |
