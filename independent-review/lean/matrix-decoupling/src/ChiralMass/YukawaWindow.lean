import ChiralMass.UVBounds
import YM.CF.Continuum.Late
import Mathlib
set_option autoImplicit false
noncomputable section
namespace ChiralMass.YukawaWindow
open Filter ChiralMass.UVBounds
open scoped Topology

def upPower (N : ℕ) : ℝ := (108/5) / UVBounds.gauge N
def downPower (N : ℕ) : ℝ := 18 / UVBounds.gauge N

theorem up_threshold (N : ℕ) (lo : 1 ≤ N) (hi : N ≤ 13) :
    (2 ≤ upPower N) ↔ 6 ≤ N := by
  interval_cases N <;> norm_num [upPower,UVBounds.gauge]

theorem down_threshold (N : ℕ) (lo : 1 ≤ N) (hi : N ≤ 13) :
    (2 ≤ downPower N) ↔ 7 ≤ N := by
  interval_cases N <;> norm_num [downPower,UVBounds.gauge]

theorem quartic_intersection (N : ℕ) (lo : 1 ≤ N) (hi : N ≤ 13) :
    (2 ≤ upPower N ∧ 2 ≤ downPower N ∧ 0 < UVBounds.gauge N ∧
      ∃ r : ℝ, 0 < r ∧ reducedQuartic N r 0 0 = 0) ↔ N=12 ∨ N=13 := by
  rw [← zero_yukawa_window N]
  constructor
  · rintro ⟨_,_,h⟩
    exact h
  · intro h
    have h12 : 12 ≤ N := by
      have hx := (zero_yukawa_window N).mp h
      omega
    exact ⟨(up_threshold N lo hi).2 (by omega), (down_threshold N lo hi).2 (by omega),h⟩

/-- The squared logarithmic factor is subpower. -/
theorem loglog_subpower : Tendsto (fun x : ℝ => (Real.log (Real.log x))^2 / Real.log x) atTop (𝓝 0) := by
  have h := (isLittleO_log_rpow_rpow_atTop (2:ℝ) (show (0:ℝ)<1 by norm_num)).tendsto_div_nhds_zero
  simp only [Real.rpow_one,Real.rpow_two] at h
  exact h.comp Real.tendsto_log_atTop


/-- Normalized SIZE ratio for g=x^(-1/2), up to a fixed nonzero
constant: g^p / (g*x^(-1/2)*exp((log log x)^2)). -/
def modelRatio (p x : ℝ) : ℝ :=
  Real.exp ((1-p/2)*Real.log x - (Real.log (Real.log x))^2)

theorem ratio_at_or_above_two (p : ℝ) (hp : 2 ≤ p) :
    Tendsto (modelRatio p) atTop (𝓝 0) := by
  have hlog := Real.tendsto_log_atTop
  have hll := Real.tendsto_log_atTop.comp hlog
  have hsquare : Tendsto (fun x : ℝ => (Real.log (Real.log x))^2) atTop atTop := by
    simpa [pow_two] using hll.atTop_mul_atTop₀ hll
  have hneg := tendsto_neg_atTop_atBot.comp hsquare
  apply Real.tendsto_exp_atBot.comp
  apply tendsto_atBot_mono' _ _ hneg
  filter_upwards [hlog.eventually_ge_atTop 0] with x hx
  change (1-p/2)*Real.log x - (Real.log (Real.log x))^2 ≤ -(Real.log (Real.log x))^2
  have h : (1-p/2)*Real.log x ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (by linarith) hx
  linarith

theorem ratio_below_two (p : ℝ) (hp : p < 2) :
    Tendsto (modelRatio p) atTop atTop := by
  let c : ℝ := 1-p/2
  have hc : 0 < c := by dsimp [c]; linarith
  have hlog := Real.tendsto_log_atTop
  have hhalf := hlog.const_mul_atTop (show 0 < c/2 by positivity)
  have hratio := loglog_subpower
  have hr := hratio.eventually (Iio_mem_nhds (show (0:ℝ) < c/2 by positivity))
  have he : Tendsto (fun x : ℝ => c*Real.log x - (Real.log (Real.log x))^2) atTop atTop := by
    apply tendsto_atTop_mono' _ _ hhalf
    filter_upwards [hlog.eventually_gt_atTop 0,hr] with x hx hrx
    have hbound := (div_lt_iff₀ hx).mp hrx
    nlinarith
  exact Real.tendsto_exp_atTop.comp he

#print axioms ratio_at_or_above_two
#print axioms ratio_below_two
#print axioms up_threshold
#print axioms down_threshold
#print axioms quartic_intersection
#print axioms loglog_subpower
end ChiralMass.YukawaWindow
