# From the Wilson lattice to continuum gauge fields

[**Read the self-contained paper with the mass-gap appendix · 40 pages**](wilson-lattice-to-continuum-with-mass-gap.pdf)

[**Read the paper on its own · 30 pages**](wilson-lattice-to-continuum.pdf)

[Complete standalone TeX source](wilson-lattice-to-continuum-with-mass-gap.tex) · [Main paper in Markdown](wilson-lattice-to-continuum.md) · [Mass-gap appendix in Markdown](mass-gap.md)

The first 30 pages give a single account of pure Yang–Mills theory, six-flavor QCD and the two different chiral SU(5) constructions. Theorems I–IV gather the principal results and their quantifiers. Named lemmas make intermediate implications explicit, including several spread across the originals. The paper locates the analytic estimates behind the lemmas and works through their use in the existence argument. Appendix A occupies pages 31–40 of the extended edition. It gives gapped and gapless examples consistent with the manuscripts' low-energy bound and identifies a sufficient estimate for a positive mass gap. This is an independent reader of the informal manuscripts circulated on 27 October and received on 15 November 2026. [October archive](https://github.com/yang-mills-group/OpenAI-informal-20261027) · [November archive](https://github.com/yang-mills-group/OpenAI-informal-20261115)

The six-flavour QCD follow-up proves that an exponential bound on vacuum-filtered mixed correlators would give the same spectral gap to every phase and a Wightman realization at every character of the constructed decomposition. It states a three-shift cutoff test and identifies the infrared estimate still needed. [Phase transfer in Markdown](../reports/qcd-phase-gap-transfer.md) · [PDF](../reports/qcd-phase-gap-transfer.pdf) · [Lean client](checks/QCDPhaseTransfer.lean)

## How the halvings worked

Length in the working drafts means the number of whitespace-delimited words in the complete Markdown file, measured by Python's `len(text.split())`. It includes displayed mathematics, section labels and links. Page targets refer to the typeset PDFs, including title material, sources and concordance. The archived editions have 1,149 and 1,147 pages. The starting files were their font-aware v2 transcriptions. [Transcription and validation record](../notes/13-INFORMAL-MANUSCRIPTS.md)

| Pass | October words | November words | Joint words | Typeset pages |
|---|---:|---:|---:|---:|
| v2 source | 730,849 | 739,952 | | |
| v3 | [365,424](drafts/yang-mills-with-qcd-and-su5.v3.md) | [369,976](drafts/continuum-yang-mills-theory.v3.md) | | |
| v4 | [182,710](drafts/yang-mills-with-qcd-and-su5.v4.md) | [184,984](drafts/continuum-yang-mills-theory.v4.md) | | |
| v5 | [91,350](drafts/yang-mills-with-qcd-and-su5.v5.md) | [92,492](drafts/continuum-yang-mills-theory.v5.md) | | |
| v6 | [45,672](drafts/yang-mills-with-qcd-and-su5.v6.md) | [46,244](drafts/continuum-yang-mills-theory.v6.md) | | |
| v6 fusion | | | [57,751](drafts/wilson-lattice-to-continuum.v6.md) | |
| v7 | | | [28,873](drafts/wilson-lattice-to-continuum.v7.md) | |
| v8 | | | [14,433](drafts/wilson-lattice-to-continuum.v8.md) | |
| v9 continuous prose | | | [7,083](drafts/wilson-lattice-to-continuum.v9.md) | 15 |
| Restored from v5 | | | [9,308](drafts/wilson-lattice-to-continuum.v9-plus-v5.md) | 20 |
| Restored from v4, reconciled with originals and extended as requested | | | [13,951](wilson-lattice-to-continuum.md) | **30** |
| Main paper plus the mass-gap appendix | | | 13,951 + [4,677](mass-gap.md) | **40** |

1. **Halve each manuscript separately.** The selector strips page headers and footers, rejoins prose across typeset lines and scores passages within their original sections. It favors introductions, mathematical statements and explanatory paragraphs. Each new draft draws from its immediate predecessor and retains every numbered section, 149 in October and 141 in November. The target is half the previous complete file. Each section retains a passage and a link to its starting PDF page. Formulas in these working extracts retain the v2 transcription's limitations.
2. **Fuse at v6.** November supplies the common sections through 114. October §§4, 69, 71, 96, 108 and 109 supply variant statements and measurements where passages differ. Both editions' Part VII remain identifiable throughout the working fusion. This preserves October's one- and three-generation construction alongside November's distinct three-generation construction.
3. **Halve the fusion further.** The v7 and v8 passes retain all 181 edition-labeled section entries in the fusion. The v9 pass rewrites the argument in continuous prose and typesets the equations. It retains 49.1% of v8. Rendered in the paper's 11-point, letter-size layout, this draft was 15 pages.
4. **Restore in order.** The v5 restoration brought back the stability inequality, reference-field normalization, compatible extraction, the almost-every to every-character argument, exterior-probe inversion, the mass-fit proof and the October chiral limits. It rendered to 20 pages. The v4 restoration supplied the remaining contact and real-time domains, spectral scaling, determinant and positivity qualifications, stress channels and theorem assembly. This pass also introduced the requested fixed-coupling limits, square-mass tests and auxiliary-constituent question. A later revision integrated the higher-dimensional counterexample by shortening repeated explanations and preserving the theorem clauses. Both originals were consulted wherever extracting a paragraph had detached a hypothesis.
5. **Append after fixing the core.** The ten-page appendix starts on page 31. The 30-page edition and pages 1–30 of the extended PDF have identical extracted text. The extended PDF includes its definitions, calculations, examples and sources for offline reading.

