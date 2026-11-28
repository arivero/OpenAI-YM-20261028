import ChiralMass.HiggsField

/-! An integrable growth bound for every fixed homogeneous Fock coefficient
as a function of the fluctuating, unbounded scalar field. -/
set_option autoImplicit false
set_option maxHeartbeats 300000
noncomputable section
namespace ChiralMass.HiggsCoefficients
open YM YM.Lattice YM.CF YM.CF.Lat ChiralMass.HiggsField Set Metric

variable {l : Side}
theorem norm_field_bound (h : Field l) : ‖h‖ ≤ 1 + normSum h := by
  apply (pi_norm_le_iff_of_nonneg (by linarith only [normSum_nonneg h])).2
  intro x
  have h1 : ‖h x‖^2 ≤ normSum h := Finset.single_le_sum (f:=fun y => ‖h y‖^2)
    (fun _ _ => sq_nonneg _) (Finset.mem_univ x)
  nlinarith only [h1,sq_nonneg (‖h x‖-1/2)]

theorem exponential_bound (f : Field l → ℂ) (hf : Continuous f) (d : ℕ)
    (hom : ∀ (r : ℝ) (h : Field l), f (r • h) = (r:ℂ)^d * f h) :
    ∃ C : ℝ, 0 ≤ C ∧ ∀ h, ‖f h‖ ≤ C * Real.exp ((d:ℝ)*normSum h) := by
  obtain ⟨B,hB⟩ := (isCompact_closedBall (0:Field l) 1).exists_bound_of_continuousOn hf.continuousOn
  have h0 : 0≤B := (norm_nonneg (f 0)).trans (hB 0 (by simp))
  refine ⟨B*2^d,by positivity,?_⟩
  intro h
  let s := 1+‖h‖
  have hs : 0<s := by dsimp [s]; positivity
  have hy : s⁻¹ • h ∈ closedBall (0:Field l) 1 := by
    rw [mem_closedBall, dist_zero_right, norm_smul, Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hs),
      inv_mul_le_iff₀ hs, mul_one]
    dsimp [s]; linarith
  have b := hB _ hy
  have hh : f h = (s:ℂ)^d * f (s⁻¹ • h) := by
    rw [← hom, smul_smul, mul_inv_cancel₀ hs.ne', one_smul]
  have hs' : s ≤ 2 * Real.exp (normSum h) := by
    dsimp [s]
    linarith only [norm_field_bound h,Real.add_one_le_exp (normSum h),normSum_nonneg h]
  calc
    ‖f h‖ = s^d * ‖f (s⁻¹ • h)‖ := by
      conv_lhs => rw [hh]
      rw [norm_mul,norm_pow,Complex.norm_real,Real.norm_of_nonneg hs.le]
    _ ≤ (2 * Real.exp (normSum h))^d * B :=
      mul_le_mul (pow_le_pow_left₀ hs.le hs' d) b (norm_nonneg _) (by positivity)
    _ = B*2^d * Real.exp ((d:ℝ) * normSum h) := by rw [mul_pow,Real.exp_nat_mul]; ring
end ChiralMass.HiggsCoefficients
#print axioms ChiralMass.HiggsCoefficients.exponential_bound
