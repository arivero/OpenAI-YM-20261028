import Mathlib
open Filter MeasureTheory Set
open scoped Topology BigOperators
noncomputable section
namespace HeavyQuark
variable {X P : Type*} [TopologicalSpace X] [CompactSpace X] [TopologicalSpace P]

/-- Compactness gives a bound uniform in all configurations. -/
theorem uniform_near_one (w : P → X → ℂ) (p₀ : P)
    (hw : Continuous (fun q : P × X => w q.1 q.2)) (hzero : ∀ x, w p₀ x = 1)
    {ε : ℝ} (hε : 0 < ε) : ∀ᶠ p in 𝓝 p₀, ∀ x, ‖w p x - 1‖ < ε := by
  let U : Set (P × X) := {q | ‖w q.1 q.2 - 1‖ < ε}
  have hU : IsOpen U := isOpen_lt (hw.sub continuous_const).norm continuous_const
  have hsub : ({p₀} : Set P) ×ˢ (univ : Set X) ⊆ U := by
    rintro ⟨p,x⟩ ⟨hp,_⟩
    simp only [mem_singleton_iff] at hp
    subst p
    simp [U, hzero x, hε]
  obtain ⟨u,v,hu,hv,hpu,hx,hprod⟩ := generalized_tube_lemma isCompact_singleton isCompact_univ hU hsub
  have hpn : p₀ ∈ u := hpu (mem_singleton p₀)
  filter_upwards [hu.mem_nhds hpn] with p hp x
  exact hprod (show (p,x) ∈ u ×ˢ v from ⟨hp,hx (mem_univ x)⟩)

variable {ι F : Type*} [Fintype ι] [DecidableEq ι] [Fintype F]

def weight (A : X → Matrix ι ι ℂ) (z : F → ℂ) (x : X) : ℂ :=
  ∏ f, Matrix.det (1 + z f • A x)

omit [CompactSpace X] in
theorem weight_continuous (A : X → Matrix ι ι ℂ) (hA : Continuous A) :
    Continuous (fun q : (F → ℂ) × X => weight A q.1 q.2) := by
  unfold weight
  apply continuous_finsetProd
  intro f hf
  apply Continuous.matrix_det
  exact continuous_const.add ((continuous_apply f).comp continuous_fst |>.smul (hA.comp continuous_snd))

omit [TopologicalSpace X] [CompactSpace X] in
theorem weight_zero (A : X → Matrix ι ι ℂ) (x : X) : weight A (0 : F → ℂ) x = 1 := by simp [weight]

theorem weight_uniform (A : X → Matrix ι ι ℂ) (hA : Continuous A)
    {ε : ℝ} (hε : 0 < ε) : ∀ᶠ z in 𝓝 (0 : F → ℂ), ∀ x, ‖weight A z x - 1‖ < ε :=
  uniform_near_one (weight A) 0 (weight_continuous A hA) (weight_zero A) hε

variable [MeasurableSpace X] [OpensMeasurableSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

theorem weighted_integral_limit (A : X → Matrix ι ι ℂ) (hA : Continuous A)
    (obs : X → ℂ) (hobs : Continuous obs)
    (z : ℕ → (F → ℂ)) (hz : Tendsto z atTop (𝓝 0)) :
    Tendsto (fun n => ∫ x, weight A (z n) x * obs x ∂μ) atTop (𝓝 (∫ x, obs x ∂μ)) := by
  have hw := hz.eventually (weight_uniform A hA (by norm_num : (0:ℝ) < 1))
  have hcont (n : ℕ) : Continuous (fun x => weight A (z n) x * obs x) := by
    have hwc : Continuous (fun x => weight A (z n) x) :=
      (weight_continuous A hA).comp (continuous_const.prodMk continuous_id)
    exact hwc.mul hobs
  have hbound : ∀ᶠ n in atTop, ∀ᵐ x ∂μ, ‖weight A (z n) x * obs x‖ ≤ 2 * ‖obs x‖ := by
    filter_upwards [hw] with n hn
    filter_upwards with x
    have hw2 : ‖weight A (z n) x‖ ≤ 2 := by
      have htri := norm_add_le (weight A (z n) x - 1) (1:ℂ)
      simp only [sub_add_cancel, norm_one] at htri
      linarith [hn x]
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_right hw2 (norm_nonneg _)
  have hint : Integrable (fun x => 2 * ‖obs x‖) μ := by
    have h : Continuous (fun x => 2 * ‖obs x‖) := continuous_const.mul hobs.norm
    exact h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hpoint : ∀ᵐ x ∂μ, Tendsto (fun n => weight A (z n) x * obs x) atTop (𝓝 (obs x)) := by
    filter_upwards with x
    have hc : Continuous (fun p : F → ℂ => weight A p x) :=
      (weight_continuous A hA).comp (continuous_id.prodMk continuous_const)
    have ht := hc.continuousAt.tendsto.comp hz
    simpa [weight_zero A] using ht.mul tendsto_const_nhds (b := obs x)
  exact tendsto_integral_filter_of_dominated_convergence (fun x => 2 * ‖obs x‖)
    (Filter.Eventually.of_forall fun n => (hcont n).aestronglyMeasurable) hbound hint hpoint

theorem normalized_integral_limit (A : X → Matrix ι ι ℂ) (hA : Continuous A)
    (obs : X → ℂ) (hobs : Continuous obs)
    (z : ℕ → (F → ℂ)) (hz : Tendsto z atTop (𝓝 0)) :
    (∀ᶠ n in atTop, (∫ x, weight A (z n) x ∂μ) ≠ 0) ∧
    Tendsto (fun n => (∫ x, weight A (z n) x * obs x ∂μ) /
      (∫ x, weight A (z n) x ∂μ)) atTop (𝓝 (∫ x, obs x ∂μ)) := by
  have hn := weighted_integral_limit μ A hA obs hobs z hz
  have hd : Tendsto (fun n => ∫ x, weight A (z n) x ∂μ) atTop (𝓝 (1:ℂ)) := by
    simpa using weighted_integral_limit μ A hA (fun _ => (1:ℂ)) continuous_const z hz
  refine ⟨hd.eventually_ne (by norm_num), ?_⟩
  convert hn.div hd (by norm_num : (1:ℂ) ≠ 0) using 1
  · funext n
    rfl
  · simp

#print axioms normalized_integral_limit
end HeavyQuark
