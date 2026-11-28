import YM.Massive.Reference.Prototype
import YM.Massive.Spire.Prospect

set_option autoImplicit false

noncomputable section
namespace Tenfold

open YM
open Filter
open scoped Topology
open YM.QCD.Acre.Rails.Reference (positiveAnswer)
open YM.QCD.Acre.Stratum.Spire.Client (fallback)

/-- Coupling dependence of the actual level-zero reference mass, with its
coupling-independent amplitude separated out. -/
def kernelMassShape (θ β : ℝ) : ℝ :=
  β⁻¹ * Vac.Numbers.P β / (Vac.Numbers.P β ^ θ)^2

theorem betaF_fallback (L : Lattice.Side) (β : ℝ) :
    Pressure.betaF QCD.su (fallback L β) L = β := by
  unfold Pressure.betaF fallback
  ring

/-- Exact identity for the center used in the massive-QCD witness. -/
theorem headScale (O : RG.Patch) (κ θ β : ℝ) :
    positiveAnswer O (fallback O.L β) κ θ =
      (κ / (8 * (O.L.val : ℝ))) * kernelMassShape θ β := by
  change κ * QCD.Jets.Touch.chip O.L (fallback O.L β) /
        (2 * QCD.Jets.Touch.fan O.L θ (fallback O.L β))^2 / (O.L.val : ℝ) * (1 / 2) = _
  simp only [QCD.Jets.Touch.chip, QCD.Jets.Touch.fan, QCD.Jets.Touch.pra,
    Push.AbsoluteSums.Delay.fineMonitor, betaF_fallback, kernelMassShape]
  ring

theorem headAmplitude_pos (O : RG.Patch) {κ : ℝ} (hκ : 0 < κ) :
    0 < κ / (8 * (O.L.val : ℝ)) := by
  have hL : 0 < (O.L.val : ℝ) := by exact_mod_cast O.L.pos
  positivity

theorem kernelMassShape_pos (θ : ℝ) {β : ℝ} (hβ : 0 < β) :
    0 < kernelMassShape θ β := by
  have hP : 0 < Vac.Numbers.P β := Real.exp_pos _
  exact div_pos (mul_pos (inv_pos.mpr hβ) hP)
    (sq_pos_of_pos (Real.rpow_pos_of_pos hP θ))

