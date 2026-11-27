import Mathlib
open Filter MeasureTheory
open scoped Topology

namespace HigherDimension

/-- The paper's Haar/plaquette estimate is the explicit hypothesis `bound`. -/
theorem strong_endpoint {ι : Type*} (F : Filter ι) (β M : ι → ℝ) (A : ℝ)
    (hβ : Tendsto β F (𝓝 0))
    (bound : ∀ᶠ x in F, |M x - 1| ≤ Real.exp (A * β x) - 1) :
    Tendsto M F (𝓝 1) := by
  have he : Tendsto (fun x => Real.exp (A * β x) - 1) F (𝓝 0) := by
    have ha : Tendsto (fun x => A * β x) F (𝓝 0) := by simpa using hβ.const_mul A
    have h : Tendsto (fun x => Real.exp (A * β x)) F (𝓝 1) := by
      simpa [Function.comp_def] using Real.continuous_exp.continuousAt.tendsto.comp ha
    simpa using h.sub (tendsto_const_nhds : Tendsto (fun _ : ι => (1 : ℝ)) F (𝓝 1))
  have hlo : Tendsto (fun x => 1 - (Real.exp (A * β x) - 1)) F (𝓝 1) := by
    simpa using tendsto_const_nhds.sub he
  have hhi : Tendsto (fun x => 1 + (Real.exp (A * β x) - 1)) F (𝓝 1) := by
    simpa using (tendsto_const_nhds : Tendsto (fun _ : ι => (1 : ℝ)) F (𝓝 1)).add he
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' hlo hhi
  · filter_upwards [bound] with x hx
    have h := (abs_le.mp hx).1
    linarith
  · filter_upwards [bound] with x hx
    have h := (abs_le.mp hx).2
    linarith

/-- Small-action input is uniform along the chosen filter: for every η a finite
constant C works eventually. No assertion about deriving that input is made. -/
theorem weak_endpoint {ι : Type*} (F : Filter ι) (β M : ι → ℝ)
    (hβ : Tendsto β F atTop) (hn : ∀ᶠ x in F, 0 ≤ M x)
    (bound : ∀ η > 0, ∃ C : ℝ, ∀ᶠ x in F, M x ≤ 8*η^2 + C / β x) :
    Tendsto M F (𝓝 0) := by
  refine tendsto_order.2 ⟨?_, ?_⟩
  · intro l hl
    filter_upwards [hn] with x hx
    linarith
  · intro u hu
    let η := Real.sqrt u / 8
    have hη : 0 < η := div_pos (Real.sqrt_pos.2 hu) (by norm_num)
    have hη2 : η^2 = u / 64 := by
      dsimp [η]
      rw [div_pow, Real.sq_sqrt (le_of_lt hu)]
      norm_num
    obtain ⟨C, hC⟩ := bound η hη
    have hd : Tendsto (fun x => C / β x) F (𝓝 0) := by
      simpa [div_eq_mul_inv] using tendsto_const_nhds.mul (tendsto_inv_atTop_zero.comp hβ)
    have hev : ∀ᶠ x in F, C / β x < u / 2 :=
      (tendsto_order.1 hd).2 (u/2) (by linarith)
    filter_upwards [hC, hev] with x hx hy
    rw [hη2] at hx
    linarith

/-- D=5, g=1, a_n=1/(n+3): the Wilson coefficient is a_n/h. -/
noncomputable def beta5 (n : ℕ) (h : ℝ) : ℝ := ((n : ℝ) + 3)⁻¹ * h⁻¹

theorem beta5_fixed_h (h : ℝ) : Tendsto (fun n => beta5 n h) atTop (𝓝 0) := by
  have hn : Tendsto (fun n : ℕ => (n : ℝ) + 3) atTop atTop :=
    tendsto_atTop_mono (fun n => by simp) tendsto_natCast_atTop_atTop
  have hi := tendsto_inv_atTop_zero.comp hn
  simpa [beta5] using hi.mul_const h⁻¹

