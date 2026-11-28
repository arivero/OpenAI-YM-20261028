import YM.CF.Reflect.Regular
import Mathlib

/-! A countable family of finite-regulator partitions admits simultaneous
normalization arbitrarily close to prescribed cutoff-dependent couplings.
Real perturbations preserve symmetry and the flavor ratios along each ray. -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.CommonParameters
open Set Filter
open scoped Topology

theorem common_shift {I : Type*} [Countable I]
    (z : I → ℂ → ℂ) (hol : ∀ i, Differentiable ℂ (z i))
    (base : ∀ i, z i 0 ≠ 0) (center slope : I → ℝ) (nonzero : ∀ i, slope i ≠ 0)
    {a b : ℝ} (hab : a<b) :
    ∃ t : ℝ, a<t ∧ t<b ∧ ∀ i, z i (center i + slope i*t : ℝ) ≠ 0 := by
  let f (i : I) (t : ℝ) : ℂ := z i ((center i + slope i*t : ℝ):ℂ)
  have analytic (i : I) : AnalyticOnNhd ℝ (f i) univ := by
    intro x _
    have h : AnalyticAt ℂ (z i) ((center i + slope i*x : ℝ):ℂ) :=
      (hol i).analyticAt _
    have g : AnalyticAt ℝ (fun t : ℝ => center i + slope i*t) x :=
      analyticAt_const.add (analyticAt_const.mul analyticAt_id)
    have re : AnalyticAt ℝ (z i ∘ Complex.ofReal) (center i+slope i*x) :=
      h.restrictScalars.comp (Complex.ofRealCLM.analyticAt _)
    exact re.comp (f:=fun t : ℝ => center i + slope i*t) (x:=x) g
  have point (i : I) : ∃ t : ℝ, f i t ≠ 0 := by
    refine ⟨-center i / slope i,?_⟩
    have he : center i + slope i * (-center i / slope i) = 0 := by field_simp [nonzero i]; ring
    simpa only [f,he,Complex.ofReal_zero] using base i
  choose q hq using point
  have dense' (i : I) : Dense {t : ℝ | f i t ≠ 0} := by
    rw [dense_iff_inter_open]
    intro S ho hn
    by_contra h
    obtain ⟨x,hx⟩ := hn
    have he : f i =ᶠ[𝓝 x] 0 := by
      filter_upwards [ho.mem_nhds hx] with t ht
      change f i t = 0
      by_contra hh
      exact h ⟨t,ht,hh⟩
    have eq := (analytic i).eq_of_eventuallyEq (g:=fun _ => 0) analyticOnNhd_const he
    exact hq i (congrFun eq (q i))
  have op (i : I) : IsOpen {t : ℝ | f i t ≠ 0} :=
    isOpen_ne_fun (continuousOn_univ.mp (analytic i).continuousOn) continuous_const
  obtain ⟨t,ht,hs⟩ := (dense_iInter_of_isOpen op dense').inter_open_nonempty
    (Ioo a b) isOpen_Ioo (nonempty_Ioo.mpr hab)
  exact ⟨t,ht.1,ht.2,mem_iInter.mp hs⟩

/-- One common t works even when the permitted relative errors shrink
arbitrarily quickly with cutoff. A zero coupling or a degeneracy is preserved
when the whole vector of physical parameters is multiplied by this factor. -/
theorem positive_relative_shifts {I : Type*} [Countable I]
    (z : I → ℂ → ℂ) (hol : ∀ i, Differentiable ℂ (z i))
    (base : ∀ i, z i 0 ≠ 0) (δ : I → ℝ) (pos : ∀ i, 0<δ i) :
    ∃ t : ℝ, 0<t ∧ t<1 ∧ ∀ i,
      1 < 1+δ i*t ∧ (1+δ i*t) < 1+δ i ∧ z i (1+δ i*t : ℝ) ≠ 0 := by
  obtain ⟨t,h0,h1,h⟩ := common_shift z hol base (fun _ => 1) δ
    (fun i => (pos i).ne') (by norm_num : (0:ℝ)<1)
  exact ⟨t,h0,h1,fun i => ⟨lt_add_of_pos_right 1 (mul_pos (pos i) h0),
    add_lt_add_right (mul_lt_of_lt_one_right (pos i) h1) 1, h i⟩⟩

end ChiralMass.CommonParameters
#print axioms ChiralMass.CommonParameters.common_shift
#print axioms ChiralMass.CommonParameters.positive_relative_shifts
