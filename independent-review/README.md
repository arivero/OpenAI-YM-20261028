# Independent review of the OpenAI Yang–Mills submission of 28 October 2026

**This directory was added by the fork owner (arivero) on the branch `independent-review`.** Every other file on this branch is identical to the upstream commit `3456e5e` of `yang-mills-group/OpenAI-YM-20261028`.

The review was produced on 11 November 2026 with Claude Fable 5.2 in Claude Code. The build and the formal audit were run by a Claude Opus subagent. OpenAI and the Yang–Mills group have no part in it and have given it no endorsement.

## Contents

| File | Content |
|---|---|
| [SCHEME.md](SCHEME.md) | The proof in seven steps, what is new, why the spectrum is outside the result, and the reservations with their evidence. Start here |
| [VERIFICATION.md](VERIFICATION.md) | Record of the rebuild from source, the axiom and escape-hatch audit, the reading of the public statement, the architecture map and the rerun of the group's checks |
| [CONTEXT.md](CONTEXT.md) | What was released, by whom, the planned QCD and chiral SU(5) categories, and source searches for physics beyond pure gauge theory |
| `lean/` | Lean files written for this review: axiom audit, kernel replay, architecture walk, and probes of the public statement |
| `scripts/`, `env.sh` | Shell and Python helpers used for the build, scans and comparisons |
| `logs/` | Output of every command cited in `VERIFICATION.md` |
| `work/` | Small derived tables: source scan hits, import-graph summaries, proof-tree spine, log comparisons |

Local absolute paths in logs and scripts appear as `/path/to/ym-release`, the directory that held the two clones and this review. Where the reports say `review/…`, read this directory. The 32 MB table of all 250,319 declarations (`work/audit/declarations.tsv`), three large scan and graph files, and the group runner's `runs/` records are left out; `lean/OwnAudit.lean` and the group's `scripts/verify.py` regenerate them.

## Reader for the two informal manuscripts

The two 2026 manuscripts are condensed into a [30-page paper](reader/wilson-lattice-to-continuum.pdf) and a [40-page edition with the mass-gap appendix](reader/wilson-lattice-to-continuum-with-mass-gap.pdf). The [reader guide](reader/README.md) gives the halving passes, theorem checks, and reproducible Lean and fixed-coupling calculations.

## Follow-up notes

Each note answers one question raised after the main review. They are commentary of the same independent status.

| Note | Question |
|---|---|
| [notes/01-PROVENANCE.md](notes/01-PROVENANCE.md) | Where do the methods of the proof come from? |
| [notes/02-GENERALITY.md](notes/02-GENERALITY.md) | Which gauge groups does the theorem cover? |
| [notes/03-GUIDING-EXAMPLES.md](notes/03-GUIDING-EXAMPLES.md) | What do SU(4), SU(3)×U(1) and broken su(4) teach about the proof? |
| [notes/04-KALUZA-KLEIN.md](notes/04-KALUZA-KLEIN.md) | Can the proof be reshaped into a Kaluza–Klein setting? |
| [notes/05-DIMENSIONS-AND-STRINGS.md](notes/05-DIMENSIONS-AND-STRINGS.md) | What is special about four dimensions, and where does string theory stand (2, 10 and 26 dimensions)? |
| [notes/06-SPECTRAL-TRIPLES.md](notes/06-SPECTRAL-TRIPLES.md) | Can the proof be recast with spectral triples? |
| [notes/07-PIONS-AND-NUCLEONS.md](notes/07-PIONS-AND-NUCLEONS.md) | What can be said about pions and nucleons from S(U(3)×U(1))? |
| [notes/08-FREE-REMARKS.md](notes/08-FREE-REMARKS.md) | Free remarks by Claude Fable 5.2 |
| [notes/09-FERMION-DOUBLING.md](notes/09-FERMION-DOUBLING.md) | What do the sources show about fermions, and how could doubling be handled? |
| [notes/10-LEAN-VARIATIONS.md](notes/10-LEAN-VARIATIONS.md) | Which variations were written and compiled in Lean? |
| [notes/11-LOWER-DIMENSIONS.md](notes/11-LOWER-DIMENSIONS.md) | Where is D=4 fixed, and which parts simplify in D=3,2,1? Includes a compiled finite-lattice probe |
| [notes/12-CLAIMS-BY-DIMENSION.md](notes/12-CLAIMS-BY-DIMENSION.md) | What can be claimed for D>4,4,3,2,1, including Wick rotation to quantum mechanics, Klein–Gordon and matter? |
| [notes/13-INFORMAL-MANUSCRIPTS.md](notes/13-INFORMAL-MANUSCRIPTS.md) | Are the Markdown transcriptions of the October and November manuscripts correct, how are the 1,150-page texts organized, what repeats, what changed between the versions, and where do the mass gap and the classical limit stand? |
| [reports/original.md](reports/original.md) | Originality audit across both 2026 manuscripts and the Lean releases |
| [reports/applications.md](reports/applications.md) | Applications to lattice and analytical calculations of nucleon masses and deuteron binding |
| [Pions, cutoff removal and the mass gap](reports/pions-cutoff-and-mass-gap.md) | When can a description in terms of hadrons establish a gap in the underlying theory? |
| [Quark-mass splittings](reports/quark-mass-splittings.md) | Which minimum and maximum splittings do the October and November proofs control, and which steps extend to three sea flavors? |
| [Tenfold splittings and the QCD scale](reports/tenfold-splitting-and-qcd-scale.md) | Can two fully reconstructed six-flavor theories have tenfold different mass splittings at one reference coupling, and where can their masses sit relative to a QCD scale? |
| [Heavy-quark decoupling](reports/heavy-quark-decoupling.md) · [PDF](reports/heavy-quark-decoupling.pdf) | Which heavy-mass and cutoff limits recover pure gauge correlations for every SU(N)? |
| [Chiral SU(5) generation and mass matrices](reports/chiral-mass-and-generations.md) · [PDF](reports/chiral-mass-and-generations.pdf) | Which generation counts and mixing patterns have an interacting construction? What changes with a propagating Higgs? |
| [A propagating Higgs in chiral SU(5)](reports/chiral-yukawa-continuum.md) · [PDF](reports/chiral-yukawa-continuum.pdf) | How far do the arbitrary-generation Weyl phase, signed Yukawa integral and scalar blocking estimates extend cutoff removal? |

