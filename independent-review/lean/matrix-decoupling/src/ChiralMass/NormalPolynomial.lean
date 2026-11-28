import ChiralMass.HiggsPolynomial
import ChiralMass.PhysicalYukawa

/-! Normal-ordered pair sources with two independent spin blocks, on an
arbitrary finite Fock space. This is the scalar-integration step, independent
of the choice of the finite chiral vacuum functional. -/
set_option autoImplicit false
set_option maxHeartbeats 450000
noncomputable section
namespace ChiralMass.NormalPolynomial
open YM YM.CF YM.CF.Fock YM.Lattice ChiralMass.HiggsField
open ChiralMass.HiggsFunctional ChiralMass.HiggsIntegrals ChiralMass.PhysicalYukawa
open MeasureTheory Complex
open scoped Matrix Matrix.Norms.L2Operator BigOperators Topology
attribute [local instance] YM.CF.opCStarAlgebra
variable {l : Side} {T : Type*} [LinearOrder T] [Fintype T]
    (A D : HiggsField.Field l → FC T)

def polyTerm (j : ℕ × ℕ) (h : HiggsField.Field l) : FC T :=
  (((j.1.factorial:ℂ)*(j.2.factorial:ℂ))⁻¹) • ((A h)^j.1 * (D h)^j.2)

def boxes (T : Type*) [Fintype T] :=
  (Finset.range (Fintype.card T+1)) ×ˢ (Finset.range (Fintype.card T+1))

def normal (z : ℂ) (h : HiggsField.Field l) : FC T :=
  finiteExp z (A h) * finiteExp z (D h)

theorem expansion : normal A D = sourcePoly (boxes T) (fun j => j.1+j.2) (polyTerm A D) := by
  funext z h
  unfold normal finiteExp sourcePoly boxes polyTerm
  rw [Finset.sum_mul,Finset.sum_product]
  apply Finset.sum_congr rfl
  intro i _
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  simp only [Matrix.smul_mul,Matrix.mul_smul,smul_smul,pow_add,div_eq_mul_inv,mul_inv_rev]
  congr 1
  ring

theorem at_zero (h : HiggsField.Field l) : normal A D 0 h = 1 := by
  have hz (C : FC T) : finiteExp 0 C = 1 := by
    unfold finiteExp
    rw [Finset.sum_eq_single 0]
    · simp
    · intro k _ hk; simp [zero_pow hk]
    · simp
  simp [normal,hz]

variable {X : Type*} [MeasurableSpace X] (μ : Measure X) (u : X → Lat.Bkg l)
    (L : X → FC T →ₗ[ℂ] ℂ)

theorem entire (um : Measurable u) (hL : wellRead μ L) (m lam k : ℝ) (hl : 0<lam)
    (cA : Continuous A) (cD : Continuous D)
    (rA : ∀ (r : ℝ) h, A (r • h) = (r:ℂ) • A h)
    (rD : ∀ (r : ℝ) h, D (r • h) = (r:ℂ) • D h) :
    Differentiable ℂ (weighted μ u L m lam k (normal A D)) := by
  rw [expansion]
  apply polynomial_entire μ u L um hL m lam k hl
  · intro j _
    exact (continuous_const (y:=(((j.1.factorial:ℂ)*(j.2.factorial:ℂ))⁻¹))).smul
      ((cA.pow j.1).mul (cD.pow j.2))
  · intro j _ r h
    simp only [polyTerm,rA,rD,smul_pow,Matrix.smul_mul,Matrix.mul_smul,smul_smul,pow_add]
    congr 1
    ring

end ChiralMass.NormalPolynomial
#print axioms ChiralMass.NormalPolynomial.entire
