import MatrixModel.Texture
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 0
noncomputable section
namespace MatrixModel
open scoped BigOperators

theorem down_gram {N : ℕ} (h2 : 2 ≤ N) (h3 : N ≤ 3) (v : Fin 6 → ℝ) :
    star (downMatrix h3 v) * downMatrix h3 v = downMatrix h3 (squared v) := by
  have hc : N = 2 ∨ N = 3 := by omega
  rcases hc with rfl | rfl <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [downMatrix, mixedMass, squared, downIndex, rot, Matrix.mul_apply,
      Matrix.star_eq_conjTranspose, Matrix.conjTranspose_apply, Matrix.submatrix_apply,
      Matrix.diagonal_apply, Fin.sum_univ_succ, Fin.succ, Fin.isValue, map_div₀, map_ofNat,
      map_neg, map_add, map_mul, pow_two] <;> ring

theorem up_gram {N : ℕ} (h2 : 2 ≤ N) (h3 : N ≤ 3) (v : Fin 6 → ℝ) :
    star (upMatrix h3 v) * upMatrix h3 v = upMatrix h3 (squared v) := by
  have hc : N = 2 ∨ N = 3 := by omega
  rcases hc with rfl | rfl <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [upMatrix, squared, upIndex, Matrix.mul_apply, Matrix.star_eq_conjTranspose,
      Matrix.conjTranspose_apply, Matrix.diagonal_apply, Fin.sum_univ_succ, Fin.succ,
      Fin.isValue, map_ofNat, pow_two]

theorem gram_noncommuting {N : ℕ} (h2 : 2 ≤ N) (h3 : N ≤ 3)
    (v : Fin 6 → ℝ) (hv : Function.Injective (squared v)) :
    ¬ Commute (star (upMatrix h3 v) * upMatrix h3 v)
      (star (downMatrix h3 v) * downMatrix h3 v) := by
  rw [up_gram h2 h3, down_gram h2 h3]
  exact noncommuting_mass_squares h2 h3 v hv
#print axioms MatrixModel.down_gram
#print axioms MatrixModel.up_gram
#print axioms MatrixModel.gram_noncommuting
end MatrixModel
