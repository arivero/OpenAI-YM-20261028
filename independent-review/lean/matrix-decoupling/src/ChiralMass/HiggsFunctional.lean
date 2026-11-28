import ChiralMass.HiggsIntegrals
import ChiralMass.HiggsCoefficients

/-! Pair the scalar integral with the original complex linear Weyl reading.
No uniform bound on the signed density or the inverse partition is assumed. -/
set_option autoImplicit false
set_option maxHeartbeats 500000
noncomputable section
namespace ChiralMass.HiggsFunctional
open YM YM.CF YM.Lattice MeasureTheory ChiralMass.HiggsField ChiralMass.HiggsLaplace
open ChiralMass.HiggsIntegrals ChiralMass.HiggsCoefficients Complex
open scoped BigOperators Topology Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra
variable {I : Type*} [Fintype I] [DecidableEq I]

theorem expand (L : Op I →ₗ[ℂ] ℂ) (M : Op I) :
    L M = ∑ i, ∑ j, M i j * L (Matrix.single i j 1) := by
  have he : M = ∑ i, ∑ j, M i j • Matrix.single i j (1:ℂ) := by
    simpa only [Matrix.smul_single,smul_eq_mul,mul_one] using Matrix.matrix_eq_sum_single M
  conv_lhs => rw [he]
  simp only [map_sum,map_smul,smul_eq_mul]

variable {l : Side} {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (u : X → Lat.Bkg l) (L : X → Op I →ₗ[ℂ] ℂ)

def wellRead : Prop := ∀ i j, Integrable (fun x => L x (Matrix.single i j 1)) μ

def matrixTerm (m lam k : ℝ) (M : Field l → Op I) (z : ℂ) : ℂ :=
  jointTerm μ u m lam k (fun p => L p.1 (M p.2)) z

/-- A coefficient at arbitrary sites of a matrix-valued scalar polynomial.
The finite set of matrix units supplies the integrable signed amplitudes. -/
theorem matrix_data (um : Measurable u) (hL : wellRead μ L) (m lam k : ℝ) (hl : 0<lam)
    (M : Field l → Op I) (hm : Continuous M) (d : ℕ)
    (hom : ∀ (r : ℝ) (h : Field l), M (r • h) = (r:ℂ)^d • M h) :
    Differentiable ℂ (matrixTerm μ u L m lam k M) ∧
    ∀ z, Integrable (fun p : X × Field l => L p.1 (M p.2) *
      factor (fun p : X × Field l => potential m lam p.2)
        (fun p => k*kinetic (u p.1) p.2) z p) (μ.prod (gaussian l)) := by
  let e (i j : I) (h : Field l) := M h i j
  have cont (i j : I) : Continuous (e i j) := hm.matrix_elem i j
  have growth (i j : I) : ∃ C : ℝ, 0≤C ∧ ∀ h, ‖e i j h‖ ≤ C*Real.exp ((d:ℝ)*normSum h) := by
    apply exponential_bound _ (cont i j) d
    intro r h
    dsimp [e]
    rw [hom, Matrix.smul_apply, smul_eq_mul]
  choose C pC bC using growth
  let a (i j : I) (x : X) := L x (Matrix.single i j 1)
  let P (x : X) : ℝ := ∑ i, ∑ j, C i j * ‖a i j x‖
  have iP : Integrable P μ := by
    apply integrable_finsetSum
    intro i _
    exact integrable_finsetSum _ fun j _ => (hL i j).norm.const_mul _
  have pos (x) : 0≤P x := Finset.sum_nonneg fun i _ => Finset.sum_nonneg
    fun j _ => mul_nonneg (pC i j) (norm_nonneg _)
  have gmeas : AEStronglyMeasurable (fun p : X × Field l => L p.1 (M p.2)) (μ.prod (gaussian l)) := by
    have eq : (fun p : X × Field l => L p.1 (M p.2)) =
        fun p => ∑ i, ∑ j, e i j p.2 * a i j p.1 := funext fun p => expand (L p.1) (M p.2)
    rw [eq]
    apply Finset.aestronglyMeasurable_fun_sum; intro i _
    apply Finset.aestronglyMeasurable_fun_sum; intro j _
    exact ((cont i j).measurable.comp measurable_snd).aestronglyMeasurable.mul
      ((hL i j).aestronglyMeasurable.comp_fst)
  have bg (p : X × Field l) : ‖L p.1 (M p.2)‖ ≤ P p.1 * Real.exp ((d:ℝ)*normSum p.2) := by
    rw [expand]
    unfold P
    rw [Finset.sum_mul]
    apply (norm_sum_le ..).trans
    apply Finset.sum_le_sum
    intro i _
    rw [Finset.sum_mul]
    apply (norm_sum_le ..).trans
    apply Finset.sum_le_sum
    intro j _
    rw [norm_mul]
    calc
      _ ≤ (C i j*Real.exp ((d:ℝ)*normSum p.2)) * ‖a i j p.1‖ :=
        mul_le_mul_of_nonneg_right (bC i j p.2) (norm_nonneg _)
      _ = _ := by ring
  exact ⟨joint_entire μ u um m lam k d hl _ gmeas P iP pos bg,
    joint_integrable μ u um m lam k d hl _ gmeas P iP pos bg⟩

end ChiralMass.HiggsFunctional
#print axioms ChiralMass.HiggsFunctional.matrix_data
