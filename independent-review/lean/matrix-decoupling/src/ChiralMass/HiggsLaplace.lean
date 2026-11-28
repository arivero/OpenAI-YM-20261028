import Mathlib

/-! Holomorphy of an unnormalized scalar hopping integral with a complex
source coefficient. The integrable majorants may depend on the finite box. -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.HiggsLaplace
open Filter MeasureTheory Complex
open scoped Topology

variable {X : Type*} [MeasurableSpace X] (μ : Measure X)
def factor (v w : X → ℝ) (z : ℂ) (x : X) : ℂ :=
  Complex.exp (-(v x:ℂ) - z*(w x:ℂ))
def term (v w : X → ℝ) (b : X → ℂ) (z : ℂ) : ℂ :=
  ∫ x, b x * factor v w z x ∂μ

def major (v w : X → ℝ) (b : X → ℂ) (R : ℝ) (x : X) : ℝ :=
  ‖b x‖ * (1 + |w x|) * Real.exp (-v x + R*|w x|)

omit [MeasurableSpace X] in
private theorem factor_bound (v w : X → ℝ) (x : X) {z : ℂ} {R : ℝ} (h : ‖z‖ ≤ R) :
    ‖factor v w z x‖ ≤ Real.exp (-v x+R*|w x|) := by
  rw [factor, Complex.norm_exp]
  apply Real.exp_le_exp.mpr
  simp only [Complex.sub_re, Complex.neg_re, Complex.ofReal_re, Complex.mul_re,
    Complex.ofReal_im,mul_zero,sub_zero]
  have ha : -(z.re*w x) ≤ ‖z‖ * |w x| :=
    (neg_le_abs _).trans <| by
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_right (Complex.abs_re_le_norm _) (abs_nonneg _)
  linarith only [ha,mul_le_mul_of_nonneg_right h (abs_nonneg (w x))]

theorem integrable_at (v w : X → ℝ) (b : X → ℂ) (hv : Measurable v) (hw : Measurable w)
    (hb : AEStronglyMeasurable b μ) (z : ℂ)
    (hi : Integrable (major v w b ‖z‖) μ) : Integrable (fun x => b x * factor v w z x) μ := by
  have fm : Measurable (factor v w z) := by unfold factor; fun_prop
  apply hi.mono' (hb.mul fm.aestronglyMeasurable)
  filter_upwards with x
  change ‖b x * factor v w z x‖ ≤ _
  rw [norm_mul]
  calc
    _ ≤ ‖b x‖ * Real.exp (-v x + ‖z‖*|w x|) :=
      mul_le_mul_of_nonneg_left (factor_bound v w x le_rfl) (norm_nonneg _)
    _ ≤ _ := by
      unfold major
      apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
      nlinarith only [mul_nonneg (norm_nonneg (b x)) (abs_nonneg (w x))]

theorem entire (v w : X → ℝ) (b : X → ℂ) (hv : Measurable v) (hw : Measurable w)
    (hb : AEStronglyMeasurable b μ) (hint : ∀ R : ℝ, 0≤R → Integrable (major v w b R) μ) :
    Differentiable ℂ (term μ v w b) := by
  intro z
  let R := ‖z‖ + 1
  have hR : 0 ≤ R := by unfold R; positivity
  have fm (p : ℂ) : Measurable (factor v w p) := by unfold factor; fun_prop
  have am (p : ℂ) : AEStronglyMeasurable (fun x => b x * factor v w p x) μ :=
    hb.mul (fm p).aestronglyMeasurable
  have le1 (x : X) {p : ℂ} (hp : ‖p‖ ≤ R) :
      ‖b x * factor v w p x‖ ≤ ‖b x‖ * Real.exp (-v x + R * |w x|) := by
    rw [norm_mul]
    exact mul_le_mul_of_nonneg_left (factor_bound v w x hp) (norm_nonneg _)
  have hi : Integrable (fun x => b x * factor v w z x) μ := by
    apply (hint R hR).mono' (am z)
    filter_upwards with x
    apply (le1 x (by unfold R; linarith : ‖z‖≤R)).trans
    unfold major
    apply mul_le_mul_of_nonneg_right _ (Real.exp_pos _).le
    nlinarith only [mul_nonneg (norm_nonneg (b x)) (abs_nonneg (w x))]
  let deriv (p : ℂ) (x : X) := -(w x:ℂ) * (b x * factor v w p x)
  have dm (p : ℂ) : AEStronglyMeasurable (deriv p) μ :=
    ((Complex.measurable_ofReal.comp hw).neg).aestronglyMeasurable.mul (am p)
  have hd (p : ℂ) (x : X) : HasDerivAt (fun t => b x * factor v w t x) (deriv p x) p := by
    unfold deriv factor
    have h := (((hasDerivAt_const p (-(v x:ℂ))).sub
      ((hasDerivAt_id p).mul_const (w x:ℂ))).cexp).const_mul (b x)
    change HasDerivAt (fun t : ℂ => b x * Complex.exp (-(v x:ℂ)-t*(w x:ℂ)))
      (b x * (Complex.exp (-(v x:ℂ)-p*(w x:ℂ)) * (0-1*(w x:ℂ)))) p at h
    rw [show -(w x:ℂ) * (b x * Complex.exp (-(v x:ℂ)-p*(w x:ℂ))) =
      b x * (Complex.exp (-(v x:ℂ)-p*(w x:ℂ)) * (0-1*(w x:ℂ))) by ring]
    exact h
  have hh : ∀ᵐ x ∂μ, ∀ p ∈ Metric.ball z 1, ‖deriv p x‖ ≤ major v w b R x := by
    filter_upwards with x p hp
    have hn : ‖p‖≤R := by
      have e := norm_le_insert' p z
      have d : ‖p-z‖<1 := by simpa only [Metric.mem_ball,dist_eq_norm] using hp
      unfold R
      linarith only [e,d]
    unfold deriv major
    rw [norm_mul,norm_neg,Complex.norm_real,Real.norm_eq_abs]
    apply (mul_le_mul_of_nonneg_left (le1 x hn) (abs_nonneg _)).trans
    calc
      _ = (‖b x‖*|w x|)*Real.exp (-v x + R*|w x|) := by ring
      _ ≤ _ := by gcongr; linarith
  exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le (Metric.ball_mem_nhds z one_pos)
    (Eventually.of_forall am) hi (dm z) hh (hint R hR) (Eventually.of_forall fun x p _ => hd p x)).2.differentiableAt

end ChiralMass.HiggsLaplace
#print axioms ChiralMass.HiggsLaplace.entire
