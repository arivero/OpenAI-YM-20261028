import Mathlib

open Filter MeasureTheory
open scoped Topology

/-! Finite-cutoff Gibbs concentration from explicit integral bounds.
`numer h` is the unnormalised tail integral and `denom h` the partition
function. The two estimates below are hypotheses, not axioms: in an actual
finite-measure model they follow by integrating the pointwise bounds over
respectively the tail and a positive-measure low-action set. -/

namespace ClassicalLimit

/-- On the tail, the Boltzmann factor is at most its value at ε. -/
theorem tail_weight (ε action t : ℝ) (ht : 0 < t) (ha : ε ≤ action) :
    Real.exp (-action / t) ≤ Real.exp (-ε / t) := by
  apply Real.exp_le_exp.mpr
  apply (div_le_div_iff_of_pos_right ht).2
  linarith

/-- On the low-action region, the Boltzmann factor has this lower bound. -/
theorem low_weight (ε action t : ℝ) (ht : 0 < t) (ha : action ≤ ε / 2) :
    Real.exp (-ε / (2*t)) ≤ Real.exp (-action / t) := by
  apply Real.exp_le_exp.mpr
  have : -ε / (2*t) = (-ε / 2) / t := by ring
  rw [this]
  apply (div_le_div_iff_of_pos_right ht).2
  linarith

theorem tail_bound (ε g h C b numer denom : ℝ)
    (he : 0 < ε) (hg : 0 < g) (hh : 0 < h) (hb : 0 < b)
    (hn : 0 ≤ numer) (hnum : numer ≤ C * Real.exp (-ε / (h * g^2)))
    (hden : b * Real.exp (-ε / (2 * (h * g^2))) ≤ denom) :
    numer / denom ≤ (C / b) * Real.exp (-ε / (2 * (h * g^2))) := by
  have hd : 0 < h * g^2 := mul_pos hh (sq_pos_of_pos hg)
  have hdenpos : 0 < denom := lt_of_lt_of_le (mul_pos hb (Real.exp_pos _)) hden
  have hhalf : 0 < 2 * (h * g^2) := by positivity
  have hC : 0 ≤ C := by
    have := Real.exp_pos (-ε / (h * g^2))
    nlinarith
  have hdiv : numer / denom ≤
      (C * Real.exp (-ε / (h * g^2))) /
      (b * Real.exp (-ε / (2 * (h * g^2)))) := by
    exact div_le_div₀ (mul_nonneg hC (le_of_lt (Real.exp_pos _))) hnum (mul_pos hb (Real.exp_pos _)) hden
  have hexp : Real.exp (-ε / (h * g^2)) =
      Real.exp (-ε / (2 * (h * g^2))) *
      Real.exp (-ε / (2 * (h * g^2))) := by
    rw [← Real.exp_add]
    congr 1
    field_simp
    ring
  rw [hexp] at hdiv
  have hp : Real.exp (-ε / (2 * (h * g^2))) ≠ 0 := ne_of_gt (Real.exp_pos _)
  have hb' : b ≠ 0 := ne_of_gt hb
  convert hdiv using 1; field_simp

