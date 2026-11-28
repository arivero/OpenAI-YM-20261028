import ChiralMass.DynamicalYukawa
import Mathlib.Algebra.Polynomial.BigOperators

/-! Keep the scalar hopping fixed while varying the real Yukawa matrix ray.
The partition is a true complex polynomial; its degree grows with the
number of fine fermion sites. -/
set_option autoImplicit false
set_option maxHeartbeats 550000
noncomputable section
namespace ChiralMass.DynamicalYukawa
open YM YM.CF YM.CF.Fock YM.CF.SU YM.CF.Lat YM.Lattice YM.CF.Branch YM.CF.Cube
open YM.CF.Tenant YM.CF.Phase YM.CF.Mir YM.CF.Mir.Trip YM.CF.RP YM.CF.Reflect
open MeasureTheory Complex Filter ChiralMass.HiggsField ChiralMass.HiggsFunctional ChiralMass.HiggsLaplace
open ChiralMass.HiggsIntegrals ChiralMass.PhysicalYukawa ChiralMass.WeylReading Polynomial
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator BigOperators Topology ComplexOrder Polynomial
attribute [local instance] YM.CF.opCStarAlgebra

variable (C : Cut)
local notation "nₘ" => CSide C.size C.subdivision

def fixedReading (f : Tests C) (j z : ℂ) : ℂ :=
  ∫ p : Pack C.size C.subdivision × HiggsField.Field nₘ,
    light C f p.1 (scalarSource C.up C.down z p.2) *
    factor (fun p : Pack C.size C.subdivision × HiggsField.Field nₘ =>
      potential C.massCoefficient C.quarticCoefficient p.2)
      (fun p => C.hopping*kinetic (matterLinks p.1) p.2) j p
    ∂(wheel C.size C.subdivision).prod (gaussian nₘ)

def yukawaPolynomial (f : Tests C) (j : ℂ) : ℂ[X] :=
  ∑ q ∈ indices nₘ, Polynomial.monomial (exponent q)
    (matrixTerm (wheel C.size C.subdivision) matterLinks (light C f)
      C.massCoefficient C.quarticCoefficient C.hopping (coefficient C.up C.down q) j)

theorem fixed_eq_eval (f : Tests C) (hf : Continuous f) (j z : ℂ) :
    fixedReading C f j z = (yukawaPolynomial C f j).eval z := by
  unfold fixedReading yukawaPolynomial
  rw [normal_polynomial]
  simp only [sourcePoly,map_sum,map_smul,smul_eq_mul,Finset.sum_mul,mul_assoc,
    Polynomial.eval_finsetSum,Polynomial.eval_monomial]
  rw [integral_finsetSum]
  · apply Finset.sum_congr rfl
    intro q _
    rw [integral_const_mul,mul_comm]
    rfl
  · intro q _
    have he := matrix_data (wheel C.size C.subdivision) matterLinks (light C f) matterLinks_measurable
      (fun i j => release_wellRead C.regulator C.works C.stage f hf i j) C.massCoefficient
      C.quarticCoefficient C.hopping C.quartic_pos (coefficient C.up C.down q)
      (coeff_cont _ _ q) (exponent q) (coeff_scale _ _ q)
    exact (he.2 j).const_mul _

theorem degree_bound (f : Tests C) (j : ℂ) :
    (yukawaPolynomial C f j).natDegree ≤ 360 * Fintype.card (Site nₘ) := by
  have card : Fintype.card (Model nₘ) = 180 * Fintype.card (Site nₘ) := by
    rw [show Fintype.card (Model nₘ) = Fintype.card (Site nₘ) * (Fintype.card SpinIdx * Fintype.card Slot) from by
      simp [Model,Tx,Fintype.card_prod]]
    rw [SU.slots]; simp [SpinIdx]; omega
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro q hq
  apply (Polynomial.natDegree_monomial_le _).trans
  have h := Finset.mem_product.mp hq
  have h1 := Finset.mem_range.mp h.1
  have h2 := Finset.mem_range.mp h.2
  unfold exponent
  omega

def scalarOnly (j : ℂ) := matrixTerm (wheel C.size C.subdivision) matterLinks
    (light C (emptyF C.size C.subdivision)) C.massCoefficient C.quarticCoefficient
    C.hopping (fun _ => 1) j

theorem scalarOnly_entire : Differentiable ℂ (scalarOnly C) :=
  (matrix_data (wheel C.size C.subdivision) matterLinks (light C _) matterLinks_measurable
    (fun i j => release_wellRead C.regulator C.works C.stage _ continuous_const i j)
    _ _ _ C.quartic_pos (fun _ => 1) continuous_const 0 (by simp)).1

theorem scalarOnly_zero : scalarOnly C 0 ≠ 0 := by
  have h : scalarOnly C 0 = partition C 0 := by
    have zeroS (H : HiggsField.Field nₘ) : scalarSource C.up C.down 0 H = 1 := by
      simpa [scalarSource,normalSource] using normalSource_zero C.up C.down (components H)
    unfold scalarOnly partition reading matrixTerm jointTerm term weighted
    simp only [zeroS]
  rw [h]; exact partition_zero C

theorem fixed_zero (j : ℂ) :
    fixedReading C (emptyF C.size C.subdivision) j 0 = scalarOnly C j := by
  unfold fixedReading scalarOnly matrixTerm jointTerm term
  have h (H : HiggsField.Field nₘ) : scalarSource C.up C.down 0 H = 1 := by
    simpa [scalarSource,normalSource] using normalSource_zero C.up C.down (components H)
  simp only [h]

/-- Select genuine hopping at every cutoff before any Yukawa changes. The
nonzero constants are the actual dynamical-scalar zero-Yukawa partitions. -/
theorem common_hopping_polynomials {I : Type*} [Countable I] (rows : I → Cut)
    (δ : I → ℝ) (hδ : ∀ i, 0<δ i) :
    ∃ s : ℝ, 0<s ∧ s<1 ∧ ∀ i, let D := rows i
      let j : ℂ := ((1+δ i*s:ℝ):ℂ)
      let f := emptyF D.size D.subdivision
      (yukawaPolynomial D f j).eval 0 ≠ 0 ∧
      (yukawaPolynomial D f j).natDegree ≤ 360*Fintype.card (Site (CSide D.size D.subdivision)) ∧
      ∀ z, fixedReading D f j z = (yukawaPolynomial D f j).eval z := by
  obtain ⟨s,h0,h1,h⟩ := ChiralMass.CommonParameters.positive_relative_shifts
    (fun i => scalarOnly (rows i)) (fun i => scalarOnly_entire (rows i))
    (fun i => scalarOnly_zero (rows i)) δ hδ
  refine ⟨s,h0,h1,?_⟩
  intro i
  refine ⟨?_,degree_bound _ _ _,fun z => fixed_eq_eval _ _ continuous_const _ z⟩
  rw [← fixed_eq_eval _ _ continuous_const,fixed_zero]
  exact (h i).2.2

end ChiralMass.DynamicalYukawa
#print axioms ChiralMass.DynamicalYukawa.common_hopping_polynomials
#print axioms ChiralMass.DynamicalYukawa.degree_bound