theorem beta5_fixed_n (n : ℕ) : Tendsto (beta5 n) (𝓝[>] 0) atTop := by
  have hp : 0 < ((n : ℝ) + 3)⁻¹ := by positivity
  exact tendsto_inv_nhdsGT_zero.const_mul_atTop hp

/-- At fixed h the mesh limit is Haar; at fixed mesh h→0 is classical.
The two bounds are the substantive finite-torus estimates supplied externally. -/
theorem iterated_endpoints (M : ℕ → ℝ → ℝ)
    (hstrong : ∀ n h, 0 < h → |M n h - 1| ≤ Real.exp (16 * beta5 n h) - 1)
    (hn : ∀ n h, 0 < h → 0 ≤ M n h)
    (hweak : ∀ η > 0, ∃ C : ℝ, ∀ n h, 0 < h → M n h ≤ 8 * η^2 + C / beta5 n h) :
    (∀ h : ℝ, 0 < h → Tendsto (fun n => M n h) atTop (𝓝 1)) ∧
    (∀ n : ℕ, Tendsto (M n) (𝓝[>] 0) (𝓝 0)) := by
  constructor
  · intro h hh
    apply strong_endpoint atTop (fun n => beta5 n h) (fun n => M n h) 16 (beta5_fixed_h h)
    exact Filter.Eventually.of_forall (fun n => hstrong n h hh)
  · intro n
    apply weak_endpoint (𝓝[>] 0) (beta5 n) (M n) (beta5_fixed_n n)
    · filter_upwards [self_mem_nhdsWithin] with h hh
      exact hn n h hh
    · intro η hη
      obtain ⟨C, hC⟩ := hweak η hη
      refine ⟨C, ?_⟩
      filter_upwards [self_mem_nhdsWithin] with h hh
      exact hC n h hh

/-- Single-link comparison on any probability space, not an assumption about Haar. -/
theorem normalized_weight_bound {X : Type*} [MeasurableSpace X]
    (μ : Measure X) [IsProbabilityMeasure μ] (V f : X → ℝ) (β B : ℝ)
    (hβ : 0 < β) (hV : ∀ x, 0 ≤ V x ∧ V x ≤ B)
    (hf : ∀ x, |f x| ≤ 1) (hzero : ∫ x, f x ∂μ = 0)
    (hfint : Integrable f μ)
    (hwint : Integrable (fun x => Real.exp (-β * V x)) μ)
    (hfwint : Integrable (fun x => f x * Real.exp (-β * V x)) μ) :
    |(∫ x, f x * Real.exp (-β * V x) ∂μ) /
      (∫ x, Real.exp (-β * V x) ∂μ)| ≤ Real.exp (β * B) - 1 := by
  let w : X → ℝ := fun x => Real.exp (-β * V x)
  let Z : ℝ := ∫ x, w x ∂μ
  let N : ℝ := ∫ x, f x * w x ∂μ
  have hwlow : ∀ x, Real.exp (-β * B) ≤ w x := by
    intro x
    apply Real.exp_le_exp.mpr
    nlinarith [(hV x).2]
  have hwup : ∀ x, w x ≤ 1 := by
    intro x
    have : -β * V x ≤ 0 := by nlinarith [(hV x).1]
    simpa [w] using Real.exp_le_exp.mpr this
  have hz : Real.exp (-β * B) ≤ Z := by
    have h := integral_mono (integrable_const (Real.exp (-β * B))) hwint hwlow
    simpa [Z, w] using h
  have hzpos : 0 < Z := lt_of_lt_of_le (Real.exp_pos _) hz
  have hdiff : Integrable (fun x => f x * w x - f x) μ := hfwint.sub hfint
  have hpos : Integrable (fun x => 1 - w x) μ := (integrable_const 1).sub hwint
  have hpoint : ∀ x, |f x * w x - f x| ≤ 1 - w x := by
    intro x
    have h1 := (abs_le.mp (hf x)).1
    have h2 := (abs_le.mp (hf x)).2
    have hw := hwup x
    apply abs_le.mpr
    constructor <;> nlinarith
  have hup := integral_mono hdiff hpos (fun x => (abs_le.mp (hpoint x)).2)
  have hlo := integral_mono hdiff.neg hpos (fun x => by
    have h := (abs_le.mp (hpoint x)).1
    change -(f x * w x - f x) ≤ 1 - w x
    linarith)
  have hint : (∫ x, f x * w x - f x ∂μ) = N := by
    rw [integral_sub hfwint hfint, hzero, sub_zero]
  have hint2 : (∫ x, 1 - w x ∂μ) = 1 - Z := by
    rw [integral_sub (integrable_const 1) hwint]
    simp [Z, w]
  have habs : |N| ≤ 1 - Z := by
    apply abs_le.mpr
    rw [hint, hint2] at hup
    change (∫ x, -(f x * w x - f x) ∂μ) ≤ _ at hlo
    rw [integral_neg, hint, hint2] at hlo
    constructor <;> linarith
  have hexp : Real.exp (-β * B) * Real.exp (β * B) = 1 := by
    rw [← Real.exp_add]
    simp
  rw [abs_div, abs_of_pos hzpos]
  have hc : |N| / Z ≤ (1 - Z) / Z := div_le_div_of_nonneg_right habs (le_of_lt hzpos)
  apply le_trans hc
  apply (div_le_iff₀ hzpos).2
  nlinarith [mul_nonneg (sub_nonneg.mpr hz) (le_of_lt (Real.exp_pos (β * B)))]

