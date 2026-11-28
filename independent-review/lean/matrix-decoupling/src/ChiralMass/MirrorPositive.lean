import ChiralMass.MirrorResolvent
set_option autoImplicit false
noncomputable section
namespace ChiralMass.MirrorResolvent
open YM YM.CF YM.CF.Lat
open scoped Matrix Matrix.Norms.L2Operator Topology
attribute [local instance] YM.CF.opCStarAlgebra
variable {n : Type*} [Fintype n] [DecidableEq n] [Nonempty n]

theorem frame_det_positive (W : WilsonFrame n) (h : Safe W.H) (a m : ℝ)
    (ha : 0 < a) (hm : 0 < m) (ham : a*m ≤ 2) :
    0 < ((dirac (frameUnit W h) a m).det).re := by
  let M := 2/a
  have hM : 0 < M := by dsimp [M]; positivity
  have hmM : m ≤ M := (le_div_iff₀ ha).2 (by simpa [mul_comm] using ham)
  let f : ℝ → ℝ := fun t => ((dirac (frameUnit W h) a t).det).re
  have hf : Continuous f := by unfold f dirac; fun_prop
  have htop : f M > 0 := by
    have he : dirac (frameUnit W h) a M = (2/a : ℝ) • (1 : Op n) := by
      unfold dirac M
      rw [show 2 / a / 2 = a⁻¹ by field_simp]
      module
    dsimp [f]
    rw [he]
    have hs : ((2/a : ℝ) • (1 : Op n)) = (((2/a : ℝ) : ℂ) • (1 : Op n)) := by ext i j; simp
    rw [hs, Matrix.det_smul, Matrix.det_one]
    simp only [mul_one, ← Complex.ofReal_pow, Complex.ofReal_re]
    positivity
  have hne (t : ℝ) (ht : t ∈ Set.Icc m M) : f t ≠ 0 := by
    have htpos : 0 < t := lt_of_lt_of_le hm ht.1
    have hta : a*t ≤ 2 := by
      have h := mul_le_mul_of_nonneg_left ht.2 ha.le
      dsimp [M] at h
      have he : a * (2/a) = 2 := by field_simp
      linarith
    have hi := invertible (frameUnit W h) a t ha htpos hta
    have hd : (dirac (frameUnit W h) a t).det ≠ 0 := ((Matrix.isUnit_iff_isUnit_det _).mp hi).ne_zero
    have hr := frame_det_real W h a t
    intro he
    apply hd
    apply Complex.ext
    · exact he
    · have hh := congrArg Complex.im hr
      simp only [Complex.star_def, Complex.conj_im] at hh
      change (dirac (frameUnit W h) a t).det.im = 0
      linarith
  by_contra! hneg
  have hz : (0 : ℝ) ∈ Set.Icc (f m) (f M) := ⟨hneg, htop.le⟩
  obtain ⟨t, ht, hz⟩ := intermediate_value_Icc hmM hf.continuousOn hz
  exact hne t ht hz

#print axioms frame_det_positive
end ChiralMass.MirrorResolvent