## Theorem and content checks

Sol and Terra independently compared the exposition with Theorems 4.2 and 96.1 of both manuscripts, October Theorem 116.1 and November Theorem 115.1. They checked intermediate implications from bounded readings to common limits, from a complex integral to a positive reflected form, and from a nonzero mixed reading to an open family of spacelike smearings. Reconciliation restored the October layer-count limit at finite projection length, the two editions' volume quantifiers, the November QCD calibration tolerances, the chiral field and rank scopes and the domains of the real-time statements. The paper's closing concordance gives the original section numbers. This checked theorem coverage and claim strength. The originals supply the long multiscale estimates. [Source-by-source concordance of the reviews](checks/content.md)

On a fixed finite Wilson lattice at fixed classical coupling, the limit as Planck's constant tends to zero concentrates on the zero-action set. In more than four dimensions the mean plaquette cost on the periodic torus tends to one if the mesh vanishes first and to zero if the classical limit comes first, at fixed dimensionful bare coupling. A contractible rectangular loop of fixed physical size also distinguishes the two orders. The two uniform bounds, their proof, and the exact joint threshold appear in §2. The paper evaluates one SU(2) plaquette independently by Haar quadrature and a modified Bessel ratio for twenty parameter choices. For QCD the square roots in §§98 and 103 factor a comparison kernel and covariance singular values. The fifteen Ward pair sums recover the masses themselves. For direct and reciprocal square laws, the independent tests use raw pair residuals, three physical deformation readings, and a calibrated pion-pole residue. The reported sector-scale agreement near 92 MeV alone leaves family products and the current matching undetermined.

Claude Fable 5.2 reviewed the entire first TeX submission and recommended major revision. The revised paper distinguishes the four-dimensional bare perimeter effect from the higher-dimensional plaquette counterexample, identifies the proved Lean dependencies, and compares direct and reciprocal square mass laws under the clarified scope. It checks the reported seesaw scale against the definitions in Randeep Chaudhary's primary paper. [First referee report](checks/Fable-5.2-referee.md) · [Second-round report, minor revision](checks/Fable-5.2-second-round.md) · [Response and final corrections](checks/revision-response.md)

## Executed Lean checks

The new Lean files use the common October/November pin, Lean 4.32.0 with Mathlib at `81a5d257c8e410db227a6665ed08f64fea08e997`. The October source revision is `3456e5e75cf8d4cd558955a5c7638fba2d68f464`. The checked declarations report only `propext`, `Classical.choice` and `Quot.sound`. [Actual Lean and kernel outputs](checks/results.txt)

| File | Result checked |
|---|---|
| [Existence.lean](checks/Existence.lean) | Constructs the complete October public proposition `YangMills.JointExistence` from `YM.Nonperturbative.existence` and the bridge lemmas. A single Wilson family precedes the choice of increasing periods. The same hierarchy witnesses the limit, reconstruction, OPE and nonfree trace. The public target requests a positive logarithmic slope. The stronger companion statement exhibits the source coefficient on the same family and keeps all four public conclusions. |
| [AssemblyLemmas.lean](checks/AssemblyLemmas.lean) | Proves iteration of the scale-dependent remainder bounds and the common period refinement from bounded readings, including extension from uniformly approximating reference tests to all tests. These lemmas use Mathlib alone. |
| [Original proof replay](../lean/OwnReplay.lean) | Fresh kernel replay of the archived public existence endpoint and its SU(2) realization. It checked 93,999 project declarations against 14,112 external references and 10,910 base modules. |
| [MassReadings.lean](checks/MassReadings.lean) | Proves the exact loss gap and unique fit on all fifteen pairs, recovery of both square and reciprocal-square assignments, the finite-mixing seesaw identity, the three-reading residual identity and its error bound. An exact counterexample distinguishes sector normalization from individual mass products. |
| [QCDTargetReadings.lean](checks/QCDTargetReadings.lean) | Imports the authentic November QCD target. A symmetric four-pair perturbation adds a constant to its ordered-pair loss independently of the trial masses and can respect its numerical margin. The theorem projects the certified reading and fit conditions from the actual existential target. |
| [SpectralReadings.lean](checks/SpectralReadings.lean) | Verifies the low-band weights and exact heat transform of a normalized gapless measure, the spectral-band implication from a uniform susceptibility bound, and a finite Gram example where every basis vector passes a common bound while a linear combination violates it. |
| [ClassicalLimit.lean](checks/ClassicalLimit.lean) | Proves the exponential tail bound and right-hand limit on a finite measure space with measurable action, integrable Boltzmann weights and positive measure near the minimum. It also proves the constant-product scaling identity. A compact finite Wilson lattice satisfies these hypotheses. |
| [GibbsEnergy.lean](checks/GibbsEnergy.lean) | Derives the normalized Gibbs mean-energy bound and its finite-volume form from the probability of a low-action event. The proof integrates the exponential tangent inequality. |
| [HigherDimension.lean](checks/HigherDimension.lean) | Proves the centered, normalized one-link integral bound on a probability space. From the two uniform Wilson bounds it proves the iterated limits and two simultaneous paths in five dimensions. The paper identifies the full torus inputs by conditional Haar integration, plaquette incidence and the Haar-ball event. |

