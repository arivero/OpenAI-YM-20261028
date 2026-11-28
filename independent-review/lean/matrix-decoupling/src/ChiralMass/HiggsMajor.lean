import ChiralMass.HiggsField
import ChiralMass.HiggsLaplace

/-! Entire unnormalized hopping integrals for a fluctuating fundamental
scalar on each finite torus, with an arbitrary integrable chiral amplitude.
A positive local scalar quartic permits any real bare mass coefficient. -/
set_option autoImplicit false
set_option maxHeartbeats 360000
noncomputable section
namespace ChiralMass.HiggsIntegrals
open YM YM.CF YM.CF.SU YM.CF.Lat YM.Lattice MeasureTheory Complex Filter
open ChiralMass.HiggsField ChiralMass.HiggsLaplace
open scoped Topology BigOperators

variable {l : Side}

def potential (m lam : ℝ) (h : Field l) : ℝ := m*normSum h + lam*quartic h

theorem tame (d lam : ℝ) (hl : 0 < lam) (h : Field l) :
    d*normSum h - lam*quartic h ≤ (Fintype.card (Site l):ℝ) * (d^2/(4*lam)) := by
  unfold normSum quartic
  rw [Finset.mul_sum,Finset.mul_sum, ← Finset.sum_sub_distrib]
  calc
    _ ≤ ∑ _x : Site l, (d^2/(4*lam)) := by
      apply Finset.sum_le_sum; intro x _
      rw [le_div_iff₀ (by positivity)]
      nlinarith only [sq_nonneg (2*lam*‖h x‖^2-d)]
    _ = _ := by simp

variable {X : Type*} [MeasurableSpace X] (μ : Measure X) [SFinite μ]
    (u : X → Bkg l) (um : Measurable u)

def jointTerm (m lam k : ℝ) (g : X × Field l → ℂ) :=
  term (μ.prod (gaussian l)) (fun p => potential m lam p.2)
    (fun p => k * kinetic (u p.1) p.2) g

omit [MeasurableSpace X] in
/-- A finite-box bound independent of the background links and scalar values.
Here A can be any integrable absolute envelope of the signed gauge amplitude. -/
theorem major_bound (m lam k R c : ℝ) (hl : 0<lam) (hR : 0≤R)
    (g : X × Field l → ℂ) (A : X → ℝ)
    (hA : ∀ x, 0≤A x)
    (hg : ∀ p, ‖g p‖ ≤ A p.1 * Real.exp (c*normSum p.2)) (p : X × Field l) :
    major (fun p : X × Field l => potential m lam p.2)
      (fun p => k * kinetic (u p.1) p.2) g R p ≤
      A p.1 * Real.exp ((Fintype.card (Site l):ℝ)*((c + 16*|k| *(1+R)-m)^2/(4*lam))) := by
  let s := normSum p.2
  let e := kinetic (u p.1) p.2
  let q := quartic p.2
  have be : |k*e|≤ 16*|k| *s := by
    rw [abs_mul, abs_of_nonneg (kinetic_nonneg _ _)]
    calc
      _ ≤ |k| *(16*s) := mul_le_mul_of_nonneg_left (kinetic_controls _ _) (abs_nonneg _)
      _ = _ := by ring
  have h1 : 1+|k*e| ≤ Real.exp (16*|k| *s) := by
    linarith only [be,Real.add_one_le_exp (16*|k| *s)]
  have h2 := mul_le_mul (hg p) h1 (by positivity) (mul_nonneg (hA p.1) (Real.exp_pos _).le)
  let D := c+16*|k| *(1+R)-m
  have he' : c*s + 16*|k| *s + (-(m*s+lam*q)+R*|k*e|) ≤
      (Fintype.card (Site l):ℝ)*(D^2/(4*lam)) := by
    have ht : D*s-lam*q ≤ _ := tame D lam hl p.2
    dsimp [D] at ht ⊢
    linarith only [ht,mul_le_mul_of_nonneg_left be hR]
  change ‖g p‖*(1+|k*e|)*Real.exp (-(m*s+lam*q)+R*|k*e|) ≤ _
  apply (mul_le_mul_of_nonneg_right h2 (Real.exp_pos _).le).trans
  calc
    _ = A p.1 * Real.exp (c*s+16*|k| *s+(-(m*s+lam*q)+R*|k*e|)) := by
      rw [Real.exp_add (c*s+16*|k| *s) (-(m*s+lam*q)+R*|k*e|),
        Real.exp_add (c*s) (16*|k| *s)]
      dsimp only [s]
      ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr he') (hA _)


end ChiralMass.HiggsIntegrals
