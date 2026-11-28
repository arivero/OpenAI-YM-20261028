# Reproducing the six-flavor mass experiment

The [mathematical report](../../reports/tenfold-splitting-and-qcd-scale.md) compares two fully reconstructed massive-QCD theories at one reference coupling. The experiment also tests which comparisons between a quark mass and a running-coupling scale follow from the November release.

## Run the checks

Use the [November QCD checkout at `53f81ca`](https://github.com/yang-mills-group/OpenAI-QCD-20261104/tree/53f81cafe5cb9cd18cd0d5b49b8364cce50a0fe7), Python 3 and the pinned Lean 4.32.0 toolchain. From this directory run

```sh
python3 check.py /path/to/OpenAI-QCD-20261104 --kernel-replay
```

The script uses the Lake environment from the QCD checkout. If imports are missing it asks Lake to build those modules. An existing complete cache can instead be supplied with `--olean-path` and the matching Lean search path. Fresh arithmetic-only tests against a pure Yang–Mills checkout do not exercise the massive-QCD construction.

Use `--output /path/to/result` to keep the expanded source in `result/src/Tenfold` and the compiled modules in `result/lib/Tenfold`. Otherwise the check uses a temporary directory. The three `.lean.in` files incorporate specified line ranges from the original proof. The runner verifies SHA-256 hashes for those source files and applies the displayed indentation. Original code and compiled objects in the source checkout are not overwritten by the extension. [Upstream `FullRun`](https://github.com/yang-mills-group/OpenAI-QCD-20261104/blob/53f81cafe5cb9cd18cd0d5b49b8364cce50a0fe7/proof/YM/VStages/FullRun.lean) · [Upstream `Orchid`](https://github.com/yang-mills-group/OpenAI-QCD-20261104/blob/53f81cafe5cb9cd18cd0d5b49b8364cce50a0fe7/proof/YM/Mistral/Orchid.lean) · [Upstream `Aster`](https://github.com/yang-mills-group/OpenAI-QCD-20261104/blob/53f81cafe5cb9cd18cd0d5b49b8364cce50a0fe7/proof/YM/Mistral/Aster.lean)

## Statements to inspect

| File | Result |
|---|---|
| [Main.lean](Tenfold/Main.lean) | `measured_tenfold` certifies all fifteen fitted differences. `nominal_tenfold` fixes an exact factor of ten in the nominal splitting budget. `unbounded_amplification` allows any finite comparison factor by narrowing the baseline. |
| [MassScale.lean](Tenfold/MassScale.lean) | `common_mass_family` keeps one reference mass center in both continuum theories. `calibrated_mean_proxy_interval` bounds the mean relative to an explicitly defined exponential proxy. `small_in_reference_heavy_to_proxy` controls every flavor. `every_light_count_in_leading_test` holds the same full witness and Wilson path fixed and realizes all seven counts in the leading-slope test. |
| [Head.lean](Tenfold/Head.lean) | Extracts the coupling dependence of the reference center from the original definitions and proves its large-coupling-parameter asymptotics. |
| [Full.lean](Tenfold/Full.lean) | `theoryAt_iff_exists_signals` verifies that keeping the fitted signal witness gives an equivalent formulation of the public `TheoryAt`. `ready_theory` carries the same witness through reconstruction and vacuum selection. |
| [Running.lean](Tenfold/Running.lean) | Tests the original running-slope condition on a fixed actual path after inserting any positive energy unit in the fine-endpoint logarithm. |
| [Thresholds.lean](Tenfold/Thresholds.lean) | Checks the light-count intervals, the scale change and the separation condition in conventional **one-loop threshold matching**. The matching is an explicit extra assumption. |

The comparison uses the original equal-mass reference construction and two admissible keys for the same flavor direction. The numerator in a fold increase is a measured mass **difference**. The experiment neither imposes a ten-to-one ratio within one mass spectrum nor prescribes all six physical quark masses.

The [check log](verification.txt) records the compiler version and axiom reports. The additional `leanchecker` pass replays the new declarations in the environment of their imports. This is a kernel replay of the extension; the [separate endpoint receipt](../../reader/checks/november-replays.md) records the upstream build.
