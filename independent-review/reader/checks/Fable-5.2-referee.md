# Independent referee report by Claude Fable 5.2

Claude Code 2.1.332 dispatched a named referee subagent on 27 November 2026. The recorded model for the referee was `claude-fable-5-2`. It read the complete 2,431-line TeX file, including the ten-page appendix, and consulted the source passages listed below. The reviewed source compiles to the 40-page PDF. Its SHA-256 was checked independently, and all 40 pages matched the published PDF in extracted text and raster comparison. [Exact reviewed TeX](https://github.com/arivero/OpenAI-YM-20261028/blob/c1faaa1cfa6003fbeb2cf594237303828409ac43/independent-review/reader/wilson-lattice-to-continuum-with-mass-gap.tex)

This report concerns the archived first submission. The revised reader and its [response to the referee](revision-response.md) address the subsequent scientific scope clarification.

The report below is the child referee's response. Local path prefixes in its identification have been shortened. The editorial verification following the report was written separately.

---

# Referee report

## Identification

- **File:** `independent-review/reader/wilson-lattice-to-continuum-with-mass-gap.tex`
- **SHA-256 (as supplied by the dispatcher; my tools cannot compute it):** `7d258f4b897ebaf1e9b8004ab561d26b5163cafba125ba9e33dbde2a4badd484`
- **Observed length:** 2,431 lines, ending with `\end{document}` at line 2431. This matches the stated length.
- **Coverage:** read sequentially and without gaps in chunks 1–300, 300–599, 599–898, 898–1197, 1197–1496, 1496–1795, 1795–2114, 2114–2431. This covers the main body (1–1860) and the mass-gap appendix (1863–2431).
- **Optional transcriptions consulted**, for attribution checks and one calculation in Major issue 2:
  - November (`OpenAI-informal-20261115/continuum-yang-mills-theory.v2.md`): Def. 4.1 and Thm. 4.2 (1220–1350), eq. 6.8 (1827), §46.4 (21553–21706), Prop. 92.1 excerpts, Thm. 96.1 (42681–42729), §98 excerpts, (103.3)–(103.4), §108 (48929–49075), Thm. 115.1 (51800–51846), Prop. 122.1 (55501–55513), §141 (64122–64191).
  - October (`OpenAI-informal-20261027/yang-mills-with-qcd-and-su5.v2.md`): Thm. 4.2(2) (1242–1244), §46.4 page location, §108 (48070–48180), eq. (115.3).

## Overall recommendation

**Major revision.** I found no error in the paper's own elementary proofs. The headline constructions (Theorems I–IV) are reported from two unrefereed manuscripts of about 1,150 pages each and are not established here. Three passages need substantive correction of scope: the fixed-contour claim above four dimensions, the square-root/Koide discussion, and the description of the formal check.

## Summary of the submission

The paper is a reader's guide to two manuscripts (October and November 2026) that claim constructions of 4D pure Yang–Mills, six-flavor QCD and chiral SU(5). It adds original material:

- Lemma A, a finite-regulator concentration bound as ħ→0 (279–302).
- An exact SU(2) one-plaquette computation with a table (319–363) and a corollary on competing limits (365–376).
- A theorem on non-commuting mesh and Planck limits for the periodic SU(2) Wilson lattice in D>4, with an extension to a fixed physical loop (381–458).
- Lemma 7 on the fifteen-pair mass fit (1102–1132).
- A "square-root mass hypothesis" with a Koide-form relation (1172–1215).
- An appendix on why the manuscripts' low-energy estimate leaves the mass gap open (1865–2429).

## Assessment of the main claims

| Claim | Status | Reason |
|---|---|---|
| Lemma A and the competing-limits corollary | Established | Fixed regulator only; the non-uniformity of c_ε is acknowledged at 304–307. |
| One-plaquette formulas and table | Established | Formulas rederived; table entries confirmed (see "Verified"). |
| D>4 plaquette theorem and the "if and only if" criterion (429–430) | Established | Both bounds are uniform in n. Three hypotheses are used but unstated (Minor 1). |
| Fixed-contour loop statement (447–458) | Established as stated; framing misleading | The same order dependence holds in D=4 (Major 1). |
| Lemma 7 and error constants | Established | Agrees with November (108.12)–(108.15) and October (108.12)–(108.15). |
| Square-root "Corollary" | Algebra correct; a hypothesis | Unsupported by the construction, and violated by the mass vector it constructs (Major 2). |
| Theorems I–IV, Lemmas 1–6 and 8, both assembly lemmas | Reported | The "proof assembly" paragraphs describe dependencies and verify no estimate. On the points I checked, the paraphrases are faithful to the transcriptions. |
| Formal (Lean) check (1782–1799) | Unverifiable from the submission | By the paper's own wording it is conditional on an "imported" multiscale theorem (Major 3). |
| Appendix: gap criterion, heat bound, models, susceptibility criterion | Established | Elementary spectral theory. The conclusion that the gap is open agrees with the sources, which state "There is no mass-gap claim". |

## Major issues

**1. The fixed-contour disagreement is dimension-independent (447–458). Demonstrated interpretive gap.**

Both iterated limits claimed for the bare loop are correct. The placement under "A counterexample above four dimensions", and the remark that four dimensions are "marginal" (441–443), suggest a D>4 effect. The same order dependence holds in D=4 at fixed bare coupling:

- Links on one straight side of the rectangle are collinear, so no plaquette contains two of them. Conditional on all other links they are independent.
- Each conditional density is at least e^{−Bβ} relative to Haar, and ∫U dU = 0, so ‖E[U_e | rest]‖ ≤ 1 − e^{−Bβ}.
- Hence |⟨W⟩| ≤ (1 − e^{−Bβ})^{ℓ/a} for a side of physical length ℓ, in every dimension.
- In D=4 with fixed g, β is independent of a, so refinement at fixed ħ sends ⟨W⟩ to zero. Lemma A still gives one in the other order.

The loop statement therefore records the perimeter self-energy of the unrenormalized loop, and D=4 is marginal for the plaquette only. The paper should state this and either drop the paragraph or reformulate it with an observable that has a continuum meaning, such as Creutz ratios or smeared loops.

**2. The square-root and Koide passage (1150–1215, 1686–1696). Demonstrated omission, plus a mislabel.**

- The subsection first shows, correctly, that the square roots in §§98 and 103 are technical factorizations and that masses come from linear Ward coefficients. Nothing preceding implies the "Corollary"; it is a hypothesis.
- November's proof of Prop. 108.1 (transcription lines 48972–48990) fixes the constructed masses as μ_a = r(1/2 + λεv_a + e_a), with v = (−5,−3,−1,1,3,5)/√70, ε ≤ 1/16, 1/2 ≤ λ ≤ 1, |e_a| ≤ εΔ_v/8 and δ_M ≤ h/100.
- All six fitted masses therefore lie in about r[0.460, 0.540], with max/min ratio below 1.18.
- For any triplet of nearly equal masses m̄, 2(Σσ_i√m_i)² is about 18m̄ (equal signs) or 2m̄ (one sign reversed), against 3Σm_i ≈ 9m̄.
- The displayed relation (1199–1200) fails for every triplet and sign assignment of the only mass vector whose existence is asserted. The source adds that "prescribing six masses in advance would require a separate tuning result".

The claim at 1693–1696 that November's prescription "permits a more stringent test" should carry this outcome. Two further limits apply. After the channel-wise density rescaling (1072–1081; source eq. 108.17) the pair identities are exact by convention, so the nine residual directions exist only in the raw units. The relation is also invariant only under a common rescaling of masses, so it depends on a flavor-dependent calibration scheme.

**3. What the formal check verifies (1782–1799). Missing premise and a demonstrated inconsistency.**

- The Lean proof "constructs that witness from the lower-level multiscale existence theorem", whose analytic content is "supplied by the archived development". The paper must say whether that theorem is an axiom, a hypothesis, or formalized, and give theorem names, a commit, and the axiom list. As written, the check certifies quantifier assembly conditional on the entire analysis.
- Lines 569–570 credit November with the quantifier "any strictly increasing sequence of the prescribed periods". Lines 1782–1786 ascribe the same quantifier to the "October public target". October's Thm. 4.2(2) as transcribed reads "There is then one common period subsequence". The paper should state which statement is formalized and how it relates to each edition.
- The D>4 theorem and the table are absent from the list of formal checks.

**4. Status of Theorems I–IV (1565–1755) and declarative phrasing. Missing premise.**

- Phrases such as "Each analytic input has been identified before it is used" (1614) and "The existence theorem provides those identifications" (2305–2306) read as verification.
- The abstract's "They report" is appropriate; the body should keep that register. The theorems should be retitled as reported statements, with one explicit sentence that no multiscale estimate is checked here.
- The sources' authorship and review status should be stated.

**5. Scope of the D>4 theorem (381–445) and the abstract (122–124). Recommendation.**

- The result is a one-parameter statement: e^{−Bβ} ≤ M_n ≤ inf_η[8η² + 2|log v_η|/((D−1)β)], uniformly in n and R.
- The non-commutation restates that β = κa^{D−4}/(ħg_D²) has no joint limit at (a, ħ) = (0, 0).
- The refinement-first limit is the Haar value, so no continuum field theory exists along that path.
- The abstract should say "at fixed bare dimensionful coupling, SU(2)", and the text should say what the example is a counterexample to.

**6. Admissible reference couplings (308–317, 2267–2281). Missing premise.**

Thm. 4.2 is existential in the trajectory data; the source "choose[s] β̄ sufficiently large ... and fix[es] it". The phrase "each admissible target" and the ħ-family at fixed g_R presuppose a stated set of admissible β̄. The paper should state that set or flag it as unknown.

## Minor issues

1. Lines 381–430: three hypotheses are used but unstated. A nontrivial irreducible representation is needed for the Haar mean to equal one. Isotropy is needed for f′ = M_n. The condition n ≥ 3 is needed for 2(D−1) distinct plaquettes. Writing s = d²/2 with d = ‖U−1‖_HS/√2 would make the bound 8η² transparent.
2. Lines 212 and 393: β = 1/(ħg²) and β = κa^{D−4}/(ħg_D²) use different normalizations of g. C_A is computed in a nonstandard inner product (C_A = 50 for SU(5), line 1710). Both conventions should be stated once.
3. Notation collisions:
   - u is the coupling (190), a mark (538), an energy threshold (1982) and u_N (1312).
   - R is the period (161) and an outer cluster scale (790–801).
   - a_0 is a lattice length (256) and a mass amplitude (1173).
   - B is 4(D−1) (404), the pair matrix (1102), B_ψ (1951) and a susceptibility constant (2412).
4. Line 2015: "first integral" should read "first term".
5. Line 1986: "linked equations" is a hypertext remnant.
6. References are bare URLs with no bibliography. Line 1214 links to a personal GitHub note, which is non-archival and compromises anonymity. I could not verify the citation "eq. 2.2" at 398–399.
7. Lines 331–332: the numerical method and precision for the table are unstated.
8. Numbering is uneven: Lemma A, Lemmas 1–8, unnumbered theorem and corollaries, "the theorem in §2" (2292).
9. Lines 2161–2175: the mixture caveat can be resolved (see New ideas 2).

## New ideas

1. **Loop scaling.** The bound in Major 1 sharpens the paper's e^{Bβ} − 1. Heuristically the bare loop tends to one only when ħg_D²P/a^{D−3} → 0, so its dividing power is D−3 against D−4 for the plaquette. In the window between them the plaquette cost vanishes while the bare loop still tends to zero. A rigorous two-sided statement would be a real addition.
2. **Mean-state clustering.** Writing S = ∫S^α dμ(α), the mean connected reading equals ∫C^α_ψ(s)dμ + Var_μ(S^α(A)), with both terms nonnegative. A cutoff-uniform bound B_ψe^{−δs} forces the variance to vanish and gives ν^α_ψ((0,b]) = 0 for almost every α and b < δ. The continuity argument of §46.4 then extends the gap to every character. This should be checked against the source's disintegration.
3. **Susceptibility criterion on a dense subspace.** χ_ψ = ‖K^{−1/2}ψ‖² and K^{−1/2} is closed, so the bound χ_ψ ≤ B‖ψ‖² on the dense linear span of centered word vectors already implies a gap of at least 1/B. This gives a concrete Euclidean target: time-integrated connected correlation bounded by the equal-time norm, uniformly on a linear span.
4. **A quantifier table.** One table per theory listing mesh limit (full or subsequential), volume limit, admissible β̄, and vacuum selection would serve the stated aim on order of limits.

## Things verified as correct

- **Lemma A:** tail bound, support of accumulation points, convergence of observables constant on the zero set.
- **One plaquette:** Z(k) = (2/k)e^{−k}I_1(k) and ⟨s⟩ = 1 − I_2/I_1 rederived. Table entries confirmed directly at k = 1 and 10, by the large-k expansion 3/(2k) − 3/(8k²) − 3/(8k³) at k = 31.6, 10², 10³, 10⁴, and by the small-k expansion at k = 0.316, 0.1, 0.0316, 0.01. The entry .4148756 was confirmed to two digits only.
- **D>4 theorem:**
  - The conditional density bound with B = 4(D−1), and both inequalities at line 408.
  - s(U_p) ≤ 8η², the lower bound on Z, concavity, and N_e/N_p = 2/(D−1).
  - The numerical examples: e^{−0.16} = 0.8521 and 0.0008 + 0.000768 = 0.001568.
  - The loop bound e^{Bβ} − 1 and the flat-holonomy limit.
- **Lemma 7:** BᵀB = 4I + 11ᵀ, eigenvalues 10 and 4, the inversion formula, the loss identity, and the constants 2, 4, 3/2, 2, 3/2, 5/2.
- **Square-root algebra:** Σm = 6a_0², Σx = 3a_0, the Koide form, and the root-error bound.
- **Coefficients:** 43/3, 17, the factor 4π²/5, 2b_0 = 11C_A/(24π²), the QCD slope sign, the constant 1536π, and the remainder power r^{−3}.
- **Appendix:** both directions of the gap criterion, the norm dichotomy, the heat bound with 2C_A/s², the models (1+s)^{−2} and e^{−δs}(1+s)^{−2}, the free massless u² law, monotonicity and limit of the effective mass, Λ_1loop, the contraction and susceptibility criteria.
- **Attributions:** Thm. 4.2 and Def. 4.1, (46.4)–(46.5) and their page numbers, (6.8), §108 in both editions, Thm. 96.1, Thm. 115.1, Prop. 122.1.

## Not independently reproved

- None of the multiscale analysis: block-step estimates, tuning, stencil normalization, rotation recovery.
- The uniform-in-character input to §46.4, beyond checking the internal logic of the shell argument.
- The OPE and matching theorems, the trace coefficient, and the QCD determinant and stress-rank claims.
- Both chiral constructions.
- The Lean artifacts.
- Source items the paper cites that I did not open, including Cor. 73.3, Thm. 36.1, Prop. 109.2 and Prop. 139.10.

## Required changes

1. Separate reported from verified results in the abstract, the introduction and the theorem labels.
2. Correct the framing of the fixed-contour paragraph, state the unstated hypotheses of the D>4 theorem, and tone the abstract to "fixed bare coupling".
3. Relabel the square-root "Corollary" as a hypothesis and report that the constructed near-degenerate mass vector violates the triplet relation, or remove the passage.
4. Specify exactly what the formal development assumes and proves, and resolve the October/November quantifier attribution.
5. State the admissible set of β̄, add a bibliography, and repair the notation.

---

## Editorial verification of the report

**The fixed-size loop in four dimensions.** The referee's argument is valid for the specified bare Wilson loop. Select the links of one straight side of a simple periodic-lattice rectangle. Every plaquette contains at most one selected link. Conditional on the other links, the selected links are independent. Each conditional density has a Haar component of weight at least $d=\exp[-4(D-1)\beta]$. The defining SU(2) representation has zero Haar mean, so the norm of the conditional mean of each selected link is at most $1-d$. For a side with $L$ links, the normalized rectangular trace is bounded in absolute expectation by $(1-d)^L$. At fixed four-dimensional bare coupling and fixed $\hbar>0$, $\beta$ is constant and $L$ tends to infinity under refinement. The reverse iterated limit is one by finite-mesh flatness. The local plaquette criterion in the paper remains dimension-sensitive. A bare loop or plaquette limit alone cannot exclude every continuum field theory or fix the limit of a renormalized observable.

**The six masses exhibited by November.** Write $r>0$ for the common reference scale in Proposition 108.1. In the construction's chosen splitting, $v=(-5,-3,-1,1,3,5)/\sqrt{70}$, $\Delta_v=2/\sqrt{70}$, $\varepsilon\le1/16$, and $1/2\le\lambda\le1$. Equations (108.14)–(108.16) and the proof on pp. 875–876 give
$$
 \left|\frac{m_i}{r}-\frac12\right|
 \le \varepsilon\left(\frac5{\sqrt{70}}+
               \frac{\Delta_v}{8}+\frac{\Delta_v}{200}\right)
 <0.04 .
$$
The terms bound the prescribed split, the error in the blocked kernel reading, and the fitted-mass error respectively; the last uses $2\delta_M\le 2h/100$ and $h/r\le\varepsilon\Delta_v/4$. Hence $0.46r<m_i<0.54r$ and $m_{\max}/m_{\min}<1.18$. For any triplet with $m_{\min}=m>0$ and $m_{\max}<2m$, the equal-sign left side of $2(\sum_i\sigma_i\sqrt{m_i})^2=3\sum_i m_i$ is at least $18m$, while the right side is strictly below $18m$. With mixed signs the absolute signed sum is at most $(2\sqrt2-1)\sqrt m$, giving a left side below $9m$ while the right side is at least $9m$. All choices fail for these nearly equal masses. This excludes the **additional triplet moment relation** for the exhibited family in its calibration. The unconstrained square parameterization can still represent every positive mass vector. A different mass tuning would require a separate existence result. [November manuscript, pp. 875–876](https://raw.githubusercontent.com/yang-mills-group/OpenAI-informal-20261115/main/continuum-yang-mills-theory.pdf#page=875)

**Formal provenance.** There are three distinct statements. October's informal Theorem 4.2 explicitly provides one common period subsequence. The separate October 28 public Lean proposition quantifies over each strictly increasing input sequence, and November's informal Theorem 4.2 does so explicitly. In the companion Lean proof `YM.Nonperturbative.existence` is a proved theorem in the archived source. The new proof assembles `YangMills.JointExistence` from it and the indicated bridge lemmas; its axiom list is `propext`, `Classical.choice` and `Quot.sound`. The fresh full kernel replay and the separate finite-measure checks are documented in the guide. [October public proposition](https://github.com/yang-mills-group/OpenAI-YM-20261028/blob/3456e5e75cf8d4cd558955a5c7638fba2d68f464/ChallengeSpec.lean#L186) · [Archived multiscale theorem](https://github.com/yang-mills-group/OpenAI-YM-20261028/blob/3456e5e75cf8d4cd558955a5c7638fba2d68f464/YM/Nonperturbative/Headlines.lean#L19) · [Executed checks](results.txt)

The proposed $D-3$ crossover for a bare loop and the proposed all-phase gap argument are research suggestions. The verified one-side loop bound and the source's $O(s^{-2})$ heat estimate give neither of those conclusions by themselves.
