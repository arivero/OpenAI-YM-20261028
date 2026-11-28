import ChiralMass.YukawaPolynomial
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-! Root estimates for the finite Yukawa polynomials at fixed scalar hopping.
Volume in these estimates counts fine matter sites. -/
set_option autoImplicit false
set_option maxHeartbeats 500000
noncomputable section
namespace ChiralMass.Pressure
open MeasureTheory Filter Set Polynomial Complex
open scoped Topology BigOperators

theorem ae_common {I : Type*} [Countable I] (P : I → Polynomial ℂ)
    (base : ∀ i, (P i).eval 0 ≠ 0) : ∀ᵐ t : ℝ, ∀ i, (P i).eval (t:ℂ) ≠ 0 := by
  apply ae_all_iff.mpr
  intro i
  have hp : P i ≠ 0 := fun h => base i (by rw [h]; simp)
  have f := (Polynomial.finite_setOf_isRoot hp).preimage Complex.ofReal_injective.injOn
  have h := compl_mem_ae_iff.mpr (f.measure_zero (volume : Measure ℝ))
  exact h

/-- A translated integrable logarithmic penalty on a real interval. R>=1
avoids a convention at t=0 (the single point has zero Lebesgue measure). -/
def cap (R : ℝ) (t : ℝ) : ℝ :=
  (Ioc (-R) R).indicator (fun x => Real.log R - Real.log x) t

theorem cap_nonneg (R : ℝ) (hR : 1 ≤ R) (x : ℝ) : 0 ≤ cap R x := by
  by_cases hx : x∈Ioc (-R) R
  · rw [cap,indicator_of_mem hx]
    by_cases nz : x=0
    · simp [nz,Real.log_nonneg hR]
    · rw [← Real.log_abs x]
      exact sub_nonneg.mpr (Real.log_le_log (abs_pos.mpr nz) (abs_le.mpr ⟨hx.1.le,hx.2⟩))
  · simp [cap,hx]

theorem cap_integrable (R : ℝ) (hR : 1≤R) : Integrable (cap R) := by
  unfold cap
  apply IntegrableOn.integrable_indicator _ measurableSet_Ioc
  apply IntegrableOn.sub
  · exact integrableOn_const measure_Ioc_lt_top.ne
  · exact (intervalIntegrable_iff_integrableOn_Ioc_of_le (by linarith : -R≤R)).mp
      intervalIntegral.intervalIntegrable_log'

theorem cap_integral (R : ℝ) (hR : 1≤R) : ∫ x, cap R x = 2*R := by
  unfold cap
  rw [integral_indicator measurableSet_Ioc,
    ← intervalIntegral.integral_of_le (by linarith : -R≤R),
    intervalIntegral.integral_sub intervalIntegrable_const intervalIntegral.intervalIntegrable_log',
    intervalIntegral.integral_const, integral_log, Real.log_neg_eq_log]
  simp only [smul_eq_mul]
  ring

def penalty (B : ℝ) (z : ℂ) (t : ℝ) : ℝ :=
  if 2*B < ‖z‖ then Real.log 2 else cap (2*B) (t-z.re)

theorem root_bound (B : ℝ) (hB : 1≤B) (z : ℂ) (t : ℝ)
    (ht : |t|≤B) (different : t ≠ z.re) :
    ‖z‖ * Real.exp (-penalty B z t) ≤ ‖(t:ℂ)-z‖ := by
  have R : 0 < 2*B := by linarith
  have dif : |t-z.re| ≤ ‖(t:ℂ)-z‖ := Complex.abs_re_le_norm ((t:ℂ)-z)
  by_cases far : 2*B < ‖z‖
  · rw [penalty,if_pos far,Real.exp_neg,Real.exp_log (by norm_num)]
    have tr := norm_sub_le (z-(t:ℂ)) (-(t:ℂ))
    rw [sub_neg_eq_add,sub_add_cancel,norm_neg,norm_sub_rev,Complex.norm_real,Real.norm_eq_abs] at tr
    linarith only [tr, ht, far]
  · rw [penalty,if_neg far]
    by_cases close : (t-z.re) ∈ Ioc (-(2*B)) (2*B)
    · rw [cap,indicator_of_mem close,neg_sub,Real.exp_sub,← Real.log_abs (t-z.re),
        Real.exp_log (abs_pos.mpr (sub_ne_zero.mpr different)),Real.exp_log R]
      calc
        _ ≤ (2*B) * (|t-z.re|/(2*B)) :=
          mul_le_mul_of_nonneg_right (le_of_not_gt far) (div_nonneg (abs_nonneg _) R.le)
        _ = |t-z.re| := by field_simp
        _ ≤ _ := dif
    · rw [cap,indicator_of_notMem close,neg_zero,Real.exp_zero,mul_one]
      have large : 2*B ≤ |t-z.re| := by
        by_contra! h
        exact close ⟨(abs_lt.mp h).1,(abs_lt.mp h).2.le⟩
      exact (le_of_not_gt far).trans (large.trans dif)

end ChiralMass.Pressure
#print axioms ChiralMass.Pressure.ae_common
#print axioms ChiralMass.Pressure.cap_integral
#print axioms ChiralMass.Pressure.root_bound