theorem log_kernelMassShape (θ : ℝ) {β : ℝ} (hβ : 0 < β) :
    Real.log (kernelMassShape θ β) =
      -Real.log β + (1 - 2 * θ) * (Real.log (Real.log β))^2 := by
  have hP : 0 < Vac.Numbers.P β := Real.exp_pos _
  unfold kernelMassShape
  rw [Real.log_div (mul_ne_zero (inv_ne_zero hβ.ne') hP.ne')
        (pow_ne_zero _ (Real.rpow_pos_of_pos hP θ).ne'),
      Real.log_mul (inv_ne_zero hβ.ne') hP.ne', Real.log_inv, Real.log_pow,
      Real.log_rpow hP]
  simp only [Vac.Numbers.P, Real.log_exp, Nat.cast_ofNat]
  ring

/-- With the proof's exponent fixed before β, the reference mass is β^(-1+o(1)). -/
theorem kernelMassShape_log_slope (θ : ℝ) :
    Tendsto (fun β : ℝ => Real.log (kernelMassShape θ β) / Real.log β)
      atTop (𝓝 (-1 : ℝ)) := by
  have h : Tendsto (fun β : ℝ =>
      (-1 : ℝ) + (1-2*θ) * (Real.log (Real.log β))^2 / Real.log β)
      atTop (𝓝 (-1 : ℝ)) := by
    simpa using (Vac.Numbers.monitor (1-2*θ)).const_add (-1 : ℝ)
  apply h.congr'
  filter_upwards [eventually_gt_atTop (1 : ℝ)] with β hβ
  rw [log_kernelMassShape θ (by linarith : 0 < β), add_div, neg_div,
    div_self (Real.log_pos hβ).ne']

theorem kernelMassShape_tendsto_zero (θ : ℝ) :
    Tendsto (kernelMassShape θ) atTop (𝓝 0) := by
  have hlog : Tendsto (fun β : ℝ => Real.log (kernelMassShape θ β)) atTop atBot := by
    apply ((kernelMassShape_log_slope θ).neg_mul_atTop (by norm_num) Real.tendsto_log_atTop).congr'
    filter_upwards [eventually_gt_atTop (1 : ℝ)] with β hβ
    exact div_mul_cancel₀ _ (Real.log_pos hβ).ne'
  apply (Real.tendsto_exp_atBot.comp hlog).congr'
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with β hβ
  exact Real.exp_log (kernelMassShape_pos θ hβ)

private theorem shape_log_div_beta (θ : ℝ) :
    Tendsto (fun β : ℝ => Real.log (kernelMassShape θ β) / β) atTop (𝓝 0) := by
  have hlog : Tendsto (fun β : ℝ => Real.log β / β) atTop (𝓝 0) :=
    Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero
  have h : Tendsto (fun β : ℝ =>
      (Real.log (kernelMassShape θ β) / Real.log β) * (Real.log β / β)) atTop (𝓝 0) := by
    simpa using (kernelMassShape_log_slope θ).mul hlog
  apply h.congr'
  filter_upwards [eventually_gt_atTop (1 : ℝ)] with β hβ
  field_simp [(Real.log_pos hβ).ne', (zero_lt_one.trans hβ).ne']

/-- The proxy here is defined explicitly; no matching to a physical Λ is a premise or conclusion. -/
theorem kernelMassShape_proxy_log_slope (θ : ℝ) {B : ℝ} (hB : 0 < B) :
    Tendsto (fun β : ℝ =>
      Real.log (kernelMassShape θ β / Real.exp (-β / B)) / β) atTop (𝓝 (1 / B)) := by
  have h : Tendsto (fun β : ℝ => Real.log (kernelMassShape θ β) / β + 1 / B)
      atTop (𝓝 (1 / B)) := by
    simpa using (shape_log_div_beta θ).add_const (1 / B)
  apply h.congr'
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with β hβ
  rw [Real.log_div (kernelMassShape_pos θ hβ).ne' (Real.exp_pos _).ne', Real.log_exp]
  field_simp [hβ.ne', hB.ne']
  ring

theorem kernelMassShape_dominates_proxy (θ : ℝ) {A B H : ℝ}
    (hA : 0 < A) (hB : 0 < B) (hH : 0 < H) :
    ∀ᶠ β : ℝ in atTop, H * Real.exp (-β / B) < A * kernelMassShape θ β := by
  have hlog : Tendsto (fun β : ℝ => Real.log (kernelMassShape θ β / Real.exp (-β / B)))
      atTop atTop := by
    apply ((kernelMassShape_proxy_log_slope θ hB).pos_mul_atTop (one_div_pos.mpr hB)
      (tendsto_id : Tendsto (fun β : ℝ => β) atTop atTop)).congr'
    filter_upwards [eventually_gt_atTop (0 : ℝ)] with β hβ
    exact div_mul_cancel₀ _ hβ.ne'
  filter_upwards [hlog.eventually_gt_atTop (Real.log (H / A)), eventually_gt_atTop (0 : ℝ)]
    with β h hβ
  have hratio := (Real.log_lt_log_iff (div_pos hH hA)
    (div_pos (kernelMassShape_pos θ hβ) (Real.exp_pos _))).mp h
  simpa only [mul_comm (kernelMassShape θ β) A] using
    (div_lt_div_iff₀ hA (Real.exp_pos _)).mp hratio

end Tenfold

#print axioms Tenfold.headScale
#print axioms Tenfold.kernelMassShape_log_slope
#print axioms Tenfold.kernelMassShape_tendsto_zero
#print axioms Tenfold.kernelMassShape_dominates_proxy
