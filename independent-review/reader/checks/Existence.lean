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
open YangMills

theorem continuumExistence : YangMills.JointExistence := by
  intro G simple
  have simpleCore := YangMills.GaugeGroup.coreSimple simple
  obtain ⟨family, _, makes, refinements⟩ :=
    YM.Nonperturbative.existence.{0,0} G.core simpleCore 1 zero_lt_one
  refine ⟨YangMills.wilsonFamily family, YangMills.regular family simple makes, ?_⟩
  intro periods increasing
  let order : YM.Extraction.Order := ⟨.full, ⟨periods, increasing⟩⟩
  obtain ⟨refinement, _, fields, phases, reader, _, _, orderLimit, _, _, theory, _, separatedOPE, _, traceTest, _⟩ :=
    refinements order
  refine ⟨refinement.per.choose, refinement.per.monotone, YangMills.hierarchy fields reader, ?_⟩
  exact ⟨YangMills.wilsonLimit fields reader orderLimit,
    YangMills.publicReconstruction fields reader phases theory.reconstruction,
    YangMills.publicOPE fields reader separatedOPE,
    YangMills.publicTrace fields reader simple traceTest⟩

#print axioms continuumExistence
end WilsonReader
