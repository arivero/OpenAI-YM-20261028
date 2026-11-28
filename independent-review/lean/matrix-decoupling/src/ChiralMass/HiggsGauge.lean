import ChiralMass.HiggsField

set_option autoImplicit false
set_option maxHeartbeats 400000
noncomputable section
namespace ChiralMass.HiggsField
open YM YM.CF YM.CF.SU YM.CF.Lat YM.Lattice MeasureTheory ProbabilityTheory
open scoped Matrix.Norms.L2Operator Topology
attribute [local instance] YM.CF.opCStarAlgebra

def realTurn (u : SU.E) : Vect ≃ₗᵢ[ℝ] Vect := by
  let T : Vect →ₗᵢ[ℝ] Vect :=
    { toLinearMap := (acts (fund u)).restrictScalars ℝ |>.toLinearMap
      norm_map' := turn_norm u }
  apply LinearIsometryEquiv.ofSurjective T
  intro h
  refine ⟨turn u⁻¹ h,?_⟩
  change turn u (turn u⁻¹ h) = h
  rw [← turn_comp,mul_inv_cancel]
  simp [turn,fund_one,acts]

theorem gaussian_gauge {l : Side} (g : Site l → SU.E) :
    MeasurePreserving (fun h : Field l => fun x => turn (g x) (h x)) (gaussian l) (gaussian l) := by
  apply measurePreserving_pi (fun _ : Site l => stdGaussian Vect) (fun _ => stdGaussian Vect)
  intro x
  change MeasurePreserving (realTurn (g x)) (stdGaussian Vect) (stdGaussian Vect)
  exact ⟨(realTurn (g x)).continuous.measurable, stdGaussian_map (realTurn (g x))⟩

theorem radius_gauge {l : Side} (g : Site l → SU.E) (h : Field l) :
    normSum (fun x => turn (g x) (h x)) = normSum h ∧
    quartic (fun x => turn (g x) (h x)) = quartic h := by
  simp [normSum,quartic,turn_norm]
end ChiralMass.HiggsField
#print axioms ChiralMass.HiggsField.gaussian_gauge