[Fresh local November build receipts](checks/november-replays.md) are updated by a local process as the three solution builds and endpoint axiom checks finish.

The November formalizations have separate targets for pure gauge existence and matching, massive QCD and chiral SU(5). The checked source snapshots are `c1bb5a5566b2bad9d593980d470439f815895317`, `53f81cafe5cb9cd18cd0d5b49b8364cce50a0fe7` and `986dd35e0c0c930b90b0cd5886fb066ff7126be0` respectively. Their published verification records report prior kernel acceptance. The pure gauge and QCD review records identify their macOS verification environments. The chiral receipt records Lean and `con-ron` acceptance. The local source manifests and the chiral roster and receipt hashes match the archived records. [November pure gauge verification](https://github.com/yang-mills-group/submissions/tree/923ac56b962c3981c9068f0b47ef47eb6ae3e9d7/reviews/openai-20261104/evidence/supplied-targets) · [QCD verification](https://github.com/yang-mills-group/QCD/blob/9b2971888b9d525431bdb398ae2cb3ac33bf28e5/VERIFICATION.md) · [Chiral SU(5) verification](https://github.com/yang-mills-group/OpenAI-chiral-20261115/blob/986dd35e0c0c930b90b0cd5886fb066ff7126be0/verification/acceptance.json)

## Reproduction

From this directory, Pandoc 3.7 and XeLaTeX with TeX Gyre Pagella and Pagella Math build both PDFs. The main Markdown header contains the typesetting settings.

~~~sh
pandoc wilson-lattice-to-continuum.md --number-sections --pdf-engine=xelatex \
  -o wilson-lattice-to-continuum.pdf
pandoc wilson-lattice-to-continuum.md mass-gap.md --number-sections --pdf-engine=xelatex \
  -o wilson-lattice-to-continuum-with-mass-gap.pdf
python3 checks/plaquette.py
~~~

The current complete TeX source is generated from the same Markdown inputs. The first referee report links its exact earlier submission. Two XeLaTeX passes on that file reproduced all 40 pages of the published PDF, including identical extracted text and rasterized pages at 90 dpi.

~~~sh
pandoc wilson-lattice-to-continuum.md mass-gap.md --number-sections --standalone \
  --to=latex --pdf-engine=xelatex -o wilson-lattice-to-continuum-with-mass-gap.tex
xelatex wilson-lattice-to-continuum-with-mass-gap.tex
xelatex wilson-lattice-to-continuum-with-mass-gap.tex
~~~

The plaquette calculation uses SciPy. For the extractive drafts, supply the two v2 files followed by an output directory. Their SHA-256 values were `fdd0547fb7f5689872af0b13bd524a25714d44dcc3ad97ebdec3c95f7e4e9aff` and `83f1593c9e78937ad27c6cbdee126f04ef9f1ab990a18a12a390fa6bb6c49c8a` respectively. The selector is deterministic. The v9 rewrite, restorations and appendix are authored Markdown. [Passage selector](select_passages.py) · [v2 transcription tool](../scripts/transcription/transcribe.py)

~~~sh
python3 select_passages.py /path/to/yang-mills-with-qcd-and-su5.v2.md \
  /path/to/continuum-yang-mills-theory.v2.md /path/to/output
~~~

From the repository root, build the pinned October construction, then run the new proofs. The last command independently replays the original theorem dependencies in Lean's kernel.

~~~sh
lake build WilsonConstruction
lake env lean independent-review/reader/checks/Existence.lean
lake env lean independent-review/reader/checks/AssemblyLemmas.lean
lake env lean independent-review/reader/checks/SpectralReadings.lean
lake env lean independent-review/reader/checks/MassReadings.lean
lake env lean independent-review/reader/checks/ClassicalLimit.lean
lake env lean independent-review/reader/checks/GibbsEnergy.lean
lake env lean independent-review/reader/checks/HigherDimension.lean
lake env lean independent-review/lean/OwnReplay.lean
~~~

The native QCD signal check uses the frozen November target at revision **53f81cafe5cb**. From the QCD submission's proof directory, compile its reference modules, then run the reader file. The recorded run used the source-verified target modules from the isolated November build and the identical pinned Mathlib. This check can be run before the full QCD existence solution finishes.

~~~sh
lake build +YM.Massive.Target.Statement
lake env lean /path/to/independent-review/reader/checks/QCDTargetReadings.lean
~~~
