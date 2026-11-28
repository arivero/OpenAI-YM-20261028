import YM.CF.Lattice.Overlap
import YM.CF.Fock.Ket
set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option linter.unusedSimpArgs false
noncomputable section
namespace ChiralMass.MirrorResolvent
open YM YM.CF YM.CF.Lat
open scoped Matrix Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra
variable {n : Type*} [Fintype n] [DecidableEq n] [Nonempty n]

def dirac (V : UNI n) (a m : ℝ) : Op n :=
  (a⁻¹ : ℝ) • (1 + V.val) + (m/2 : ℝ) • (1 - V.val)

theorem lower (V : UNI n) (a m : ℝ) (ha : 0 < a) (hm : 0 < m) (ham : a*m ≤ 2)
    (x : Ket n) : m * ‖x‖ ≤ ‖acts (dirac V a m) x‖ := by
  have hcoef : 0 ≤ a⁻¹ - m/2 := by
    have : m ≤ 2 / a := (le_div_iff₀ ha).2 (by simpa [mul_comm] using ham)
    rw [show 2 / a = 2 * a⁻¹ by ring] at this
    linarith
  have hpos : 0 ≤ a⁻¹ + m/2 := by positivity
  have he : dirac V a m = (a⁻¹ + m/2 : ℝ) • (1 : Op n) + (a⁻¹ - m/2 : ℝ) • V.val := by
    unfold dirac
    module
  rw [he, act_add]
  have act_real (r : ℝ) (A : Op n) : acts (r • A) x = r • acts A x := by
    have ha : (r • A : Op n) = (r : ℂ) • A := by ext i j; simp [RCLike.real_smul_eq_coe_smul]
    have hx : (r • acts A x : Ket n) = (r : ℂ) • acts A x := by apply PiLp.ext; intro i; simp [RCLike.real_smul_eq_coe_smul]
    rw [ha, hx, act_smul]
  rw [act_real, act_real, act_one]
  have hu : ‖acts V.val x‖ = ‖x‖ := act_unit_norm V x
  have ht := norm_sub_le ((a⁻¹ + m/2 : ℝ) • x + (a⁻¹-m/2 : ℝ) • acts V.val x)
    ((a⁻¹-m/2 : ℝ) • acts V.val x)
  rw [add_sub_cancel_right, norm_smul, norm_smul, Real.norm_of_nonneg hpos,
    Real.norm_of_nonneg hcoef, hu] at ht
  nlinarith [norm_nonneg x]

theorem invertible (V : UNI n) (a m : ℝ) (ha : 0 < a) (hm : 0 < m) (ham : a*m ≤ 2) :
    IsUnit (dirac V a m) := by
  apply Matrix.mulVec_injective_iff_isUnit.mp
  intro u v huv
  let x : Ket n := WithLp.toLp 2 (u-v)
  have hx : acts (dirac V a m) x = 0 := by
    apply PiLp.ext
    intro i
    change ((dirac V a m) *ᵥ (u-v)) i = 0
    simp only [Matrix.mulVec_sub, Pi.sub_apply, huv, sub_self, Pi.zero_apply]
  have h := lower V a m ha hm ham x
  rw [hx, norm_zero] at h
  have hz : x = 0 := norm_eq_zero.mp (by nlinarith [norm_nonneg x])
  have he : u-v = 0 := by
    have h := congrArg (fun z : Ket n => z.ofLp) hz
    exact h
  exact sub_eq_zero.mp he

theorem inverse_bound (V : UNI n) (a m : ℝ) (ha : 0 < a) (hm : 0 < m) (ham : a*m ≤ 2) :
    ‖(dirac V a m)⁻¹‖ ≤ m⁻¹ := by
  let A := dirac V a m
  have hA : IsUnit A := invertible V a m ha hm ham
  have hdet : IsUnit A.det := (Matrix.isUnit_iff_isUnit_det A).mp hA
  rw [← Matrix.l2_opNorm_toEuclideanCLM]
  apply ContinuousLinearMap.opNorm_le_bound _ (inv_nonneg.mpr hm.le)
  intro x
  have h := lower V a m ha hm ham (acts A⁻¹ x)
  change m * ‖acts A⁻¹ x‖ ≤ ‖acts A (acts A⁻¹ x)‖ at h
  rw [← act_mul, Matrix.mul_nonsing_inv A hdet, act_one] at h
  change ‖acts A⁻¹ x‖ ≤ m⁻¹ * ‖x‖
  rw [mul_comm, ← div_eq_mul_inv]
  exact (le_div_iff₀ hm).mpr (by simpa [mul_comm] using h)

