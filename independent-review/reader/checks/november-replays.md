# Fresh November Lean existence checks

This receipt concerns three local builds of the pinned solution modules. A pass requires the dependency build to finish and a separate Lean import of the named theorem to report only permitted axioms. The original upstream comparator receipts and the independent October kernel replay are linked in the [reader guide](../README.md). Local compilation is a different verification procedure from rerunning a stock challenge/solution comparator.

| Project | Source revision | Endpoint | Fresh local result |
|---|---|---|---|
| Pure Yang–Mills | c1bb5a5566b2 | YangMills.jointExistence | Local solution compiled and endpoint axioms checked (Classical.choice, Quot.sound, propext) |
| Massive QCD | 53f81cafe5cb | YM.Massive.interacting_six | Local solution compiled and endpoint axioms checked (Classical.choice, Quot.sound, propext) |
| Chiral SU(5) | 986dd35e0c0c | ChiralSU5.exists_interacting_three_generation_theory_with_exact_running | Local replay retired before the endpoint audit (2 December 2026) |

The source toolchain is Lean 4.32.0. The projects share Mathlib revision 81a5d257c8e410db227a6665ed08f64fea08e997. Each proof uses its own build directory. Exact source-identical transitive cache entries may be reused. A pending or interrupted compilation carries no mathematical verdict.

The chiral replay was deliberately stopped after its last progress report of 16,400 completed modules. We kept the pinned source and released the partial compiler cache. The November 24 independent Comparator replay accepted the chiral construction with Lean and con-ron. The local pure Yang–Mills and massive-QCD endpoint receipts above remain valid. [Chiral verification record](https://github.com/yang-mills-group/chiral/blob/main/README.md)
