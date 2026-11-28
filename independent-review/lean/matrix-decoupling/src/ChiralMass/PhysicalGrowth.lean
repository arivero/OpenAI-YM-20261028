import ChiralMass.PhysicalScale
set_option autoImplicit false
set_option maxHeartbeats 3000000
set_option linter.unusedSimpArgs false
noncomputable section
namespace ChiralMass.PhysicalYukawa
open YM YM.CF YM.CF.SU YM.CF.Lat YM.CF.Fock
open scoped Matrix Kronecker BigOperators Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra
theorem creation_growth {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ H : YM.Lattice.Site N → Pair.V,
      ‖createInsertion Yu Yd H‖ ≤ C * ‖H‖ := by
  let X := YM.Lattice.Site N → Pair.V
  let f : X → FC (Model N) := createInsertion Yu Yd
  have hc : Continuous f := creation_continuous Yu Yd
  have compact : IsCompact (Metric.closedBall (0 : X) 1) := isCompact_closedBall _ _
  obtain ⟨M,hM⟩ := (compact.image hc.norm).bddAbove
  let C := max M 0
  refine ⟨C, le_max_right _ _, ?_⟩
  intro H
  by_cases hz : H = 0
  · subst H
    have hzero := create_rsmul (N:=N) Yu Yd (0 : X) 0
    simp only [Complex.ofReal_zero, zero_smul] at hzero
    change createInsertion Yu Yd (0 : X) = 0 at hzero
    change ‖f 0‖ ≤ C * ‖(0 : X)‖
    change ‖createInsertion Yu Yd (0 : X)‖ ≤ _
    rw [hzero, norm_zero, norm_zero, mul_zero]
  · have hn : 0 < ‖H‖ := norm_pos_iff.mpr hz
    let h : X := ‖H‖⁻¹ • H
    have hball : h ∈ Metric.closedBall (0 : X) 1 := by
      rw [Metric.mem_closedBall, dist_zero_right]
      simp [h, norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr hn.le), hn.ne']
    have hm : ‖f h‖ ≤ C := (hM ⟨h,hball,rfl⟩).trans (le_max_left _ _)
    have hs : f h = ((‖H‖⁻¹ : ℝ) : ℂ) • f H := by
      change createInsertion Yu Yd (‖H‖⁻¹ • H) = _
      have he : (‖H‖⁻¹ • H : X) = fun x => ((‖H‖⁻¹ : ℝ) : ℂ) • H x := by
        funext x i
        simp [Pi.smul_apply, RCLike.real_smul_eq_coe_smul]
      rw [he]
      exact create_rsmul (N:=N) Yu Yd H (‖H‖⁻¹)
    rw [hs, norm_smul, Complex.norm_real, Real.norm_of_nonneg (inv_nonneg.mpr hn.le)] at hm
    exact (div_le_iff₀ hn).mp (by simpa [div_eq_inv_mul] using hm)


theorem removal_growth {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ H : YM.Lattice.Site N → Pair.V,
      ‖removeInsertion Yu Yd H‖ ≤ C * ‖H‖ := by
  let X := YM.Lattice.Site N → Pair.V
  let f : X → FC (Model N) := removeInsertion Yu Yd
  have hc : Continuous f := removal_continuous Yu Yd
  have compact : IsCompact (Metric.closedBall (0 : X) 1) := isCompact_closedBall _ _
  obtain ⟨M,hM⟩ := (compact.image hc.norm).bddAbove
  let C := max M 0
  refine ⟨C, le_max_right _ _, ?_⟩
  intro H
  by_cases hz : H = 0
  · subst H
    have hzero := remove_rsmul (N:=N) Yu Yd (0 : X) 0
    simp only [Complex.ofReal_zero, zero_smul] at hzero
    change removeInsertion Yu Yd (0 : X) = 0 at hzero
    change ‖f 0‖ ≤ C * ‖(0 : X)‖
    change ‖removeInsertion Yu Yd (0 : X)‖ ≤ _
    rw [hzero, norm_zero, norm_zero, mul_zero]
  · have hn : 0 < ‖H‖ := norm_pos_iff.mpr hz
    let h : X := ‖H‖⁻¹ • H
    have hball : h ∈ Metric.closedBall (0 : X) 1 := by
      rw [Metric.mem_closedBall, dist_zero_right]
      simp [h, norm_smul, Real.norm_eq_abs, abs_of_nonneg (inv_nonneg.mpr hn.le), hn.ne']
    have hm : ‖f h‖ ≤ C := (hM ⟨h,hball,rfl⟩).trans (le_max_left _ _)
    have hs : f h = ((‖H‖⁻¹ : ℝ) : ℂ) • f H := by
      change removeInsertion Yu Yd (‖H‖⁻¹ • H) = _
      have he : (‖H‖⁻¹ • H : X) = fun x => ((‖H‖⁻¹ : ℝ) : ℂ) • H x := by
        funext x i
        simp [Pi.smul_apply, RCLike.real_smul_eq_coe_smul]
      rw [he]
      exact remove_rsmul (N:=N) Yu Yd H (‖H‖⁻¹)
    rw [hs, norm_smul, Complex.norm_real, Real.norm_of_nonneg (inv_nonneg.mpr hn.le)] at hm
    exact (div_le_iff₀ hn).mp (by simpa [div_eq_inv_mul] using hm)


theorem source_background_growth {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ (H : YM.Lattice.Site N → Pair.V) (z w : ℂ),
      ‖bivariateSource Yu Yd H z w‖ ≤
        (∑ k ∈ Finset.range (Fintype.card (Model N) + 1), (‖z‖^k / (k.factorial : ℝ)) * (C * ‖H‖)^k) *
        (∑ k ∈ Finset.range (Fintype.card (Model N) + 1), (‖w‖^k / (k.factorial : ℝ)) * (C * ‖H‖)^k) := by
  obtain ⟨C,hC,hbound⟩ := creation_growth (N:=N) Yu Yd
  obtain ⟨D,hD,hremove⟩ := removal_growth (N:=N) Yu Yd
  let K := max C D
  refine ⟨K, le_trans hC (le_max_left _ _), ?_⟩
  intro H z w
  have hK : 0 ≤ K := le_trans hC (le_max_left _ _)
  have hc : ‖createInsertion Yu Yd H‖ ≤ K * ‖H‖ :=
    (hbound H).trans (mul_le_mul_of_nonneg_right (le_max_left _ _) (norm_nonneg _))
  have hd : ‖removeInsertion Yu Yd H‖ ≤ K * ‖H‖ :=
    (hremove H).trans (mul_le_mul_of_nonneg_right (le_max_right _ _) (norm_nonneg _))
  apply (bivariateSource_bound Yu Yd H z w).trans
  have bound (v : ℂ) (A : FC (Model N)) (ha : ‖A‖ ≤ K * ‖H‖) :
      (∑ k ∈ Finset.range (Fintype.card (Model N) + 1), (‖v‖^k / (k.factorial : ℝ)) * ‖A‖^k) ≤
      (∑ k ∈ Finset.range (Fintype.card (Model N) + 1), (‖v‖^k / (k.factorial : ℝ)) * (K * ‖H‖)^k) := by
    apply Finset.sum_le_sum
    intro k hk
    apply mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) ha k)
    positivity
  apply mul_le_mul (bound z _ hc) (bound w _ hd)
  · apply Finset.sum_nonneg; intro k hk; positivity
  · apply Finset.sum_nonneg; intro k hk; positivity

#print axioms source_background_growth
#print axioms creation_growth
end ChiralMass.PhysicalYukawa