theorem rotated_lower (U V : UNI n) (a m : ℝ) (ha : 0 < a) (hm : 0 < m) (ham : a*m ≤ 2)
    (x : Ket n) :
    m * ‖x‖ ≤ ‖acts (U.val * dirac V a m * star U.val) x‖ := by
  let y := acts (star U.val) x
  have h := lower V a m ha hm ham y
  have hy : ‖y‖ = ‖x‖ := act_unit_norm (star U) x
  have he : acts (U.val * dirac V a m * star U.val) x = acts U.val (acts (dirac V a m) y) := by
    simp [act_mul, y]
  rw [hy] at h
  rw [he, act_unit_norm]
  exact h

theorem rotated_inverse_bound (U V : UNI n) (a m : ℝ) (ha : 0 < a) (hm : 0 < m) (ham : a*m ≤ 2) :
    ‖(U.val * dirac V a m * star U.val)⁻¹‖ ≤ m⁻¹ := by
  let A : Op n := dirac V a m
  change ‖(U.val * A * star U.val)⁻¹‖ ≤ _
  rw [Matrix.mul_inv_rev, Matrix.mul_inv_rev]
  have hnormU : ‖U.val‖ = 1 := CStarRing.norm_of_mem_unitary U.property
  have hnormS : ‖star U.val‖ = 1 := by rw [norm_star, hnormU]
  have hiU : U.val⁻¹ = star U.val := Matrix.inv_eq_left_inv U.property.1
  have hiS : (star U.val)⁻¹ = U.val := Matrix.inv_eq_left_inv U.property.2
  rw [hiU,hiS]
  rw [← Matrix.mul_assoc]
  calc
    ‖U.val * A⁻¹ * star U.val‖ ≤ ‖U.val * A⁻¹‖ * ‖star U.val‖ := norm_mul_le _ _
    _ ≤ (‖U.val‖ * ‖A⁻¹‖) * ‖star U.val‖ := mul_le_mul_of_nonneg_right (norm_mul_le _ _) (norm_nonneg _)
    _ = ‖A⁻¹‖ := by rw [hnormU, hnormS, one_mul, mul_one]
    _ ≤ m⁻¹ := inverse_bound V a m ha hm ham

def frameUnit (W : WilsonFrame n) (h : Safe W.H) : UNI n :=
  ⟨W.chir * polarity W.H, by
    have hc : W.chir ∈ unitary (Op n) := by
      constructor <;> rw [W.chirSA.star_eq, W.chirSq]
    have hp : polarity W.H ∈ unitary (Op n) := by
      constructor <;> rw [h.polar_star.star_eq, h.polar_square]
    exact (unitary (Op n)).mul_mem hc hp⟩

theorem frame_lower (W : WilsonFrame n) (h : Safe W.H) (a m : ℝ)
    (ha : 0 < a) (hm : 0 < m) (ham : a*m ≤ 2) (x : Ket n) :
    m * ‖x‖ ≤ ‖acts ((a⁻¹ : ℝ) • (1 + W.chir * polarity W.H) +
      (m/2 : ℝ) • (1 - W.chir * polarity W.H)) x‖ :=
  lower (frameUnit W h) a m ha hm ham x

theorem frame_gamma (W : WilsonFrame n) (h : Safe W.H) (a m : ℝ) :
    star (dirac (frameUnit W h) a m) = W.chir * dirac (frameUnit W h) a m * W.chir := by
  change star ((a⁻¹ : ℝ) • (1 + W.chir * polarity W.H) + (m/2 : ℝ) • (1 - W.chir * polarity W.H)) = _
  simp only [star_add, star_sub, star_one, star_mul, star_smul, W.chirSA.star_eq, h.polar_star.star_eq]
  simp only [dirac, frameUnit, Algebra.mul_smul_comm, Algebra.smul_mul_assoc,
    mul_add, add_mul, mul_sub, sub_mul, Matrix.one_mul, Matrix.mul_one, Matrix.mul_assoc]
  simp only [← Matrix.mul_assoc W.chir W.chir, W.chirSq, Matrix.one_mul, star_trivial]

theorem frame_det_real (W : WilsonFrame n) (h : Safe W.H) (a m : ℝ) :
    star (dirac (frameUnit W h) a m).det = (dirac (frameUnit W h) a m).det := by
  have hc : W.chir.det * W.chir.det = 1 := by
    rw [← Matrix.det_mul, W.chirSq, Matrix.det_one]
  rw [← Matrix.det_conjTranspose]
  change (star (dirac (frameUnit W h) a m)).det = _
  rw [frame_gamma W h a m, Matrix.det_mul, Matrix.det_mul]
  calc
    W.chir.det * (dirac (frameUnit W h) a m).det * W.chir.det =
        (W.chir.det * W.chir.det) * (dirac (frameUnit W h) a m).det := by ring
    _ = _ := by rw [hc, one_mul]

#print axioms frame_det_real
#print axioms frame_gamma
#print axioms rotated_inverse_bound
#print axioms rotated_lower
#print axioms inverse_bound
#print axioms invertible
#print axioms frame_lower
#print axioms lower
end ChiralMass.MirrorResolvent
