import Construction

/-! Reassemble the complete October public existence statement from the lower-level
multiscale existence theorem. The public theorem and its solution module are not
imported. The auxiliary kernel penalty is kept separate from the physical coupling. -/

set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 8192
noncomputable section

namespace WilsonReader
open YM YM.OPE.Orbits YM.Nonperturbative
open YangMills Filter

/-- Expose the exact ultraviolet slope in addition to all four public
conclusions on the very same family and every requested refinement. -/
theorem continuumExistenceWithSlope (G : GaugeGroup) (simple : G.IsSimple) :
    ∃ C : WilsonFamily G, WilsonRegularity C ∧
      (∀ ε : ℝ, 0 < ε → ∀ᶠ N : ℕ in atTop, ∀ p,
        |C.beta N p / Real.log (C.mesh N)⁻¹ - 11 * G.core.casimir / (24 * Real.pi^2)| < ε) ∧
      ∀ p : ℕ → ℕ, StrictMono p → ∃ q : ℕ → ℕ, StrictMono q ∧
        ∃ T : Hierarchy C, T.Properties (p ∘ q) := by
  have simpleCore := YangMills.GaugeGroup.coreSimple simple
  obtain ⟨family, _, makes, refinements⟩ :=
    YM.Nonperturbative.existence.{0,0} G.core simpleCore 1 zero_lt_one
  refine ⟨YangMills.wilsonFamily family, YangMills.regular family simple makes, ?_, ?_⟩
  · intro ε hε
    have coefficient : 2 * Pert.Asymptotics.b0 G.core =
        11 * G.core.casimir / (24 * Real.pi^2) := by
      unfold Pert.Asymptotics.b0
      ring
    rw [← coefficient]
    filter_upwards [Pert.Asymptotics.zeroUp_bound family makes hε] with N hn
    exact fun p => hn N p le_rfl
  intro periods increasing
  let order : YM.Extraction.Order := ⟨.full, ⟨periods, increasing⟩⟩
  obtain ⟨refinement, _, fields, phases, reader, _, _, orderLimit, _, _, theory, _, separatedOPE, _, traceTest, _⟩ :=
    refinements order
  refine ⟨refinement.per.choose, refinement.per.monotone, YangMills.hierarchy fields reader, ?_⟩
  exact ⟨YangMills.wilsonLimit fields reader orderLimit,
    YangMills.publicReconstruction fields reader phases theory.reconstruction,
    YangMills.publicOPE fields reader separatedOPE,
    YangMills.publicTrace fields reader simple traceTest⟩

theorem continuumExistence : YangMills.JointExistence := by
  intro G simple
  obtain ⟨family, regularity, _, limits⟩ := continuumExistenceWithSlope G simple
  exact ⟨family, regularity, limits⟩

#print axioms continuumExistenceWithSlope
#print axioms continuumExistence
end WilsonReader
