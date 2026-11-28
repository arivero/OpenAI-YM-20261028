import HeavyQuark.Weight
open Filter MeasureTheory Set
open scoped Topology BigOperators
noncomputable section
namespace HeavyQuark
variable {I : Type*} {X : I → Type*} [∀ i, TopologicalSpace (X i)] [∀ i, CompactSpace (X i)]
variable {ι : I → Type*} {F : Type*} [∀ i, Fintype (ι i)] [∀ i, DecidableEq (ι i)] [Fintype F]

theorem common_inverse_mass (A : ∀ i, X i → Matrix (ι i) (ι i) ℂ)
    (hA : ∀ i, Continuous (A i)) (B : I → ℝ) (hB : ∀ i, 1 ≤ B i)
    (size : I → ℕ) (c : F → ℝ) :
    ∃ η : I → ℝ, ∀ i, 0 < η i ∧ η i ≤ 1 / ((size i : ℝ) + 1) ∧
      ∀ x : X i, ‖weight (A i) (fun f => ((η i * c f : ℝ) : ℂ)) x - 1‖ ≤
        1 / (((size i : ℝ) + 2) * B i) := by
  have choose_one (i : I) : ∃ η : ℝ, 0 < η ∧ η ≤ 1 / ((size i : ℝ) + 1) ∧
      ∀ x : X i, ‖weight (A i) (fun f => ((η * c f : ℝ) : ℂ)) x - 1‖ ≤
        1 / (((size i : ℝ) + 2) * B i) := by
    have hb : 0 < B i := lt_of_lt_of_le (by norm_num) (hB i)
    have he : 0 < 1 / (((size i : ℝ) + 2) * B i) := by positivity
    have hc : Continuous (fun t : ℝ => fun f : F => ((t * c f : ℝ) : ℂ)) := by
      apply continuous_pi
      intro f
      exact Complex.continuous_ofReal.comp (continuous_id.mul continuous_const)
    have ht : Tendsto (fun t : ℝ => fun f : F => ((t * c f : ℝ) : ℂ)) (𝓝 0) (𝓝 0) := by
      have hz : (fun f : F => ((0 * c f : ℝ) : ℂ)) = (0 : F → ℂ) := by
        funext f
        simp
      rw [← hz]
      exact hc.tendsto 0
    have hn := ht.eventually (weight_uniform (A i) (hA i) he)
    obtain ⟨d,hd,hball⟩ := Metric.mem_nhds_iff.mp hn
    let a := min (d / 2) (1 / ((size i : ℝ) + 1))
    have ha : 0 < a := by dsimp [a]; positivity
    refine ⟨a, ha, min_le_right _ _, ?_⟩
    intro x
    have hlt : a < d := by
      have h1 : a ≤ d/2 := min_le_left _ _
      linarith
    have hm : a ∈ Metric.ball (0:ℝ) d := by simpa [Metric.mem_ball, Real.dist_eq, abs_of_pos ha] using hlt
    exact le_of_lt (hball hm x)
  choose η hη using choose_one
  exact ⟨η,hη⟩

section Quantitative
variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y]
    [OpensMeasurableSpace Y] (μ : Measure Y) [IsProbabilityMeasure μ]

theorem normalized_reweight_bound (w obs : Y → ℂ) (hw : Continuous w)
    (ho : Continuous obs) (δ K : ℝ) (hδ : 0 ≤ δ) (hδhalf : δ ≤ 1/2)
    (hK : 0 ≤ K) (hbound : ∀ x, ‖w x - 1‖ ≤ δ)
    (hobs : ∀ x, ‖obs x‖ ≤ K) :
    (∫ x, w x ∂μ) ≠ 0 ∧
    ‖(∫ x, w x * obs x ∂μ) / (∫ x, w x ∂μ) - (∫ x, obs x ∂μ)‖ ≤ 4 * δ * K := by
  let D : ℂ := ∫ x, w x ∂μ
  let J : ℂ := ∫ x, obs x ∂μ
  let I : ℂ := ∫ x, w x * obs x ∂μ
  have iw : Integrable w μ := hw.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have io : Integrable obs μ := ho.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have iwo : Integrable (fun x => w x * obs x) μ := (hw.mul ho).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hd : ‖D - 1‖ ≤ δ := by
    have h := norm_integral_le_of_norm_le_const (μ := μ) (f := fun x => w x - 1) (C := δ)
      (Filter.Eventually.of_forall hbound)
    rw [integral_sub iw (integrable_const _)] at h
    simpa [D] using h
  have hj : ‖J‖ ≤ K := by
    have h := norm_integral_le_of_norm_le_const (μ := μ) (f := obs) (C := K)
      (Filter.Eventually.of_forall hobs)
    simpa [J] using h
  have hi : ‖I - J‖ ≤ δ * K := by
    have hh : ∀ᵐ x ∂μ, ‖w x * obs x - obs x‖ ≤ δ * K := by
      filter_upwards with x
      have h : w x * obs x - obs x = (w x - 1) * obs x := by ring
      rw [h, norm_mul]
      exact mul_le_mul (hbound x) (hobs x) (norm_nonneg _) hδ
    have h := norm_integral_le_of_norm_le_const (μ := μ) hh
    rw [integral_sub iwo io] at h
    simpa [I,J] using h
  have hdlo : 1 / 2 ≤ ‖D‖ := by
    have h := norm_sub_norm_le (1:ℂ) D
    rw [norm_one, norm_sub_rev] at h
    linarith
  have hD : D ≠ 0 := by
    intro hz
    norm_num [hz] at hdlo
  have hnum : ‖I - D * J‖ ≤ 2 * δ * K := by
    have h := norm_add_le (I - J) ((1-D)*J)
    have he : I - J + (1-D)*J = I-D*J := by ring
    rw [he, norm_mul, show ‖1-D‖ = ‖D-1‖ from norm_sub_rev _ _] at h
    nlinarith [mul_le_mul_of_nonneg_right hd (norm_nonneg J), mul_le_mul_of_nonneg_left hj hδ]
  refine ⟨hD, ?_⟩
  change ‖I / D - J‖ ≤ _
  rw [show I / D - J = (I - D * J) / D by field_simp, norm_div]
  apply (div_le_iff₀ (lt_of_lt_of_le (by norm_num) hdlo)).2
  nlinarith [mul_nonneg hδ hK]
end Quantitative
#print axioms common_inverse_mass
#print axioms normalized_reweight_bound
end HeavyQuark
