import YM.Massive.Target.Tower
import Mathlib.Analysis.SpecialFunctions.Log.Basic
open Filter YM.Massive
open scoped Topology
namespace Tenfold

theorem path_running_any_lambda (C : Sequence) (β ε Λ : ℝ)
    (hp : C.Path β ε) (hΛ : 0 < Λ) :
    Tendsto (fun i => (C.A i).β (C.N i) /
      Real.log (((C.S.spacing (C.N i))⁻¹) / Λ)) atTop (𝓝 betaSlope) := by
  let X : ℕ → ℝ := fun i => Real.log ((C.S.spacing (C.N i))⁻¹)
  have hx : Tendsto X atTop atTop :=
    Real.tendsto_log_atTop.comp (tendsto_inv_nhdsGT_zero.comp hp.physical)
  have horig : Tendsto (fun i => (C.A i).β (C.N i) / X i) atTop (𝓝 betaSlope) := by
    apply Metric.tendsto_nhds.mpr
    intro d hd
    have h := hp.runs.2 (d/2) (half_pos hd)
    have hn := hp.uv.tendsto_atTop
    filter_upwards [hn.eventually h] with i hi
    rw [Real.dist_eq]
    exact lt_of_le_of_lt (hi i le_rfl) (half_lt_self hd)
  have hinv : Tendsto (fun i => (X i)⁻¹) atTop (𝓝 (0:ℝ)) := hx.inv_tendsto_atTop
  have hden : Tendsto (fun i => 1 - Real.log Λ / X i) atTop (𝓝 (1:ℝ)) := by
    have h : Tendsto (fun i => Real.log Λ * (X i)⁻¹) atTop (𝓝 (0:ℝ)) := by
      simpa using (tendsto_const_nhds.mul hinv : Tendsto (fun i => Real.log Λ * (X i)⁻¹) atTop (𝓝 (Real.log Λ * 0)))
    simpa [div_eq_mul_inv] using (tendsto_const_nhds.sub h : Tendsto (fun i => 1 - Real.log Λ * (X i)⁻¹) atTop (𝓝 ((1:ℝ) - 0)))
  have hquot := horig.div hden (by norm_num : (1:ℝ) ≠ 0)
  have hevent : ∀ᶠ i in atTop, X i ≠ 0 := by
    filter_upwards [hx.eventually_gt_atTop 0] with i hi
    exact ne_of_gt hi
  have heq : ∀ᶠ i in atTop,
      (C.A i).β (C.N i) / Real.log (((C.S.spacing (C.N i))⁻¹) / Λ) =
      ((C.A i).β (C.N i) / X i) / (1 - Real.log Λ / X i) := by
    filter_upwards [hevent] with i hi
    have hn : ((C.S.spacing (C.N i))⁻¹) ≠ 0 := by
      intro hzero
      change Real.log ((C.S.spacing (C.N i))⁻¹) ≠ 0 at hi
      rw [hzero, Real.log_zero] at hi
      exact hi rfl
    rw [Real.log_div hn (ne_of_gt hΛ)]
    change _ / (X i - Real.log Λ) = _
    field_simp
  have heq' := heq.mono (fun _ h => h.symm)
  apply Filter.Tendsto.congr' heq'
  convert hquot using 1
  · funext i
    rfl
  · simp
end Tenfold
#print axioms Tenfold.path_running_any_lambda