theorem tail_tends_zero (ε g C b : ℝ) (numer denom : ℝ → ℝ)
    (he : 0 < ε) (hg : 0 < g) (hb : 0 < b)
    (hn : ∀ h > 0, 0 ≤ numer h)
    (hu : ∀ h > 0, numer h ≤ C * Real.exp (-ε / (h * g^2)))
    (hl : ∀ h > 0, b * Real.exp (-ε / (2 * (h * g^2))) ≤ denom h) :
    Tendsto (fun h => numer h / denom h) (𝓝[>] 0) (𝓝 0) := by
  have hc : 0 < ε / (2 * g^2) := by positivity
  have hlim : Tendsto (fun h : ℝ => Real.exp (-(ε / (2 * g^2)) * h⁻¹))
      (𝓝[>] 0) (𝓝 0) := by
    apply Real.tendsto_exp_atBot.comp
    exact tendsto_inv_nhdsGT_zero.const_mul_atTop_of_neg (neg_neg_of_pos hc)
  have hupper : Tendsto (fun h : ℝ => (C / b) * Real.exp (-(ε / (2 * g^2)) * h⁻¹))
      (𝓝[>] 0) (𝓝 0) := by
    simpa using tendsto_const_nhds.mul hlim
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hupper
  · filter_upwards [self_mem_nhdsWithin] with h hh
    have hh' : 0 < h := hh
    have hp : 0 < denom h := lt_of_lt_of_le (mul_pos hb (Real.exp_pos _)) (hl h hh')
    exact div_nonneg (hn h hh') (le_of_lt hp)
  · filter_upwards [self_mem_nhdsWithin] with h hh
    have hh' : 0 < h := hh
    have ht := tail_bound ε g h C b (numer h) (denom h) he hg hh' hb (hn h hh') (hu h hh') (hl h hh')
    convert ht using 1; congr 2; field_simp

/-- Finite measure concentration; integrability is explicit, integral estimates are derived. -/
theorem finite_measure_concentration {X : Type*} [MeasurableSpace X]
    (μ : Measure X) [IsFiniteMeasure μ] (S : X → ℝ) (hS : Measurable S)
    (ε g : ℝ) (he : 0 < ε) (hg : 0 < g)
    (hweight : ∀ h > 0, Integrable (fun x => Real.exp (-S x / (h * g^2))) μ)
    (hsmall : 0 < μ.real {x | S x < ε / 2}) :
    Tendsto (fun h => (∫ x in {x | ε ≤ S x}, Real.exp (-S x / (h * g^2)) ∂μ) /
      (∫ x, Real.exp (-S x / (h * g^2)) ∂μ)) (𝓝[>] 0) (𝓝 0) := by
  let tail : Set X := {x | ε ≤ S x}
  let small : Set X := {x | S x < ε / 2}
  have htail : MeasurableSet tail := measurableSet_le measurable_const hS
  have hsmallset : MeasurableSet small := measurableSet_lt hS measurable_const
  apply tail_tends_zero ε g (μ.real tail) (μ.real small) _ _ he hg hsmall
  · intro h hh
    exact setIntegral_nonneg htail (fun x hx => le_of_lt (Real.exp_pos _))
  · intro h hh
    have ht : 0 < h * g^2 := mul_pos hh (sq_pos_of_pos hg)
    have hm := setIntegral_mono_on (hweight h hh).integrableOn
      (integrableOn_const (measure_ne_top μ tail)) htail
      (fun x hx => tail_weight ε (S x) (h * g^2) ht hx)
    simpa [setIntegral_const, smul_eq_mul] using hm
  · intro h hh
    have ht : 0 < h * g^2 := mul_pos hh (sq_pos_of_pos hg)
    have hm := setIntegral_mono_on (integrableOn_const (measure_ne_top μ small))
      (hweight h hh).integrableOn hsmallset
      (fun x hx => low_weight ε (S x) (h * g^2) ht (le_of_lt hx))
    have hi := setIntegral_le_integral (hweight h hh)
      (Filter.Eventually.of_forall (fun x => le_of_lt (Real.exp_pos _))) (s := small)
    have hm' : μ.real small * Real.exp (-ε / (2 * (h * g^2))) ≤
        ∫ x in small, Real.exp (-S x / (h * g^2)) ∂μ := by
      simpa [setIntegral_const, smul_eq_mul] using hm
    exact le_trans hm' hi

/-- Finite measure concentration; integrability is explicit, integral estimates are derived. -/
theorem finite_measure_exp_bound {X : Type*} [MeasurableSpace X]
    (μ : Measure X) [IsFiniteMeasure μ] (S : X → ℝ) (hS : Measurable S)
    (ε g h : ℝ) (he : 0 < ε) (hg : 0 < g) (hh : 0 < h)
    (hweight : Integrable (fun x => Real.exp (-S x / (h * g^2))) μ)
    (hsmall : 0 < μ.real {x | S x < ε / 2}) :
    (∫ x in {x | ε ≤ S x}, Real.exp (-S x / (h * g^2)) ∂μ) /
      (∫ x, Real.exp (-S x / (h * g^2)) ∂μ) ≤
      (μ.real {x | ε ≤ S x} / μ.real {x | S x < ε / 2}) *
        Real.exp (-ε / (2 * (h * g^2))) := by
  let tail : Set X := {x | ε ≤ S x}
  let small : Set X := {x | S x < ε / 2}
  have htail : MeasurableSet tail := measurableSet_le measurable_const hS
  have hsmallset : MeasurableSet small := measurableSet_lt hS measurable_const
  apply tail_bound ε g h (μ.real tail) (μ.real small) _ _ he hg hh hsmall
  · exact setIntegral_nonneg htail (fun x hx => le_of_lt (Real.exp_pos _))
  · have ht : 0 < h * g^2 := mul_pos hh (sq_pos_of_pos hg)
    have hm := setIntegral_mono_on hweight.integrableOn
      (integrableOn_const (measure_ne_top μ tail)) htail
      (fun x hx => tail_weight ε (S x) (h * g^2) ht hx)
    simpa [setIntegral_const, smul_eq_mul] using hm
  · have ht : 0 < h * g^2 := mul_pos hh (sq_pos_of_pos hg)
    have hm := setIntegral_mono_on (integrableOn_const (measure_ne_top μ small))
      hweight.integrableOn hsmallset
      (fun x hx => low_weight ε (S x) (h * g^2) ht (le_of_lt hx))
    have hi := setIntegral_le_integral hweight
      (Filter.Eventually.of_forall (fun x => le_of_lt (Real.exp_pos _))) (s := small)
    have hm' : μ.real small * Real.exp (-ε / (2 * (h * g^2))) ≤
        ∫ x in small, Real.exp (-S x / (h * g^2)) ∂μ := by
      simpa [setIntegral_const, smul_eq_mul] using hm
    exact le_trans hm' hi

theorem critical_scaling (h c : ℝ) (hh : 0 < h) :
    h * (c / Real.sqrt h)^2 = c^2 := by
  have hs : Real.sqrt h ≠ 0 := ne_of_gt (Real.sqrt_pos.2 hh)
  have hs2 : (Real.sqrt h)^2 = h := Real.sq_sqrt (le_of_lt hh)
  field_simp
  nlinarith

end ClassicalLimit

#print axioms ClassicalLimit.finite_measure_concentration
#print axioms ClassicalLimit.critical_scaling

#print axioms ClassicalLimit.finite_measure_exp_bound
