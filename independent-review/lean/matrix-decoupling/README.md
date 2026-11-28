# Matrix masses and heavy-quark limits

These Lean 4.32 extensions use three pinned releases. Each profile starts a fresh Lean process tree with the compiled imports of one release. The October pure-gauge and November massive-QCD trees assign different meanings to some of the same module names.

| Profile | Pinned source | Main results |
|---|---|---|
| `pure` | [October Yang–Mills](https://github.com/yang-mills-group/OpenAI-YM-20261028/tree/3456e5e75cf8d4cd558955a5c7638fba2d68f464) | `HeavyQuark.every_su_ordered` and `HeavyQuark.every_su_joint` give limits of the actual sea-determinant gauge correlations at each color rank. The checker imports the existing proof from [VariationSUN.lean](../VariationSUN.lean). |
| `chiral` | [November chiral SU(5)](https://github.com/yang-mills-group/OpenAI-chiral-20261115/tree/986dd35e0c0c930b90b0cd5886fb066ff7126be0) | Invariant mass criterion at arbitrary generation count, Yukawa pairings, both mixed color contractions, perturbative fixed-ratio arithmetic, actual overlap projectors and heavy-mirror decoupling on unbroken SU(5) links. |
| `chiral-extensions` | Same November chiral SU(5) sources | Arbitrary-generation gauge-only Weyl phase and normalized matrix-Yukawa regulators, including integrated gauge covariance and pressure bounds with a fluctuating fundamental scalar. The same profile checks scalar blocking and massive mirror resolvents. |
| `qcd` | [Massive QCD](https://github.com/yang-mills-group/OpenAI-QCD-20261104/tree/53f81cafe5cb9cd18cd0d5b49b8364cce50a0fe7) | `MatrixModel.Extension.continuum_with_matrix_regulators` compares a two-frame Higgs model with the released six-flavor interacting continuum on the same lattice sequence and fitted masses. |

With the published imports built in their respective checkouts, run the following commands from this directory. Pass the repository root in all three cases. The checker locates the QCD Lake project in its `proof` subdirectory.

```sh
python3 check.py pure /path/to/OpenAI-YM-20261028
python3 check.py chiral /path/to/OpenAI-chiral-20261115
python3 check.py chiral-extensions /path/to/OpenAI-chiral-20261115
python3 check.py qcd /path/to/OpenAI-QCD-20261104
```

For separately compiled releases, add `--olean-path` with the colon-separated directories containing that release's Lean library and its pinned Mathlib dependencies. The script checks the Git revision and toolchain, compiles the extensions with warnings as errors, and checks the printed axiom reports. Temporary outputs are removed after each run. [Original verification](verification.txt) · [Chiral extension verification](verification-extensions.txt)

The definitions and the physical scope of each result are given in the [heavy-quark report](../../reports/heavy-quark-decoupling.md) and the [SU(5) generation and mixing report](../../reports/chiral-mass-and-generations.md).

The [propagating-Higgs report](../../reports/chiral-yukawa-continuum.md) gives the regulator definitions, proven bounds and remaining continuum estimates.
