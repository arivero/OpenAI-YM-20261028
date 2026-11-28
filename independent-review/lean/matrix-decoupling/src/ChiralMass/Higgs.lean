import Mathlib
import HeavyQuark.Weight
open scoped BigOperators Topology
open Filter Matrix
noncomputable section
namespace ChiralMass

abbrev Color := Fin 5
abbrev Gen (n : ℕ) := Fin n

/-- The epsilon-five alternating contraction, evaluated on five columns. -/
def epsilon5 (v : Matrix Color Color ℂ) : ℂ := Matrix.det v

theorem epsilon5_gauge_invariant (g v : Matrix Color Color ℂ) (hg : g.det = 1) :
    epsilon5 (g * v) = epsilon5 v := by
  simp [epsilon5, Matrix.det_mul, hg]

/-- Arbitrary flavor coefficients preserve the epsilon-five invariance. -/
theorem epsilon5_flavor_sum {n : ℕ} (g : Matrix Color Color ℂ) (hg : g.det = 1)
    (y : Gen n → Gen n → ℂ) (v : Gen n → Gen n → Matrix Color Color ℂ) :
    (∑ i, ∑ j, y i j * epsilon5 (g * v i j)) =
      ∑ i, ∑ j, y i j * epsilon5 (v i j) := by
  simp [epsilon5_gauge_invariant g _ hg]

/-- The invariant antifundamental/fundamental pairing, with the inverse
transformation displayed explicitly. -/
theorem dual_gauge_invariant (g gi : Matrix Color Color ℂ) (h : gi * g = 1)
    (v : Matrix (Fin 1) Color ℂ) (φ : Matrix Color (Fin 1) ℂ) :
    (v * gi) * (g * φ) = v * φ := by
  calc
    (v * gi) * (g * φ) = v * ((gi * g) * φ) := by simp only [Matrix.mul_assoc]
    _ = v * φ := by rw [h, Matrix.one_mul]

/-- The same pairing allows arbitrary down-type flavor tensors. -/
theorem dual_flavor_sum {n : ℕ} (g gi : Matrix Color Color ℂ) (h : gi * g = 1)
    (y : Gen n → Gen n → ℂ) (v : Gen n → Matrix (Fin 1) Color ℂ)
    (φ : Gen n → Matrix Color (Fin 1) ℂ) :
    (∑ i, ∑ j, y i j * (((v i * gi) * (g * φ j)) 0 0)) =
      ∑ i, ∑ j, y i j * ((v i * φ j) 0 0) := by
  simp [dual_gauge_invariant g gi h]

/-- Any finite complex regulator weight with nonzero unperturbed partition
sum has a nonzero branch for a finite complex Yukawa perturbation. -/
def partition {S : Type*} [Fintype S] (w action : S → ℂ) (t : ℂ) : ℂ :=
  ∑ x, w x * Complex.exp (-(t * action x))

theorem partition_nonzero_branch {S : Type*} [Fintype S] (w action : S → ℂ)
    (hZ : (∑ x, w x) ≠ 0) : ∀ᶠ t in 𝓝 (0 : ℂ), partition w action t ≠ 0 := by
  have hc : Continuous (partition w action) := by
    unfold partition
    apply continuous_finsetSum
    intro x hx
    fun_prop
  have hz : partition w action 0 = ∑ x, w x := by simp [partition]
  exact hc.continuousAt.tendsto.eventually_ne (by rw [hz]; exact hZ)


section CompactBranch
open MeasureTheory
variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [MeasurableSpace X]
    [OpensMeasurableSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

def compactPartition (w action : X → ℂ) (t : ℂ) : ℂ :=
  ∫ x, w x * Complex.exp (-(t * action x)) ∂μ

theorem compact_partition_limit (w action : X → ℂ) (hw : Continuous w)
    (ha : Continuous action) :
    Tendsto (compactPartition μ w action) (𝓝 0) (𝓝 (∫ x, w x ∂μ)) := by
  let e : ℂ → X → ℂ := fun t x => Complex.exp (-(t * action x))
  have hec : Continuous (fun q : ℂ × X => e q.1 q.2) := by
    dsimp [e]
    fun_prop
  have hzero : ∀ x, e 0 x = 1 := by intro x; simp [e]
  have hunif := HeavyQuark.uniform_near_one e 0 hec hzero (by norm_num : (0:ℝ)<1)
  have hbound : ∀ᶠ t in 𝓝 (0:ℂ), ∀ᵐ x ∂μ, ‖w x * e t x‖ ≤ 2 * ‖w x‖ := by
    filter_upwards [hunif] with t ht
    filter_upwards with x
    have he2 : ‖e t x‖ ≤ 2 := by
      have hh := norm_add_le (e t x - 1) (1:ℂ)
      simp only [sub_add_cancel, norm_one] at hh
      linarith [ht x]
    rw [norm_mul]
    nlinarith [norm_nonneg (w x)]
  have hint : Integrable (fun x => 2 * ‖w x‖) μ := by
    have h : Continuous (fun x => 2 * ‖w x‖) := continuous_const.mul hw.norm
    exact h.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hmeas : ∀ᶠ t in 𝓝 (0:ℂ), AEStronglyMeasurable (fun x => w x * e t x) μ := by
    apply Filter.Eventually.of_forall
    intro t
    have h : Continuous (fun x => w x * e t x) := by
      apply hw.mul
      exact hec.comp (continuous_const.prodMk continuous_id)
    exact h.aestronglyMeasurable
  have hpoint : ∀ᵐ x ∂μ, Tendsto (fun t => w x * e t x) (𝓝 0) (𝓝 (w x)) := by
    filter_upwards with x
    have hc : Continuous (fun t => e t x) := hec.comp (continuous_id.prodMk continuous_const)
    have ht := hc.tendsto 0
    simpa [hzero x] using tendsto_const_nhds.mul ht (a := w x)
  exact tendsto_integral_filter_of_dominated_convergence (fun x => 2 * ‖w x‖) hmeas hbound hint hpoint

theorem compact_nonzero_branch (w action : X → ℂ) (hw : Continuous w)
    (ha : Continuous action) (hZ : (∫ x, w x ∂μ) ≠ 0) :
    ∀ᶠ t in 𝓝 0, compactPartition μ w action t ≠ 0 :=
  (compact_partition_limit μ w action hw ha).eventually_ne hZ

theorem compact_normalized_limit (w action obs : X → ℂ) (hw : Continuous w)
    (ha : Continuous action) (ho : Continuous obs) (hZ : (∫ x, w x ∂μ) ≠ 0) :
    Tendsto (fun t : ℂ => (∫ x, w x * Complex.exp (-(t * action x)) * obs x ∂μ) /
      compactPartition μ w action t) (𝓝 0) (𝓝 ((∫ x, w x * obs x ∂μ) / (∫ x, w x ∂μ))) := by
  have hn := compact_partition_limit μ (fun x => w x * obs x) action (hw.mul ho) ha
  have hd := compact_partition_limit μ w action hw ha
  have h := hn.div hd hZ
  convert h using 1
  funext t
  unfold compactPartition
  congr 1
  apply MeasureTheory.integral_congr_ae
  filter_upwards with x
  ring
end CompactBranch
#print axioms compact_normalized_limit
#print axioms compact_nonzero_branch
#print axioms epsilon5_flavor_sum
#print axioms dual_flavor_sum
#print axioms partition_nonzero_branch
end ChiralMass
