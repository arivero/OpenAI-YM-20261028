# Second-round report by Claude Fable 5.2

The named second-round child returned the report below on 27 November 2026. It recommended **minor revision**. Its completed text was captured before the Claude processes were stopped. The parent dispatch was interrupted, and the independent gap-strategy session delivered no additional memorandum. The input was the [frozen second TeX submission](referee-inputs/second-submission.tex), SHA-256 `8222dca689d144d4fd0a3cca02cfdb4f6749de80062bd8129ba384a80be7150b`. The editor confirmed the digest. Local path prefixes are shortened. [Response and subsequent corrections](revision-response.md)

---

# Second-round referee report

## 1. What I read

- **Manuscript:** `checks/referee-inputs/second-submission.tex`, read in full, lines 1–2462. The line count matches the expected 2462. The SHA-256 `8222dca6…7150b` is as supplied to me and unverified by me.
- **Supporting sources read:** the first report, the response, the excerpt file, the eight reader Lean files, `results.txt`, `content.md`, `plaquette.py`, the archived October Lean files and the QCD target files.
- **v2 passages read:** November Def. 4.1, Thm. 4.2, Prop. 34.1, §46.4, Thm. 96.1, §98, §103.2, §108, Thm. 115.1, Prop. 122.1; October Thm. 4.2, Thm. 96.1, (108.12)–(108.15), (46.4)–(46.5).
- **Files changed under me:** `checks/results.txt`, `checks/SpectralReadings.lean` and `checks/revision-response.md` were rewritten between two of my reads. I assessed the later state.
- **Not possible with my tools:** compiling Lean or computing hashes.

The paper is a reader's guide to two informal OpenAI manuscripts, with its own finite-regulator results, a direct/reciprocal mass-law discussion with an f_π comparison, and a mass-gap appendix.

## 2. Recommendation

**Minor revision.** The paper's own mathematics is correct as far as I checked, and the round-one major objections are substantively resolved. Required changes are confined to the f_π paragraph (N1), the Schur-complement assumptions (N2), one stale appendix sentence (N4) and the description of two formal checks (§6).

## 3. Round-one dispositions

| Item | Status | Evidence in revised TeX |
|---|---|---|
| M1 loop in D=4 | Resolved in §2; residue in appendix | 439–457 and 115–116 are correct; 2324–2326 keeps the old framing (N4) |
| M2 square-root/Koide | Resolved by removal | Replaced by 1118–1239, assessed below |
| M3 formal check | Resolved, one clarification | 1776–1797 |
| M4 status of I–IV | Mostly resolved | "Reported Theorem" at 1550, 1605, 1683, 1701; 168–171; 1541–1546. "Proven rank statement" (1647) remains, and "unrefereed" is never stated |
| M5 scope of D>4 theorem | Resolved | 113–115, 371–390, 420–437 |
| M6 admissible β̄ | Resolved | 297–305, 1759–1764, 2332–2337; agrees with Prop. 34.1 |
| Minors 1, 2, 4, 5, 7, 9 | Resolved | 373–376 and 407–408; 208–211; 2038; no "linked equations"; 319–322; 2199–2208 |
| Minor 3 notation | Partly | See §9 |
| Minor 6 references | Partly | Bibliography at 1811–1852; 1808 links to a personal, moving branch; "eq. 2.2" still unverifiable |
| Minor 8 numbering | Partly | "The theorem in §2" persists at 2325 |

## 4. New findings, by severity

**N1. The f_π comparison (1199–1220, 1235–1237).**

- **Two input values.** The excerpt gives A_d = 26.657 MeV with the closed form 6/Σ(1/m) on p. 377, and 26.82 ± 0.27 MeV on p. 385. The manuscript takes the formula from the first and the number from the second.
  - √(313.85 × 26.82) = 91.75 MeV, as quoted.
  - √(313.856 × 26.657) = 91.47 MeV, which is 0.84σ from 92.1 with the quoted errors, against the source's 0.46σ.
  - The text should state which inputs it uses.
- **Status and scale.** The source calls its scheme "a phenomenological prescription, not a derived result" and says the Section 9 candidate "selects the floor from below" (p. 377). It lists the f_π relation as "one candidate" beside "four relations … established" (p. 385). The manuscript's neutral "gives … and compares" omits this.
  - The term 1/m_d supplies 95% of Σ1/m_q, so S² ≈ 1.008 m_τ m_d(μ) and S scales as √m_d(μ).
  - Over the source's own 1.6–3.0 GeV floor window I estimate S ≈ 88–95 MeV. This is my one-loop estimate, not in the excerpts.
  - The ±0.46 excludes this freedom. Lines 1216–1218 should quantify it.
- **Family-wise law.** Lines 1200–1201 state M_i⁺M_i⁻ = S², and 1235–1237 propose the three-product test, yet 1214–1216 leave it "to perform". It can be run now.
  - Inputs: m_d, m_s, m_b = 4.70, 93.5, 4183 MeV. These are my recollection of PDG values, not in the excerpts; they reproduce 6/Σ(1/m) = 26.82.
  - Order-reversed pairing gives √(m_τ m_d) = 91.4, √(m_μ m_s) = 99.4, √(m_e m_b) = 46.2 MeV.
  - Ratios to f_π² are 0.985, 1.165, 0.252.
  - The paper should report this outcome or restrict its claim to the sector-level relation. This evaluates the paper's own stated test and asks for no added constraint.

**N2. Unstated assumptions of the Schur complement (1133–1156).**

