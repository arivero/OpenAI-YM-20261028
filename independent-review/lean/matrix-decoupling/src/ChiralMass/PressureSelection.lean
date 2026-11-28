import ChiralMass.PressureBounds

/-! A relative, fine-volume pressure lower bound on a common subsequence at
almost every fixed real Yukawa multiplier. Subsequence and rate may depend
on the multiplier; no absolute bound on the zero-Yukawa partition is used. -/
set_option autoImplicit false
set_option maxHeartbeats 600000
noncomputable section
namespace ChiralMass.Pressure
open MeasureTheory Filter Set Polynomial Complex
open scoped BigOperators Topology ENNReal

theorem ae_loss {B : ℝ} (hB : 1≤B) (P : ℕ → Polynomial ℂ) (V : ℕ → ℕ) (vpos : ∀ n,0<V n)
    (D : ℕ) (degree : ∀ n,(P n).natDegree ≤ D*V n) :
    ∀ᵐ (t : ℝ) ∂volume.restrict (Ioc (-B) B), ∃ K : ℕ, ∃ᶠ n : ℕ in atTop,
      loss B (P n).roots t ≤ K * (V n:ℝ) := by
  let μ : Measure ℝ := volume.restrict (Ioc (-B) B)
  let f (n : ℕ) (t : ℝ) := loss B (P n).roots t / V n
  let fe (n : ℕ) (t : ℝ) := ENNReal.ofReal (f n t)
  have fm (n) : Measurable (fe n) :=
    ENNReal.measurable_ofReal.comp ((loss_meas B (P n).roots).div_const _)
  have hbud : 0≤budget B := by
    unfold budget
    linarith only [hB,mul_nonneg (measureReal_nonneg : 0≤volume.real (Ioc (-B) B))
      (Real.log_nonneg (by norm_num : (1:ℝ)≤2))]
  have hn n : ∫⁻ t, fe n t ∂μ ≤ ENNReal.ofReal ((D:ℝ)*budget B) := by
    have h := loss_mean hB (P n).roots
    have hi : Integrable (f n) μ := h.1.div_const _
    have hg (t : ℝ) : 0≤f n t := div_nonneg (loss_nonneg hB _ _) (Nat.cast_nonneg _)
    change ∫⁻ t, ENNReal.ofReal (f n t) ∂μ ≤ _
    rw [← ofReal_integral_eq_lintegral_ofReal hi (Eventually.of_forall hg)]
    apply ENNReal.ofReal_le_ofReal
    unfold f
    rw [integral_div,div_le_iff₀ (by exact_mod_cast vpos n)]
    have hd : (((P n).roots.card:ℕ):ℝ) ≤ (D:ℝ)*(V n:ℝ) := by
      rw [← (IsAlgClosed.splits (P n)).natDegree_eq_card_roots]
      exact_mod_cast degree n
    have h' : ∫ t, loss B (P n).roots t ∂μ ≤ ((P n).roots.card:ℝ)*budget B := h.2
    linarith only [h',mul_le_mul_of_nonneg_right hd hbud]
  have hlim : ∫⁻ t, liminf (fun n => fe n t) atTop ∂μ ≤ ENNReal.ofReal ((D:ℝ)*budget B) :=
    (lintegral_liminf_le fm).trans (liminf_le_of_frequently_le' (Frequently.of_forall hn))
  have fin := ae_lt_top (Measurable.liminf fm) (ne_of_lt (hlim.trans_lt ENNReal.ofReal_lt_top))
  filter_upwards [fin] with t ht
  obtain ⟨K,hK⟩ := ENNReal.exists_nat_gt ht.ne
  refine ⟨K,?_⟩
  have freq : ∃ᶠ n : ℕ in atTop, fe n t < K := frequently_lt_of_liminf_lt (by isBoundedDefault) hK
  apply freq.mono
  intro n hn'
  have le : ENNReal.ofReal (f n t) ≤ ENNReal.ofReal (K:ℝ) := by simpa [fe] using hn'.le
  exact (div_le_iff₀ (by exact_mod_cast vpos n)).mp
    ((ENNReal.ofReal_le_ofReal_iff (Nat.cast_nonneg K)).mp le)

theorem relative_pressure {B : ℝ} (hB : 1≤B) (P : ℕ → Polynomial ℂ) (V : ℕ → ℕ)
    (vpos : ∀ n,0<V n) (D : ℕ) (degree : ∀ n,(P n).natDegree ≤ D*V n)
    (base : ∀ n,(P n).eval 0 ≠ 0) :
    ∀ᵐ (t : ℝ) ∂volume.restrict (Ioc (-B) B), (∀ n, (P n).eval (t:ℂ) ≠ 0) ∧
      ∃ (K : ℕ) (σ : ℕ → ℕ), StrictMono σ ∧ ∀ j,
      ‖(P (σ j)).eval 0‖ * Real.exp (-(K:ℝ)*V (σ j)) ≤ ‖(P (σ j)).eval (t:ℂ)‖ := by
  have avoid (n : ℕ) : ∀ᵐ t : ℝ, ∀ z∈(P n).roots,t≠z.re := by
    classical
    have hf := ((P n).roots.toFinset.finite_toSet.image Complex.re).measure_zero volume
    filter_upwards [compl_mem_ae_iff.mpr hf] with t ht z hz
    exact fun e => ht ⟨z,Multiset.mem_toFinset.mpr hz,e.symm⟩
  filter_upwards [ae_loss hB P V vpos D degree, ae_restrict_of_ae (ae_common P base),
    ae_restrict_of_ae (ae_all_iff.mpr avoid), ae_restrict_mem measurableSet_Ioc] with t freq nz skip inside
  obtain ⟨K,hK⟩ := freq
  obtain ⟨σ,hσ,good⟩ := extraction_of_frequently_atTop hK
  refine ⟨nz,K,σ,hσ,?_⟩
  intro j
  apply le_trans _ (evaluation_lower hB (abs_le.mpr ⟨inside.1.le,inside.2⟩) _ (skip (σ j)))
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  apply Real.exp_le_exp.mpr
  linarith only [good j]

open YM YM.CF YM.CF.Cube YM.Lattice YM.CF.RP ChiralMass.DynamicalYukawa in
/-- Actual normalized scalar hopping, followed by almost every fixed Yukawa
multiplier. Volume counts bare matter sites. -/
theorem physical_relative_pressure {B : ℝ} (hB : 1≤B) (rows : ℕ → Cut)
    (δ : ℕ → ℝ) (hδ : ∀ i, 0<δ i) :
    ∃ s : ℝ, 0 < s ∧ s < 1 ∧
    ∀ᵐ (t : ℝ) ∂volume.restrict (Ioc (-B) B),
      let Z (i : ℕ) (z : ℂ) := fixedReading (rows i) (emptyF (rows i).size (rows i).subdivision)
        ((1+δ i*s:ℝ):ℂ) z
      (∀ i, Z i (t:ℂ) ≠ 0) ∧ ∃ (K : ℕ) (σ : ℕ → ℕ), StrictMono σ ∧ ∀ j,
        ‖Z (σ j) 0‖ * Real.exp (-(K:ℝ)*Fintype.card (Site (CSide (rows (σ j)).size (rows (σ j)).subdivision))) ≤
          ‖Z (σ j) (t:ℂ)‖ := by
  obtain ⟨s,h0,h1,h⟩ := common_hopping_polynomials rows δ hδ
  refine ⟨s,h0,h1,?_⟩
  let V (i : ℕ) := Fintype.card (Site (CSide (rows i).size (rows i).subdivision))
  let P (i : ℕ) := yukawaPolynomial (rows i) (emptyF (rows i).size (rows i).subdivision)
    (((1+δ i*s):ℝ):ℂ)
  have sel := relative_pressure hB P V (fun _ => Fintype.card_pos) 360
    (fun i => (h i).2.1) (fun i => (h i).1)
  filter_upwards [sel] with t ht
  obtain ⟨hn,K,σ,hσ,hi⟩ := ht
  refine ⟨fun i => ?_,K,σ,hσ,fun j => ?_⟩
  · dsimp only
    rw [(h i).2.2]
    exact hn i
  · dsimp only
    simp only [(h (σ j)).2.2]
    exact hi j

end ChiralMass.Pressure
#print axioms ChiralMass.Pressure.relative_pressure

#print axioms ChiralMass.Pressure.physical_relative_pressure
