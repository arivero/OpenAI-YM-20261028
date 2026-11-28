import ChiralMass.HiggsFunctional
import ChiralMass.CommonParameters

set_option autoImplicit false
set_option maxHeartbeats 400000
noncomputable section
namespace ChiralMass.HiggsFunctional
open YM YM.CF YM.Lattice MeasureTheory ChiralMass.HiggsField ChiralMass.HiggsLaplace
open ChiralMass.HiggsIntegrals ChiralMass.HiggsCoefficients Complex Filter
open scoped BigOperators Topology Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra
variable {I J X : Type*} [Fintype I] [DecidableEq I] [MeasurableSpace X] {l : Side}
    (μ : Measure X) [SFinite μ] (u : X → Lat.Bkg l) (L : X → Op I →ₗ[ℂ] ℂ)

def weighted (m lam k : ℝ) (S : ℂ → Field l → Op I) (z : ℂ) : ℂ :=
  ∫ p : X × Field l, L p.1 (S z p.2) *
    factor (fun p : X × Field l => potential m lam p.2) (fun p => k*kinetic (u p.1) p.2) z p
    ∂(μ.prod (gaussian l))

def sourcePoly (s : Finset J) (d : J → ℕ) (M : J → Field l → Op I) (z : ℂ) (h : Field l) :=
  ∑ j ∈ s, z^(d j) • M j h

omit [SFinite μ] in
theorem polynomial_entire (um : Measurable u) (hL : wellRead μ L)
    (m lam k : ℝ) (hl : 0<lam) (s : Finset J) (d : J → ℕ) (M : J → Field l → Op I)
    (hm : ∀ j ∈ s, Continuous (M j)) (hom : ∀ j ∈ s, ∀ (r : ℝ) h, M j (r • h) = (r:ℂ)^(d j) • M j h) :
    Differentiable ℂ (weighted μ u L m lam k (sourcePoly s d M)) := by
  have co j (hj : j ∈ s) := matrix_data μ u L um hL m lam k hl (M j) (hm j hj) (d j) (hom j hj)
  have eq (z : ℂ) : weighted μ u L m lam k (sourcePoly s d M) z =
      ∑ j ∈ s, z^(d j)*matrixTerm μ u L m lam k (M j) z := by
    unfold weighted sourcePoly
    simp only [map_sum,map_smul,smul_eq_mul,Finset.sum_mul,mul_assoc]
    rw [integral_finsetSum]
    · exact Finset.sum_congr rfl fun j _ => integral_const_mul _ _
    · intro j hj
      exact ((co j hj).2 z).const_mul _
  rw [funext eq]
  apply Differentiable.fun_sum
  intro j hj
  exact (differentiable_id.pow _).mul (co j hj).1

omit [SFinite μ] in
theorem polynomial_integrable (um : Measurable u) (hL : wellRead μ L)
    (m lam k : ℝ) (hl : 0<lam) (s : Finset J) (d : J → ℕ) (M : J → Field l → Op I)
    (hm : ∀ j ∈ s, Continuous (M j)) (hom : ∀ j ∈ s, ∀ (r : ℝ) h, M j (r • h) = (r:ℂ)^(d j) • M j h)
    (z : ℂ) : Integrable (fun p : X × Field l => L p.1 ((sourcePoly s d M) z p.2) *
    factor (fun p : X × Field l => potential m lam p.2) (fun p => k*kinetic (u p.1) p.2) z p)
    (μ.prod (gaussian l)) := by
  simp only [sourcePoly,map_sum,map_smul,smul_eq_mul,Finset.sum_mul,mul_assoc]
  apply integrable_finsetSum
  intro j hj
  exact ((matrix_data μ u L um hL m lam k hl (M j) (hm j hj) (d j) (hom j hj)).2 z).const_mul _

def scalarZ (l : Side) (m lam : ℝ) : ℝ := ∫ h : Field l, Real.exp (-potential m lam h) ∂gaussian l

theorem scalarZ_pos (m lam : ℝ) (hl : 0<lam) : 0 < scalarZ l m lam := by
  apply integral_exp_pos
  have hc : Continuous (potential (l:=l) m lam) :=
    ((continuous_const (y:=m)).mul normSum_cont).add ((continuous_const (y:=lam)).mul quartic_cont)
  apply Integrable.of_bound (Real.continuous_exp.comp hc.neg).aestronglyMeasurable
    (Real.exp ((Fintype.card (Site l):ℝ)*((-m)^2/(4*lam))))
  filter_upwards with h
  change ‖Real.exp (-potential m lam h)‖ ≤ _
  rw [Real.norm_of_nonneg (Real.exp_pos _).le]
  apply Real.exp_le_exp.mpr
  change -(m*normSum h+lam*quartic h) ≤ _
  linarith only [tame (-m) lam hl h]

omit [Fintype I] in
theorem weighted_zero (m lam k : ℝ) (S : ℂ → Field l → Op I) (hS : ∀ h, S 0 h = 1) :
    weighted μ u L m lam k S 0 = (∫ x, L x 1 ∂μ) * (scalarZ l m lam : ℂ) := by
  unfold weighted
  simp only [hS, factor,zero_mul,sub_zero,← Complex.ofReal_neg,← Complex.ofReal_exp]
  rw [integral_prod_mul (fun x => L x 1) (fun h : Field l => ((Real.exp (-potential m lam h):ℝ):ℂ))]
  congr 1
  exact integral_complex_ofReal
end ChiralMass.HiggsFunctional
#print axioms ChiralMass.HiggsFunctional.polynomial_entire
#print axioms ChiralMass.HiggsFunctional.scalarZ_pos
#print axioms ChiralMass.HiggsFunctional.weighted_zero
