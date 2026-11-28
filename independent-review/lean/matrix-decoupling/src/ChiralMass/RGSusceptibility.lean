import Mathlib
set_option autoImplicit false
noncomputable section
namespace ChiralMass.RGSusceptibility

/-- Arithmetic consequence of integration by parts and Cauchy--Schwarz
for a unit block probe. The Fisher estimate is an explicit hypothesis;
this lemma does not prove Brascamp--Lieb or integration by parts. -/
theorem lower_response (a A lam κ V J : ℝ)
    (ha : 0 < a) (hA : 0 < A) (hlam : 0 ≤ lam) (hκ : 0 ≤ κ) (hV : 0 ≤ V)
    (hscore : 1 ≤ V * J) (hJ : J ≤ 2*A + 60*lam/a) :
    κ / (A + 30*lam/a) ≤ 2*κ*V := by
  have hden : 0 < A + 30*lam/a := by positivity
  have hmul : 1 ≤ V * (2*A + 60*lam/a) :=
    hscore.trans (mul_le_mul_of_nonneg_left hJ hV)
  apply (div_le_iff₀ hden).2
  have hk := mul_le_mul_of_nonneg_left hmul hκ
  have heq : 2*A + 60*lam/a = 2*(A + 30*lam/a) := by ring
  rw [heq] at hk
  nlinarith

/-- The variance upper estimate is separately supplied, for instance by
Brascamp--Lieb in the constant mode. -/
theorem upper_response (b κ V : ℝ) (hb : 0 < b) (hκ : 0 ≤ κ)
    (hV : V ≤ 1/(2*b)) : 2*κ*V ≤ κ/b := by
  apply (le_div_iff₀ hb).2
  have hbound := (le_div_iff₀ (show 0 < 2*b by positivity)).1 hV
  have hk := mul_le_mul_of_nonneg_left hbound hκ
  nlinarith

/-- `M₂ ≤ 5/a` and the quartic Hessian bound give the Fisher estimate
used above. The factor ten is the number of real components per site. -/
theorem fisher_bound (a A lam M J : ℝ) (_ha : 0 < a) (hlam : 0 ≤ lam)
    (hM : M ≤ 5/a) (hJ : J ≤ 2*A + 12*lam*M) :
    J ≤ 2*A + 60*lam/a := by
  have hh := mul_le_mul_of_nonneg_left hM (show 0 ≤ 12*lam by positivity)
  have heq : (12*lam)*(5/a) = 60*lam/a := by ring
  rw [heq] at hh
  linarith

#print axioms lower_response
#print axioms upper_response
#print axioms fisher_bound
end ChiralMass.RGSusceptibility
