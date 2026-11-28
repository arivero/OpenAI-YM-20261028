import ChiralMass.MirrorResolvent
set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
noncomputable section
namespace ChiralMass.MirrorResolvent
open YM YM.CF
open scoped Matrix Matrix.Norms.L2Operator BigOperators
attribute [local instance] YM.CF.opCStarAlgebra
variable {n f : Type*} [Fintype n] [DecidableEq n] [Nonempty n] [Fintype f] [DecidableEq f]

def multi (V : f → UNI n) (a : ℝ) (m : f → ℝ) : Op (n × f) :=
  Matrix.blockDiagonal fun j => dirac (V j) a (m j)

def slice (x : Ket (n × f)) (j : f) : Ket n := WithLp.toLp 2 (fun i => x.ofLp (i,j))

theorem slice_act (V : f → UNI n) (a : ℝ) (m : f → ℝ) (x : Ket (n × f)) (j : f) :
    slice (acts (multi V a m) x) j = acts (dirac (V j) a (m j)) (slice x j) := by
  apply PiLp.ext
  intro i
  simp [slice, act_at, Matrix.mulVec, dotProduct, multi, Fintype.sum_prod_type, Matrix.blockDiagonal_apply]

theorem norm_slices (x : Ket (n × f)) : ‖x‖^2 = ∑ j : f, ‖slice x j‖^2 := by
  rw [EuclideanSpace.norm_sq_eq]
  simp_rw [EuclideanSpace.norm_sq_eq]
  rw [Fintype.sum_prod_type, Finset.sum_comm]
  rfl

theorem multi_lower (V : f → UNI n) (a m0 : ℝ) (m : f → ℝ)
    (ha : 0 < a) (hm0 : 0 < m0) (hm : ∀ j, m0 ≤ m j) (ham : ∀ j, a*m j ≤ 2)
    (x : Ket (n × f)) : m0 * ‖x‖ ≤ ‖acts (multi V a m) x‖ := by
  have each (j : f) : m0 * ‖slice x j‖ ≤ ‖slice (acts (multi V a m) x) j‖ := by
    rw [slice_act]
    exact (mul_le_mul_of_nonneg_right (hm j) (norm_nonneg _)).trans
      (lower (V j) a (m j) ha (lt_of_lt_of_le hm0 (hm j)) (ham j) _)
  have hs : m0^2 * ∑ j : f, ‖slice x j‖^2 ≤ ∑ j : f, ‖slice (acts (multi V a m) x) j‖^2 := by
    rw [Finset.mul_sum]
    apply Finset.sum_le_sum
    intro j hj
    have he := sq_le_sq₀ (mul_nonneg hm0.le (norm_nonneg _)) (norm_nonneg _) |>.mpr (each j)
    nlinarith
  rw [← norm_slices, ← norm_slices] at hs
  nlinarith [sq_nonneg (m0 * ‖x‖ + ‖acts (multi V a m) x‖), norm_nonneg x, norm_nonneg (acts (multi V a m) x)]

theorem multi_invertible (V : f → UNI n) (a m0 : ℝ) (m : f → ℝ)
    (ha : 0 < a) (hm0 : 0 < m0) (hm : ∀ j, m0 ≤ m j) (ham : ∀ j, a*m j ≤ 2) :
    IsUnit (multi V a m) := by
  apply Matrix.mulVec_injective_iff_isUnit.mp
  intro u v huv
  let x : Ket (n × f) := WithLp.toLp 2 (u-v)
  have hx : acts (multi V a m) x = 0 := by
    apply PiLp.ext
    intro i
    change ((multi V a m) *ᵥ (u-v)) i = 0
    simp only [Matrix.mulVec_sub, Pi.sub_apply, huv, sub_self, Pi.zero_apply]
  have h := multi_lower V a m0 m ha hm0 hm ham x
  rw [hx, norm_zero] at h
  have hz : x = 0 := norm_eq_zero.mp (by nlinarith [norm_nonneg x])
  have he : u-v = 0 := by
    have h := congrArg (fun z : Ket (n × f) => z.ofLp) hz
    exact h
  exact sub_eq_zero.mp he

theorem multi_inverse_bound (V : f → UNI n) (a m0 : ℝ) (m : f → ℝ)
    (ha : 0 < a) (hm0 : 0 < m0) (hm : ∀ j, m0 ≤ m j) (ham : ∀ j, a*m j ≤ 2) :
    ‖(multi V a m)⁻¹‖ ≤ m0⁻¹ := by
  let A := multi V a m
  have hA : IsUnit A := multi_invertible V a m0 m ha hm0 hm ham
  have hdet : IsUnit A.det := (Matrix.isUnit_iff_isUnit_det A).mp hA
  rw [← Matrix.l2_opNorm_toEuclideanCLM]
  apply ContinuousLinearMap.opNorm_le_bound _ (inv_nonneg.mpr hm0.le)
  intro x
  have h := multi_lower V a m0 m ha hm0 hm ham (acts A⁻¹ x)
  change m0 * ‖acts A⁻¹ x‖ ≤ ‖acts A (acts A⁻¹ x)‖ at h
  rw [← act_mul, Matrix.mul_nonsing_inv A hdet, act_one] at h
  change ‖acts A⁻¹ x‖ ≤ m0⁻¹ * ‖x‖
  rw [mul_comm, ← div_eq_mul_inv]
  exact (le_div_iff₀ hm0).mpr (by simpa [mul_comm] using h)

theorem multi_rotated_inverse_bound [Nonempty f] (U : UNI (n × f)) (V : f → UNI n) (a m0 : ℝ) (m : f → ℝ)
    (ha : 0 < a) (hm0 : 0 < m0) (hm : ∀ j, m0 ≤ m j) (ham : ∀ j, a*m j ≤ 2) :
    ‖(U.val * multi V a m * star U.val)⁻¹‖ ≤ m0⁻¹ := by
  rw [Matrix.mul_inv_rev, Matrix.mul_inv_rev]
  have hnormU : ‖U.val‖ = 1 := CStarRing.norm_of_mem_unitary U.property
  have hnormS : ‖star U.val‖ = 1 := by rw [norm_star, hnormU]
  have hiU : U.val⁻¹ = star U.val := Matrix.inv_eq_left_inv U.property.1
  have hiS : (star U.val)⁻¹ = U.val := Matrix.inv_eq_left_inv U.property.2
  rw [hiU,hiS, ← Matrix.mul_assoc]
  calc
    ‖U.val * (multi V a m)⁻¹ * star U.val‖ ≤ ‖U.val * (multi V a m)⁻¹‖ * ‖star U.val‖ := norm_mul_le _ _
    _ ≤ (‖U.val‖ * ‖(multi V a m)⁻¹‖) * ‖star U.val‖ := mul_le_mul_of_nonneg_right (norm_mul_le _ _) (norm_nonneg _)
    _ = ‖(multi V a m)⁻¹‖ := by rw [hnormU, hnormS, one_mul, mul_one]
    _ ≤ m0⁻¹ := multi_inverse_bound V a m0 m ha hm0 hm ham

#print axioms multi_rotated_inverse_bound
#print axioms multi_inverse_bound
#print axioms multi_lower
end ChiralMass.MirrorResolvent
