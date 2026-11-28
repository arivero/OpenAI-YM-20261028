import Mathlib

set_option autoImplicit false
noncomputable section
namespace MatrixModel

/-- A real unitary plane rotation on the first two of the six color-Dirac
flavors. In the two-frame model these are the first two down flavors. -/
def rot : Matrix (Fin 6) (Fin 6) ℂ := fun i j =>
  if i=0 then (if j=0 then 3/5 else if j=1 then 4/5 else 0)
  else if i=1 then (if j=0 then -(4/5) else if j=1 then 3/5 else 0)
  else if i=j then 1 else 0

theorem rot_unitary : rot ∈ Matrix.unitaryGroup (Fin 6) ℂ := by
  apply Matrix.mem_unitaryGroup_iff.mpr
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.mul_apply, Matrix.star_eq_conjTranspose, Matrix.conjTranspose_apply,
      rot, Matrix.one_apply, Fin.sum_univ_succ, Fin.succ, Fin.isValue, map_div₀, map_ofNat, map_neg]

def mixedMass (v : Fin 6 → ℝ) : Matrix (Fin 6) (Fin 6) ℂ :=
  rot * Matrix.diagonal (fun i => (v i:ℂ)) * star rot

theorem mixed_01 (v : Fin 6 → ℝ) :
    mixedMass v 0 1 = (12/25:ℂ) * ((v 1:ℂ) - (v 0:ℂ)) := by
  unfold mixedMass
  simp only [Matrix.mul_apply, Matrix.star_eq_conjTranspose, Matrix.conjTranspose_apply]
  norm_num [Fin.sum_univ_succ, Fin.succ, rot, Fin.isValue, map_div₀, map_ofNat, map_neg]
  ring

def downIndex {N : ℕ} (hN : N ≤ 3) (i : Fin N) : Fin 6 := ⟨i.val,by omega⟩
def upIndex {N : ℕ} (hN : N ≤ 3) (i : Fin N) : Fin 6 := ⟨i.val+3,by omega⟩
def upMatrix {N : ℕ} (hN : N ≤ 3) (v : Fin 6 → ℝ) : Matrix (Fin N) (Fin N) ℂ :=
  Matrix.diagonal fun i => (v (upIndex hN i) : ℂ)
def downMatrix {N : ℕ} (hN : N ≤ 3) (v : Fin 6 → ℝ) : Matrix (Fin N) (Fin N) ℂ :=
  (mixedMass v).submatrix (downIndex hN) (downIndex hN)

theorem noncommuting_generation_masses {N : ℕ} (two : 2 ≤ N) (three : N ≤ 3)
    (v : Fin 6 → ℝ) (hv : Function.Injective v) :
    (upMatrix three v).transpose = upMatrix three v ∧
      ¬ Commute (upMatrix three v) (downMatrix three v) := by
  refine ⟨Matrix.diagonal_transpose _,?_⟩
  let a : Fin N := ⟨0, by omega⟩
  let b : Fin N := ⟨1, by omega⟩
  have he : downMatrix three v a b = (12/25:ℂ) * ((v 1:ℂ) - (v 0:ℂ)) := by
    exact mixed_01 v
  have hn : downMatrix three v a b ≠ 0 := by
    rw [he]
    apply mul_ne_zero (by norm_num)
    apply sub_ne_zero.mpr
    exact_mod_cast (fun e => (by decide : (1:Fin 6)≠0) (hv e))
  have h34 : (v 3:ℂ) ≠ (v 4:ℂ) := by
    exact_mod_cast (fun e => (by decide : (3:Fin 6)≠4) (hv e))
  intro comm
  have h := congrArg (fun X : Matrix (Fin N) (Fin N) ℂ => X a b) comm.eq
  change (Matrix.diagonal (fun i => (v (upIndex three i) : ℂ)) * downMatrix three v) a b =
    (downMatrix three v * Matrix.diagonal (fun i => (v (upIndex three i) : ℂ))) a b at h
  rw [Matrix.diagonal_mul,Matrix.mul_diagonal] at h
  change (v 3:ℂ) * downMatrix three v a b = downMatrix three v a b * (v 4:ℂ) at h
  rw [mul_comm (downMatrix three v a b)] at h
  exact h34 (mul_right_cancel₀ hn h)

/-- Both are mass-square matrices of the same six real masses, with the
first two down-generation states rotated and all up-generation states fixed. -/
def squared (v : Fin 6 → ℝ) : Fin 6 → ℝ := fun i => (v i)^2

theorem mixed_hermitian (v : Fin 6 → ℝ) : Matrix.IsHermitian (mixedMass v) := by
  unfold Matrix.IsHermitian mixedMass
  simp [Matrix.star_eq_conjTranspose, Matrix.mul_assoc, Pi.star_def]

theorem mixed_square (v : Fin 6 → ℝ) : mixedMass v * mixedMass v = mixedMass (squared v) := by
  unfold mixedMass
  have hu := (Matrix.mem_unitaryGroup_iff'.mp rot_unitary)
  rw [show (rot * Matrix.diagonal (fun i => (v i : ℂ)) * star rot) *
      (rot * Matrix.diagonal (fun i => (v i : ℂ)) * star rot) =
      rot * (Matrix.diagonal (fun i => (v i : ℂ)) * (star rot * rot) *
      Matrix.diagonal (fun i => (v i : ℂ))) * star rot by noncomm_ring, hu, Matrix.mul_one,
      Matrix.diagonal_mul_diagonal]
  congr 2
  ext i j
  simp [squared, pow_two]

theorem noncommuting_mass_squares {N : ℕ} (two : 2 ≤ N) (three : N ≤ 3)
    (v : Fin 6 → ℝ) (hv : Function.Injective (squared v)) :
    ¬ Commute (upMatrix three (squared v)) (downMatrix three (squared v)) :=
  (noncommuting_generation_masses two three (squared v) hv).2

end MatrixModel
#print axioms MatrixModel.mixed_hermitian
#print axioms MatrixModel.mixed_square
#print axioms MatrixModel.noncommuting_mass_squares
#print axioms MatrixModel.rot_unitary
#print axioms MatrixModel.noncommuting_generation_masses