- The zero light diagonal has no symmetry protection with Wilson fermions, since the mass renormalizes additively. With a direct entry δ the identity at 1152 becomes m_L M_H = |y² − δH|.
- A heavy block mixing with a quark must be a colour triplet. The charged-lepton "direct sector" of 1200–1210 therefore lies outside QCD, and a lattice supplies only m_q and f_π.
- Added heavy flavours leave the six-flavour scope of Thm. 96.1.

**N3. Three-reading test (1179–1197).** The identity is correct. The test omits the affine-mass alternative R₀ = a² + c² − 2b². The Wilson mass term (1121–1122) and November's witness μ_a = r(1/2 + λεv_a + e_a) realize that alternative at leading order, and under it R₊ < 0 < R₋. Name it as the null hypothesis.

**N4. Stale appendix sentence (2324–2326).** It attributes the rectangle statement to "the theorem in §2" and restricts it to D>4, contradicting 439–457.

**N5. Response versus TeX.** The response cites a susceptibility-band theorem and an I + 11ᵀ example. Both exist in `SpectralReadings.lean`, and the supplied TeX mentions neither (2069–2071, 2446–2451). The response's "lattice axial-current measurement" is the bibliography entry "Cross-channel study of pion scattering" (1238, 1846–1848), which I could not open.

## 5. Mathematical claims

Rederived by hand and correct:

- Concentration lemma (272–295) and the one-plaquette formulas. Table entries checked by large- and small-k expansions; .4148756 confirmed only against the log.
- D>4 theorem: both bounds, the "iff" criterion (420–422), and the numbers 0.852 and 0.00157.
- D=4 bare loop: collinear links share no plaquette, each conditional density is at least e^{−b_Dβ}, hence |⟨W⟩| ≤ (1−d)^L.
- Lemma 7 constants, the two-mode identity m_L(H+m_L) = y², the derivative formulas (1166–1168), the residual identity and the toy counterexample.
- Coefficients 43/3, 17, 4π²/5, and b_g − 6/(2π²) = 5.25/π².
- Appendix: gap criterion, heat bound 2C_A/s², the models ωe^{−ω} and its shift, effective-mass monotonicity, variance decomposition (2201–2206), and the closed-operator susceptibility argument (2446–2451).

Existence and mass gap:

- **Proved here:** only the finite-regulator and spectral-theory statements above.
- **Reported:** Theorems I–IV rest on the unchecked source estimates and on formal statements whose match to the prose is acknowledged as unchecked (1793–1795).
- **Open:** a mass gap. The sources give ν(0,w] ≤ Cw² and s⁻² decay, which the appendix correctly shows to be compatible with gapless spectra.

## 6. Lean against prose

This is a reading of source, not a compilation.

- **Hygiene.** Grep finds no `sorry`, `axiom` or `native_decide` in the eight reader files. `results.txt` lists only `propext`, `Classical.choice`, `Quot.sound` for all 54 printed declarations.
- **`Existence.lean`.** The statement equals `JointExistence` in `OpenAI-YM-20261028/ChallengeSpec.lean:186–188`.
  - The weight lies in the imported `YM.Nonperturbative.existence` and the archive's bridge lemmas, which I did not audit.
  - The archive's `Solution.lean` already derives the same proposition in seven lines from the imported `Construction` module.
  - The reader's new formal content is the explicit slope clause. Lines 1780–1784 should say so.
- **`QCDTargetReadings.lean`.** `blind_loss` and `fit_preserved` use the real 30-ordered-pair `Signals.loss` (`Physics.lean:68–69`).
  - `tolerance_test` matches `Read.axialPaid` (margin/100) by inspection only.
  - `target_has_signals` projects from the hypothesis `TheoryAt`.
  - The target's `Statement.lean` header reads "(UNPROVED)". Line 1662 should state the target's proof status.
  - The fit identifies six masses within 2δ and discards the nine residual directions. It identifies no pion pole, residue or mass law, as 1674–1677 says.
- **`MassReadings.lean`.** Real algebra with the mass laws as hypotheses, consistent with the paper's "conditional" framing.
- **`HigherDimension.lean`.** Limits follow from bounds supplied as hypotheses, which "implications" (1802–1805) describes fairly.

## 7. Empirical material

- The quotation, the 0.46 propagation and the closed forms match the excerpts.
- The discrepancies are those in N1.
- The pole formula (f_π² m_π/2)e^{−m_π t} (1229) is correct for the temporal component, which should be named. The excerpts do not cover it.

## 8. Fidelity to the originals

Every attribution I checked is faithful:

- the quantifiers of both Thm. 4.2 versions;
- Prop. 34.1, §46.4 and both Thm. 96.1 versions;
- the h/100 margin, v ∝ (−5,…,5), and "acts by a scalar on the traceless flavor vectors";
- the conditional Prop. 108.3, and Thm. 115.1 with 55/3, 4, 43/3.

Both sources state "There is no mass-gap claim." I found no overstatement beyond line 1647.

## 9. Minor points

- **Notation collisions:**
  - C_A: 698 and 2007 against 250 and 869.
  - b₀: 869 and 2285 against 1142.
  - u_i at 1121.
  - u as threshold at 2060, 2081, 2098–2106.
  - b_g undefined at 1110.
- **Wording:** "counterexample for mass inference" (1670–1671) should say the masses do not determine the raw readings.
- **Structure and TeX:**
  - Bibliography is a numbered subsection containing the concordance (1811, 1854).
  - Links trail without punctuation at 388, 1219, 1238, 1678, 1796, 1808, 1926.
  - `etoolbox` and `microtype` are loaded twice.
  - Line 1808 should cite a commit.