/-- Two simultaneous paths a=t², h=t and a=t², h=t⁴ in D=5, g=1. -/
theorem joint_paths (M : ℝ → ℝ → ℝ)
    (hs : ∀ a h, 0 < a → 0 < h → |M a h - 1| ≤ Real.exp (16 * (a / h)) - 1)
    (hn : ∀ a h, 0 < a → 0 < h → 0 ≤ M a h)
    (hw : ∀ η > 0, ∃ C : ℝ, ∀ a h, 0 < a → 0 < h →
      M a h ≤ 8 * η^2 + C / (a / h)) :
    Tendsto (fun t => M (t^2) t) (𝓝[>] 0) (𝓝 1) ∧
    Tendsto (fun t => M (t^2) (t^4)) (𝓝[>] 0) (𝓝 0) := by
  have ht : Tendsto (fun t : ℝ => t) (𝓝[>] 0) (𝓝 0) := tendsto_id.mono_left inf_le_left
  constructor
  · apply strong_endpoint (𝓝[>] 0) (fun t : ℝ => t) (fun t => M (t^2) t) 16 ht
    filter_upwards [self_mem_nhdsWithin] with t htpos
    have heq : t^2 / t = t := by field_simp
    have hx := hs (t^2) t (pow_pos htpos _) htpos
    rw [heq] at hx
    exact hx
  · have hinv : Tendsto (fun t : ℝ => t⁻¹ * t⁻¹) (𝓝[>] 0) atTop :=
      tendsto_inv_nhdsGT_zero.atTop_mul_atTop₀ tendsto_inv_nhdsGT_zero
    apply weak_endpoint (𝓝[>] 0) (fun t : ℝ => t⁻¹ * t⁻¹) (fun t => M (t^2) (t^4)) hinv
    · filter_upwards [self_mem_nhdsWithin] with t htpos
      exact hn _ _ (pow_pos htpos _) (pow_pos htpos _)
    · intro η hη
      obtain ⟨C, hC⟩ := hw η hη
      refine ⟨C, ?_⟩
      filter_upwards [self_mem_nhdsWithin] with t htpos
      have heq : t^2 / t^4 = t⁻¹ * t⁻¹ := by field_simp
      have hx := hC (t^2) (t^4) (pow_pos htpos _) (pow_pos htpos _)
      rw [heq] at hx
      exact hx

#print axioms joint_paths
#print axioms normalized_weight_bound
#print axioms beta5_fixed_h
#print axioms beta5_fixed_n
#print axioms iterated_endpoints
#print axioms strong_endpoint
#print axioms weak_endpoint
end HigherDimension
