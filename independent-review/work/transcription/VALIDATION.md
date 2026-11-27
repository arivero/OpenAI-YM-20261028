# Validation of the v2 transcriptions

*Published copy for note 13. The scripts named below are in `scripts/transcription/`; the page renders and sample images stay with the local working copy.*

Prepared 27 November 2026. All work ran locally; no page content was sent to any external service. The git clones were left unchanged apart from the two new untracked `.v2.md` files.

| | October manuscript | November manuscript |
|---|---|---|
| PDF | `OpenAI-informal-20261027/yang-mills-with-qcd-and-su5.pdf`, 1149 pages | `OpenAI-informal-20261115/continuum-yang-mills-theory.pdf`, 1147 pages |
| v1 (pdftotext dump) | `…/yang-mills-with-qcd-and-su5.md` | `…/continuum-yang-mills-theory.md` |
| v2 (this work) | `…/yang-mills-with-qcd-and-su5.v2.md` | `…/continuum-yang-mills-theory.v2.md` |

In the tables below, "Oct" and "Nov" refer to these two documents.

## 1. Method

The extractor reads each page with MuPDF's text trace (PyMuPDF 2.2, installed in a scratch directory), which yields every glyph in content-stream order with its font, size, origin, advance and glyph id.

1. **Decoding** (`fontinfo.py`, `glyphtables.py`). The embedded CFF font programs are parsed with fontTools. Each glyph id gives the glyph name, the character code (inverse of the font's built-in encoding) and the ink bounding box. Codes of the TeX math fonts map to Unicode through explicit tables for OML (cmmi, cmmib), OMS (cmsy, cmbsy), OMX (cmex), OT1 (cmr, cmbx, cmss), and the AMS U encodings of msbm and msam, plus eufm (Fraktur) and rsfs (script). The tables cite their sources. Every row also carries the PostScript glyph name expected at that slot, and the extractor compares it with the name in the font program. Latin Modern text fonts (CID, with ToUnicode maps) use MuPDF's Unicode, with ligatures expanded.
2. **Compositions** (`extract.compose`). An accent is attached to the following nucleus as a combining character, or as `\widehat{…}`-style markup over a wide nucleus. `\not` (OMS 0x36) is composed with the following relation into ≠, ∉, ⊄ and so on, or into base + U+0338 (Feynman slash `p̸`). Mapsto bars, hooks and `\joinrel`-overlapped arrows become ↦ ⟼ ↪ ⟶ ⟹. Extensible delimiter pieces, which TeX writes contiguously in one column, are merged into a single delimiter.
3. **Rules**. TeX rules are stroked lines. Math rules are 0.04 em of the current size (0.436 bp in the 10.95 pt body); table, box and footnote rules (`\arrayrulewidth`, 0.398 bp, long) are excluded. A rule's stream neighbours classify it: a numerator directly before it and a denominator directly after it make a fraction; a radical sign directly before it makes a radical bar; otherwise it is an overline or underline.
4. **Lines**. Baseline clusters of text-size glyphs define the typeset lines. Fractions, cmex glyphs and radicals join the line whose math axis they centre on. The remaining glyphs join the line of their stream neighbour that they adjoin horizontally.
5. **Linearization**. Base glyphs, cmex glyphs and composites become atoms. Every maximal stream run of other glyphs is split into script blocks and attached recursively: a script follows its nucleus, an upper limit precedes its operator, and a lower limit follows it. The result is written as `x_{i}`, `L^{-1}`, `∑_{i=1}^{n}`, with primes inline (`q′`) and fractions as `a/b` or `(a)/(b)`. Blocks that cannot be attached keep their own row, placed at the matching column.
6. **Markdown** (`transcribe.py`). Page anchors `<a id="pdf-page-N"></a>` and facsimile links are kept. Page markers are plain lines, and the headings form the outline: outline level 0 as `#` (References too), level 1 as `##`, run-in `N.M.` (bold title) as `###` and `N.M.K.` (italic title) as `####`. Each heading sits before the typeset line where it occurs. Run-in numbers are checked against the current section.

Reproduce (PyMuPDF, fontTools and Pillow on `PYTHONPATH`):

```sh
python3 transcribe.py IN.pdf OUT.v2.md --stats stats.json [--events events.jsonl] [--no-scripts]
python3 validate_counts.py OLD.md NEW.v2.md      # symbol counts, section 4
python3 verify_tables.py A.pdf B.pdf             # table check, section 3
python3 sample_scripts.py IN.pdf events.jsonl TAG renders/samples --n 60 --limits 20 --seed S
python3 sample_lines.py IN.pdf TAG renders/samples --n 12 --min 4 --seed S
python3 showpage.py FILE.md PAGE                 # print one page of a transcription
```

A full document takes about 55 s.

## 2. Coverage and structure

| | Oct | Nov |
|---|---:|---:|
| pages transcribed / pages without text | 1149 / 0 | 1147 / 0 |
| math-font glyphs decoded through the tables | 227 873 | 252 387 |
| unmapped codes / glyph-name mismatches | 0 / 0 | 0 / 0 |
| outline headings placed (of 157 / 149) | 157 | 149 |
| `###` run-in subsections (v1 text has 248 / 251 lines `N.M. Title`) | 248 | 251 |
| `####` run-in sub-subsections (v1: 26 / 26) | 26 | 26 |
| headings whose next text line starts with the heading text | 431 of 431 | 426 of 426 |
| subscripts / superscripts attached | 35 630 / 16 813 | 37 074 / 17 141 |
| lower / upper limits attached | 963 / 96 | 1102 / 141 |
| primes written inline | 2718 | 2367 |
| fractions found / linearized | 605 / 604 | 727 / 725 |
| radicals found / linearized | 123 / 121 | 165 / 163 |
| overlines / underlines | 96 / 31 | 141 / 32 |
| accents combined / as `\widehat{…}` etc. / unattached | 1746 / 63 / 1 | 1653 / 73 / 1 |
| negations composed (≠ ⊄ p̸) | 225 | 280 |
| extensible delimiters reassembled | 203 | 270 |
| script fragments left on their own row | 33 | 36 |

Full counters: `stats-yang-mills-with-qcd-and-su5.json` and `stats-continuum-yang-mills-theory.json`.

## 3. Glyph-table checks

- `verify_tables.py` compares every slot of the built-in encoding of all 36 table-decoded fonts embedded in the two PDFs (CMMI5–12, CMMIB10, CMSY5–10, CMBSY10, CMEX8/10, CMR5–12, CMBX8–10, CMSS8/10, MSAM7/10, MSBM10, EUFM7/10, rsfs5/10) with the table's expected glyph name: 2012 slots, 0 mismatches, 0 missing rows (`verify_tables.out`).
- During extraction the same comparison runs per glyph: 0 mismatches and 0 unmapped codes in 480 260 decoded glyphs.
- Cross-check against the PDF's own ToUnicode maps, for fonts that have one: 134 119 (Oct) and 93 986 (Nov) glyphs. The tables give the same character for 126 123 and 86 862 of them. Every difference is a deliberate choice: Mathematical Fraktur, Script, Sans-Serif and Bold letters (and bold digits) where ToUnicode gives ASCII; combining accents where ToUnicode gives spacing accents (¯ ˇ ˆ ˙ ˜ ¨); Greek Δ Ω μ where ToUnicode gives the increment, ohm and micro signs; ⋅ ∘ ‖ ∖ for `\cdot`, `\circ`, `\|`, `\setminus` where ToUnicode gives · ◦ ∥ `\`; bold nabla 𝛁 (14 glyphs); expanded ﬀ ﬁ ﬂ. No table row contradicts a ToUnicode map.

## 4. Symbol counts before and after

Counted inside the page text blocks only (`validate_counts.py`). "Before" is the v1 dump, which is byte-identical to `pdftotext -layout`.

| item | Oct before | Oct after | Nov before | Nov after |
|---|---:|---:|---:|---:|
| ∑ | 0 | 901 | 0 | 1039 |
| ∫ | 0 | 199 | 0 | 262 |
| ∏ | 0 | 253 | 0 | 269 |
| ℝ | 0 | 61 | 0 | 97 |
| ℤ | 0 | 37 | 0 | 55 |
| ℂ | 0 | 59 | 0 | 65 |
| ⊗ (binary) | 48 | 48 | 73 | 73 |
| ⨂ (n-ary; v1 printed "O") | 0 | 1 | 0 | 2 |
| ⨁ (n-ary) | 0 | 3 | 0 | 4 |
| ϵ (`\epsilon`, OML 0x0F) | 206 | 650 | 2 | 588 |
| μ Greek / µ micro sign | 0 / 906 | 906 / 0 | 0 / 985 | 985 / 0 |
| **′ prime (OMS 0x30)** | 2719 | 2719 | **444** | **2368** |
| **"6=" (v1's ≠)** | 140 | 0 | 274 | 0 |
| **≠** | 0 | 220 | 0 | 274 |
| **ℓ (OML 0x60)** | 256 | 590 | 33 | 758 |
| **` backtick (v1's ℓ)** | 334 | 0 | 727 | 0 |
| ‖ (v1 printed "k") | 0 | 1265 | 0 | 1724 |
| ⋆ (v1 printed "?") | 344 | 362 | 4 | 376 |
| ⟨ / ⟩ | 5 / 5 | 179 / 171 | 0 / 0 | 233 / 239 |
| √ | 102 | 123 | 126 | 165 |
| ℏ | 0 | 54 | 0 | 54 |
| control markers `[U+XXXX]` | 1040 | 0 | 1327 | 0 |
| Private Use Area characters | 139 | 0 | 152 | 0 |
| ligatures U+FB00–FB06 | 3825 | 0 | 3902 | 0 |
| unmapped markers / bracket pieces left | – | 0 / 0 | – | 0 / 0 |
| script marks `_{` + `^{` | 0 | 50 887 | 0 | 53 163 |

Three counts fall for good reasons. → drops (471 → 306 Oct, 534 → 332 Nov) because v1's `7→` (`\mapsto`, OMS 0x37 printed as "7") and `−→` (`\longrightarrow`) become ↦ (68 / 85), ⟼ and ⟶. ∇ drops by 7 (bold nabla 𝛁). One ⊂ in Nov becomes ⊄. The 80 Oct negations that v1 kept as U+0338 + "=" are included in the 220 ≠.

**Prime, `\not`, ℓ (the November CMMI8/CMSY8 fonts lack ToUnicode).** Slots OMS 0x30, OMS 0x36 and OML 0x60 are decoded by font and code in both documents, and 0x36 is composed with the following relation. Spot checks on the November file:

- p. 75: v1 renders the display ⨂ in (9.1) as "O", the ∑ in (9.2) as "X" and ‖ as "k". v2: `r_{n,γ} t_{γ}(⨂_{i=1}^{n} Ad(U(γ_{i}))𝗄(U_{p_{i}}))` and `‖r_{n}‖_{σ,s_{path}} := max_{i} sup_{p_{i}} ∑_{γ:p_{i} fixed} …`, checked against the render.
- pp. 860–895 (§108–109): primes 17 in v1 and 109 in v2; v2 has 31 `q′` where v1 reads `q0` or `q 0`. On p. 892 v1 has `At q 0 ,`, `L(h0 /h)2`, `N 0`, `n[U+000F](P + N 0 )`; v2 has `At q′,`, `L(h′/h)^{2}`, `N′`, `nϵ(𝔓 + N′)`, `L^{q′−m}`, `Z_{i}L^{−(q′−k)}`, `p^{Q′}`, all confirmed on the render. Pages 875 and 880 turn v1's "6=" (5 and 2) into ≠.

## 5. Sub- and superscript marking: enabled after measurement

Marking is enabled in both files. Accuracy was measured on random samples drawn with fixed seeds from the extractor's attachment log. Each sampled attachment was rendered as a crop and compared by eye with the reading (`renders/samples/*-sheet-*.png` and `*-list.txt`). An attachment counts as correct when the nucleus, the side (sub, sup or limit) and the full script content match the facsimile.

| round | code state | Oct | Nov |
|---|---|---:|---:|
| A: 60 uniform + 20 limits (seeds 1027, 20261127) | intermediate | 80 / 80 | 80 / 80 |
| B: 30 uniform + 10 limits (seeds 98, 99) | intermediate | 40 / 40 | 40 / 40 |
| C: 24 uniform + 6 limits (seeds 2026, 2027) | final | 30 / 30 | 30 / 30 |
| **all attachments** | | **150 / 150** | **150 / 150** |
| whole lines with ≥ 4 script marks, first round (seeds 13, 11) | intermediate | 11 / 12 | 12 / 12 |
| whole lines, final round (seeds 37, 31) | final | 8 / 8 | 8 / 8 |

The one failing line, (58.2) on Oct p. 475, lost the subscript `N,b` of `𝒩^{(0)}_{N,b}`. It now reads `π_{h}^{0} exp(1/2 G_{N} : ∂_{A}^{2})𝒩︁_{N,b}^{(0)}`; the same equation in the November file is line `novC` #6 of the final line sample, correct. The corrections made after round A were each followed by a diff of both complete outputs; all changed hunks of the last two correction rounds and samples of the earlier ones were inspected, and every inspected change was an improvement. Taken together, 300 of 300 attachments are correct, which gives a one-sided 95 % lower bound of 99.0 % (rule of three); the line-level counts are 39 of 40 overall and 16 of 16 on the final code. The attachment log records 53 502 (Oct) and 55 458 (Nov) attachments; 33 (Oct) and 36 (Nov) fragments stay unattached on their own rows (section 7).

## 6. Visual comparison

Pages rendered with `pdftocairo -r 110` (kept in `renders/`) and compared line by line with the v2 text.

| doc | page | content | now right | still wrong |
|---|---|---|---|---|
| Nov | 1 | title, abstract, contents | ligatures expanded (coefficients, fifteen); `𝟓̅ ⊕ 𝟏𝟎`; right-aligned page numbers | small capitals come out as mixed case, as in the ToUnicode map |
| Nov | 13 | figure, (2.27), (2.28), footnote | `β(g) := μ(dg)/(dμ) = −𝔟/2 g^{3} + O(g^{5})`; `S_{a,R}[U] = 1/g_{bare}^{2} ∑_{p} (1 − 1/d_{rep} Re tr U_{p})`; footnote `^{3}Composite…` | the Feynman diagrams themselves (labels only) |
| Nov | 56 | dense displays (8.16)–(8.19) | wide hats `𝖦̂′_{i}`, primes, nested fractions inside `\Bigg` delimiters, `∑_{l≠0}`, `l ≠ 0` | a blank line splits the two-row display (8.17) |
| Nov | 75 | §9 start, (9.1), (9.2) | `##`/`###` headings at the right lines; ⨂ with limits; `max_{i} sup_{p_{i}} ∑_{γ:p_{i} fixed}`; Fraktur 𝔩, ℌ | none found |
| Nov | 94 | two tables, (9.31) | cells with math, `‖𝖬_{X}(q_{out})^{−1/2}…‖`, `G̲(Re q)`, `e^{Cϵ_{J}(1+𝔩/L)}` | table rules absent; columns aligned only roughly |
| Nov | 305 | Part II: table, (27.3)–(27.5) | table; `∂^{β}∂′^{γ}C_{M}(x_{s}/𝔡 − x_{s′}/𝔡)` | binomial coefficients (z over β) stay on three rows |
| Nov | 361 | Part III: (38.5), (38.6) | `𝔼_{V}`, `Ĉ^{∘}`, ⊙, three-row (38.6) | a space before `|` in `|Y |^{2}` (italic correction) |
| Nov | 423 | Part IV, dense | every formula, including nested fractions with hats, primes and stars | none found |
| Nov | 676 | Part V: (79.20), (79.21) | norms with ⋄ superscripts, `P^{−ζ′}`, `√P` | the `cases` rows of (79.21) sit above and below the brace row |
| Nov | 760 | Part VI start (QCD) | `#`/`##` headings; `Z_{N,R}(𝒖) = ∫ dU e^{−S_{W}(U)} ∏_{a=1}^{6}det[…]` | none found |
| Nov | 880 | QCD §109.2–109.3 | `###` heading mid-page; 𝒮/𝒜/𝒱 table; `t_{μν}^{g} = ∑_{b} F_{μb} ⋅ F_{νb} − 1/4 δ_{μν} ∑_{a,b} …` | none found |
| Nov | 892 | QCD §109.4 (q′) | `q′`, `ℰ︁̃_{g}`, `𝔓`, `B′_{rem}` (see section 4) | none found |
| Nov | 948 | Part VII (SU(5)): (118.5), (118.6) | `∑_{ℓ∈(ℤ/M)^{4}}`, nested fractions, `(A_{M}^{2})^{−1/2}` | none found |
| Nov | 1144 | references | entries, Bałaban, `# References` | none found |
| Oct | 1 | title, abstract, contents | as Nov p. 1 | as Nov p. 1 |
| Oct | 12 | figure, (2.24)–(2.26) | `∫_{ℝ^{4}}`, sized ⟨ ⟩, footnote `^{2}` | the diagrams themselves |
| Oct | 56 | dense displays | as Nov p. 56 | as Nov p. 56 |
| Oct | 88 | table, (9.23), (9.24) | table with math cells; `sup_{‖v‖_{𝖬(− Re q)}=1}` | table rules absent |
| Oct | 255 | Part II: (23.1)–(23.3) | `ϰ_{k_{0}}^{−1}`, bold 𝐜, sans 𝗇, multi-row (23.3) | `cases` rows of (23.2) above and below the brace row |
| Oct | 421 | Part IV | as Nov p. 423 | thin space missing in `∑_{l≠0}b_{l}` (cosmetic) |
| Oct | 742 | Part V: (93.2)–(93.5) | `∫_{∑ p_{i}^{0}≤R}`, `e^{−i ∑ p_{l}X_{l}}`, `q(h̅_{j})` | none found |
| Oct | 746 | Part VI start | `\overline{MS}`, end-of-proof □, headings mid-page | none found |
| Oct | 761 | QCD, Lemma 98.2 | (98.8)–(98.10), `ρ̄_{λ}` | none found |
| Oct | 860 | QCD §108 | (108.12)–(108.15), `min_{a}`, `ũ_{0,a}` | none found |
| Oct | 906 | Part VII start | headings; (115.1); `Pf(V_{P}^{†}C_{x}\overline{V_{P}})` | none found |
| Oct | 938 | Part VII, dense | ♯, `D̂′_{i}`, `ρ̂′_{q}`, `B_{n}^{(1)}` | none found |
| Oct | 1148 | references | entries, `C_{L}∑_{j≤i}1/p_{j}` | none found |

Further targeted crops: Nov p. 18 (`\overline{O^{N}(v; x)}`, (3.6) with `Λ_{N,R_{k}}^{n}`), p. 45 ((7.4): `e^{v|Λ|−β𝒜︁_{base,t}^{b_{f}}−∑_{i}𝟏_{𝒢_{X_{i}}}I_{i}}`), p. 58 (`sup_{U_{c_{J}}}`, `\widehat{(∇_{f}^{v}T)}_{r}`), p. 60 (`cases` brace as one `{`; `‖ Div_{z} f‖_{ℓ_{η′}^{1}}`), p. 287 ((25.18)), p. 295 ((26.2) `ϖ^{∑_{s∈T} e_{s}+o(1)}`) and p. 702 (`ℏ^{k−1+1+1/2 ∑_{v} n_{v}−m}`). All agree with the facsimile.

## 7. Residual defects

1. **Rule-less stacks.** Binomials, `\atop`, `\substack`, `\overset`/`\stackrel` and `\varinjlim` keep a row-by-row layout; example: Nov p. 305 (27.5), where `( )` sits on the main row with z above and β below.
2. **`cases`, matrices, multi-row alignments.** Rows stay separate lines. A large brace becomes a single `{` on one row; sized delimiters lose their size.
3. **Unattached script fragments**: 33 (Oct) and 36 (Nov) blocks stay on their own rows. Fourteen per document are the vertically set letters of the figure on p. 35.
4. **Tables and figures.** Table rules are dropped, and cells are separated by spaces (wide gaps keep up to six spaces or the absolute column). Figures contribute only their text labels.
5. **Fractions.** They are written linearly with added grouping parentheses, `(num)/(den)`, and a space after a fraction that touches the next symbol (`1/2 a`); expressions like `a/bc` can still be read with the wrong precedence. One (Oct) and two (Nov) fractions, and two radicals per document, are not linearized because their parts fall on different lines.
6. **Spacing.** Spaces come from glyph gaps. TeX's thin spaces are sometimes dropped (`∑_{l≠0}b_{l}`), and binary-operator spaces that TeX shrank in tight lines are missing (`D_{s} +2`).
7. **Alphabets.** Math italic letters are plain ASCII, so italic and upright Latin letters are not distinguished. `\mathcal` and `\mathscr` both map to Unicode script capitals; only the invisible U+FE01 after `\mathscr` letters keeps them apart (both occur on the same pages, e.g. Nov p. 892). `\mathbf` letters and digits use Mathematical Bold (`𝟏`, `𝐜`), so a search for `10` misses `𝟏𝟎`.
8. **Normalised notation.** Scripts are written as nucleus, primes, `_{…}`, `^{…}` whatever the TeX source order (`{d'_1}^\star` → `d′_{1}^{⋆}`). Left scripts and footnote marks become prefixes (`^{3}Composite`). A limit of a two-word operator follows the last word (`lim sup_{R}`). Accents over several glyphs become `\widehat{…}`, `\widetilde{…}` or `\overline{…}`. One accent per document has no nucleus and is printed as a spacing accent.
9. **Layout heuristics.** Blank lines mark large vertical gaps, so a few multi-row displays are split by a blank line. Equation tags stay where TeX put them (left, sometimes on their own row). Running heads remain the first row of every page.
10. **Headings.** Each heading's typeset line stays in the text block, so heading text appears twice. Sections 1–5 are outline level 0 (`#`), so their subsections step from `#` to `###`. Unnumbered bold paragraph heads ("The connected contribution.") get no Markdown heading.
11. **Scope of checking.** 27 full pages, about 15 equation crops, 300 attachment crops and 40 whole lines were compared with the facsimile, out of 2296 pages. Mathematical content was not reviewed.

## 8. Files in this directory

- `extract.py`, `fontinfo.py`, `glyphtables.py`, `pagetext.py`, `transcribe.py`: the extractor.
- `validate_counts.py`, `counts-*.json`, `counts-*.md`: section 4.
- `verify_tables.py`, `verify_tables.out`: section 3.
- `sample_scripts.py`, `sample_lines.py`, `renders/samples/`: section 5 (`nov`/`oct` = round A, `novB`/`octB` = round B, `novC`/`octC` = round C and the final line sample, `*-lines-*` = line samples).
- `renders/nov-NNNN.png`, `renders/oct-NNNN.png`: the 27 pages of section 6.
- `stats-*.json`: extractor counters for the final run.
- `showpage.py`: prints one page of any transcription.