## Findings in brief

1. **The proof compiles and the kernel accepts it.** `lake build` passed in 2 h 45 min on Lean 4.32.0 with the pinned Mathlib; the public theorem `YangMills.jointExistence`, the detailed theorem `YangMills.constructed` and the SU(2) corollary depend on `propext`, `Classical.choice` and `Quot.sound` only; our own kernel replay accepted the 93,999 declarations they use.
2. **The group's checks reproduce.** Its integrity, review and Comparator stages passed here for the public target and for its two stronger targets.
3. **What is proved:** a Wightman quantum field theory obtained as a continuum limit of four-dimensional Wilson lattice gauge theory, for one phase of a subsequential infinite-volume limit, with a stress tensor, an operator product expansion and the leading short-distance laws of asymptotic freedom.
4. **What stays open:** the mass gap, uniqueness of the infinite-volume limit and of the phase, universality of the lattice limit, all-orders perturbative agreement, Wilson loops and particle states.
5. **Main caution of this review:** the public target leaves the identity of the lattice observables unspecified; the Yang–Mills identification sits in the detailed theorem, stated through internal definitions that no human has yet read in full.
6. **An extension made by this review:** the hypothesis of the theorem is proved in Lean for SU(N), every N ≥ 2, which gives formal instances of the public theorem for SU(3), SU(4) and SU(5); the submission has SU(2) only (`lean/VariationSUN.lean`, Note 10).

## Novelty and review status

| Part | Status |
|---|---|
| The construction itself (OpenAI) | New if it stands; kernel-checked; its definitions await full human review |
| Techniques it formalizes: block-spin renormalization group, reflection positivity, OS reconstruction | Known mathematics |
| Rebuild, axiom audit, kernel replay, rerun of the group's checks (this review) | Reproduction of existing claims on independent hardware |
| Probes A, B, D, E of the public statement (this review) | New, machine-checked, small |
| Simplicity of su(N) in the form the theorem needs, and the instances for SU(N) (this review) | A classical fact, formalized here; the submission and the pinned Mathlib have no such statement for su(N). Machine-checked |
| Other Lean variations: charge quantization, anisotropic tori, hopping operator, product groups (this review) | New formal statements and small lemmas. For compact directions only the lattice-limit clause is formulated and calibrated; no family with observables is constructed there |
| Reading of the statement, proof scheme, account of the spectrum (this review) | Our interpretation; unreviewed |
| The remark that the Ward identity forces a nonzero truncated ⟨T; Θ; Θ⟩ | Ours; unformalized |
| Conditional elements | All conclusions about Yang–Mills content depend on the internal definitions meaning what their comments say |

## Reproducing

From a clone of this repository with [elan](https://github.com/leanprover/elan) installed, about 60 GB of free disk and 32 GB of memory:

```sh
lake exe cache get
lake build WilsonReference WilsonConstruction
lake env lean -j1 -DmaxHeartbeats=0 -DmaxRecDepth=4096 VerifyJoint.lean
lake env lean -DmaxHeartbeats=0 independent-review/lean/OwnAudit.lean
lake env lean -DmaxHeartbeats=0 independent-review/lean/OwnReplay.lean
lake env lean independent-review/lean/SpecProbes.lean
lake env lean independent-review/lean/ZeroInsertionProbe.lean
```

`OwnAudit.lean` and `ArchMap.lean` write their tables to an absolute output directory set inside the file; adjust it before running. Files that import the full solution (`OwnAudit.lean`, `OwnReplay.lean`, `VariationSUN.lean`, `SU4Skeleton.lean`) need between 11 and 21 GB of memory. Building executes the submission's Lean code with the permissions of the account that runs it.
