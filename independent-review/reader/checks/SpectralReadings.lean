import Mathlib

/-! Spectral counterexample in the mass-gap appendix.
The density E exp(-E) on positive frequencies is normalized and places strictly
positive spectral weight in every interval above zero, even though its exact
connected Euclidean heat reading decays quadratically. -/

noncomputable section
open MeasureTheory Set
open scoped Interval

namespace WilsonReader.SpectralReadings

def lowWeight (u : ℝ) : ℝ := ∫ x : ℝ in (0 : ℝ)..u, x * Real.exp (-x)

def heatReading (s : ℝ) : ℝ :=
  ∫ x : ℝ in Ioi (0 : ℝ), x * Real.exp (-(1 + s) * x)

theorem lowWeightBounds (u : ℝ) (hu : 0 ≤ u) :
    Real.exp (-u) * (u^2 / 2) ≤ lowWeight u ∧ lowWeight u ≤ u^2 / 2 := by
  have intId : (∫ x : ℝ in (0 : ℝ)..u, x) = u^2 / 2 := by
    rw [integral_id]
    ring
  have lo : (∫ x : ℝ in (0 : ℝ)..u, Real.exp (-u) * x) ≤ lowWeight u := by
    apply intervalIntegral.integral_mono_on hu
    · exact (continuous_const.mul continuous_id).intervalIntegrable _ _
    · exact (continuous_id.mul (Real.continuous_exp.comp continuous_neg)).intervalIntegrable _ _
    · intro x hx
      rw [mul_comm (Real.exp (-u))]
      exact mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (neg_le_neg hx.2)) hx.1
  have hi : lowWeight u ≤ ∫ x : ℝ in (0 : ℝ)..u, x := by
    apply intervalIntegral.integral_mono_on hu
    · exact (continuous_id.mul (Real.continuous_exp.comp continuous_neg)).intervalIntegrable _ _
    · exact continuous_id.intervalIntegrable _ _
    · intro x hx
      calc x * Real.exp (-x) ≤ x * 1 :=
             mul_le_mul_of_nonneg_left (Real.exp_le_one_iff.mpr (neg_nonpos.mpr hx.1)) hx.1
           _ = x := mul_one _
  rw [intervalIntegral.integral_const_mul, intId] at lo
  exact ⟨lo, intId ▸ hi⟩

theorem noEmptyPositiveBand (u : ℝ) (hu : 0 < u) : 0 < lowWeight u :=
  lt_of_lt_of_le (mul_pos (Real.exp_pos _) (by positivity)) (lowWeightBounds u hu.le).1

theorem exactHeatReading (s : ℝ) (hs : 0 ≤ s) : heatReading s = (1 + s)⁻¹ ^ 2 := by
  have h := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := 2) (r := 1 + s)
    (by norm_num) (by linarith)
  norm_num [Real.Gamma_add_one, Real.Gamma_one] at h
  simpa only [heatReading, neg_mul, one_div, inv_pow] using h

theorem totalWeight : heatReading 0 = 1 := by
  simpa using exactHeatReading 0 le_rfl

/-- The last spectral implication in the susceptibility route. The input
bound is for the projection of a vector onto the tested band, with its actual
squared norm equal to the measure of the band. Integrability is explicit. -/
theorem emptyBand_of_susceptibilityBound (μ : Measure ℝ) [IsFiniteMeasure μ]
    (b B : ℝ) (threshold : B < 1 / b)
    (finiteForm : IntegrableOn (fun E : ℝ => 1 / E) (Ioc 0 b) μ)
    (uniform : (∫ E in Ioc 0 b, 1 / E ∂μ) ≤ B * μ.real (Ioc 0 b)) :
    μ (Ioc 0 b) = 0 := by
  have lower : (∫ _ in Ioc (0 : ℝ) b, 1 / b ∂μ) ≤ ∫ E in Ioc 0 b, 1 / E ∂μ := by
    apply setIntegral_mono_on (integrable_const _).integrableOn finiteForm measurableSet_Ioc
    intro E hE
    exact one_div_le_one_div_of_le hE.1 hE.2
  rw [setIntegral_const, smul_eq_mul, mul_comm] at lower
  apply (measureReal_eq_zero_iff (measure_ne_top μ _)).mp
  by_contra hn
  have positive : 0 < μ.real (Ioc 0 b) :=
    lt_of_le_of_ne measureReal_nonneg (Ne.symm hn)
  exact (not_lt_of_ge (lower.trans uniform)) (mul_lt_mul_of_pos_right threshold positive)

/-- Susceptibility form I + 11ᵀ and the equal-time norm on N test vectors. -/
def gramForm {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  ∑ i, (x i)^2

def susceptibilityForm {n : ℕ} (x : Fin n → ℝ) : ℝ :=
  gramForm x + (∑ i, x i)^2

theorem normalizedCoordinate (n : ℕ) (j : Fin n) :
    susceptibilityForm (fun i => if i = j then (1 : ℝ) else 0) =
      2 * gramForm (fun i => if i = j then (1 : ℝ) else 0) := by
  norm_num [susceptibilityForm, gramForm]

theorem collectiveReading (n : ℕ) :
    susceptibilityForm (fun _ : Fin n => (1 : ℝ)) =
      (n + 1 : ℝ) * gramForm (fun _ : Fin n => (1 : ℝ)) := by
  simp [susceptibilityForm, gramForm]
  ring

#print axioms lowWeightBounds
#print axioms noEmptyPositiveBand
#print axioms exactHeatReading
#print axioms totalWeight
#print axioms emptyBand_of_susceptibilityBound
#print axioms normalizedCoordinate
#print axioms collectiveReading
end WilsonReader.SpectralReadings
