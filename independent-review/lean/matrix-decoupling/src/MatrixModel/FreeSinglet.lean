import Mathlib

/-! The scalar denominator in the free four-dimensional Wilson propagator
of the frame singlets. The lower bound is uniform on the Brillouin zone,
including the case of a massless projected Weyl field. -/
set_option autoImplicit false
noncomputable section
namespace MatrixModel.FreeSinglet
open Finset Real
open scoped BigOperators

def denom (u : ℝ) (x : Fin 4 → ℝ) :=
  (u + ∑ i, (1 - cos (x i)))^2 + ∑ i, sin (x i)^2

theorem wilson_lower {u : ℝ} (hu : 0 ≤ u) (x : Fin 4 → ℝ)
    (zone : ∀ j, |x j| ≤ π) :
    u^2 + (4/π^2)*(∑ i, x i ^ 2) ≤ denom u x := by
  let t (i : Fin 4) := 1 - cos (x i)
  have pos (i : Fin 4) : 0 ≤ t i := sub_nonneg.mpr (cos_le_one _)
  have hsum := Finset.sum_sq_le_sq_sum_of_nonneg (s:=Finset.univ) (f:=t)
    fun i _ => pos i
  have hs : ∑ i, sin (x i)^2 = 2*(∑ i, t i) - ∑ i, (t i)^2 := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    apply Finset.sum_congr rfl
    intro i _
    dsimp [t]
    nlinarith only [sin_sq_add_cos_sq (x i)]
  have hnorm : (4/π^2)*(∑ i, x i ^2) ≤ 2*∑ i, t i := by
    rw [Finset.mul_sum,Finset.mul_sum]
    apply Finset.sum_le_sum
    intro i _
    dsimp [t]
    have hc := cos_le_one_sub_mul_cos_sq (zone i)
    calc
      _ = 2 * (2/π^2*(x i)^2) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left (by linarith only [hc]) (by norm_num)
  change _ ≤ (u + ∑ i, t i)^2 + _
  rw [hs]
  have hcross : 0 ≤ u * (∑ i, t i) := mul_nonneg hu (Finset.sum_nonneg (fun i _ => pos i))
  nlinarith only [hnorm,hsum,hcross]

theorem physical_lower {a m : ℝ} (ha : 0 < a) (hm : 0 ≤ m) (p : Fin 4 → ℝ)
    (zone : ∀ i, |a*p i| ≤ π) :
    m^2 + (4/π^2)*(∑ i, p i^2) ≤ denom (a*m) (fun i => a*p i) / a^2 := by
  have h := wilson_lower (mul_nonneg ha.le hm) _ zone
  rw [le_div_iff₀ (sq_pos_of_pos ha)]
  simp only [mul_pow, ← Finset.mul_sum] at h
  linarith only [h]

end MatrixModel.FreeSinglet
#print axioms MatrixModel.FreeSinglet.wilson_lower
#print axioms MatrixModel.FreeSinglet.physical_lower
