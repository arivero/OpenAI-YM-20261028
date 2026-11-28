import HeavyQuark.Weight
open scoped Kronecker BigOperators
noncomputable section
namespace HeavyQuark.Flavor
variable {F S : Type*} [Fintype F] [DecidableEq F] [Fintype S] [DecidableEq S]

def action (M : Matrix F F ℂ) (D : Matrix S S ℂ) : Matrix (F × S) (F × S) ℂ :=
  M ⊗ₖ (1 : Matrix S S ℂ) + (1 : Matrix F F ℂ) ⊗ₖ D

theorem rotate_action (M U V : Matrix F F ℂ) (D : Matrix S S ℂ) (h : U * V = 1) :
    action (U * M * V) D = (U ⊗ₖ (1 : Matrix S S ℂ)) * action M D * (V ⊗ₖ (1 : Matrix S S ℂ)) := by
  simp only [action, Matrix.mul_add, Matrix.add_mul, ← Matrix.mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one, h]

theorem rotate_det (M U V : Matrix F F ℂ) (D : Matrix S S ℂ) (h : U * V = 1) :
    (action (U * M * V) D).det = (action M D).det := by
  rw [rotate_action M U V D h, Matrix.det_mul, Matrix.det_mul]
  have hdet : (U ⊗ₖ (1 : Matrix S S ℂ)).det * (V ⊗ₖ (1 : Matrix S S ℂ)).det = 1 := by
    rw [← Matrix.det_mul, ← Matrix.mul_kronecker_mul, h, Matrix.one_mul, Matrix.one_kronecker_one, Matrix.det_one]
  calc
    _ = ((U ⊗ₖ (1 : Matrix S S ℂ)).det * (V ⊗ₖ (1 : Matrix S S ℂ)).det) * (action M D).det := by ring
    _ = _ := by rw [hdet, one_mul]

theorem rotate_normalized (M U V : Matrix F F ℂ) (D D₀ : Matrix S S ℂ) (h : U * V = 1) :
    (action (U * M * V) D).det / (action (U * M * V) D₀).det =
      (action M D).det / (action M D₀).det := by simp [rotate_det M U V _ h]

theorem unitary_rotate_det (M U : Matrix F F ℂ) (D : Matrix S S ℂ)
    (hU : U ∈ Matrix.unitaryGroup F ℂ) :
    (action (U * M * star U) D).det = (action M D).det :=
  rotate_det M U (star U) D (Matrix.mem_unitaryGroup_iff.mp hU)

theorem diagonal_det (m : F → ℂ) (D : Matrix S S ℂ) :
    (action (Matrix.diagonal m) D).det = ∏ f, (D + m f • (1 : Matrix S S ℂ)).det := by
  have ha : action (Matrix.diagonal m) D = Matrix.reindex (Equiv.prodComm S F) (Equiv.prodComm S F) (Matrix.blockDiagonal (fun f => D + m f • (1 : Matrix S S ℂ))) := by
    ext ⟨f,s⟩ ⟨g,t⟩
    by_cases h : f = g <;> subst_vars <;> simp [action, Matrix.kroneckerMap_apply, Matrix.blockDiagonal_apply, Matrix.reindex_apply, * , add_comm]
  rw [ha, Matrix.det_reindex_self, Matrix.det_blockDiagonal]

/-- Two Hermitian mass textures need not commute; no claim is made that their eigenvalues can be tuned by a rotation. -/
def textureA : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, 2]
def textureB : Matrix (Fin 2) (Fin 2) ℂ := !![1, 1; 1, 2]

theorem textures_noncommute : textureA * textureB ≠ textureB * textureA := by
  intro h
  have h01 := congrFun (congrFun h 0) 1
  norm_num [textureA, textureB, Matrix.mul_apply, Fin.sum_univ_two] at h01

#print axioms textures_noncommute
#print axioms diagonal_det
#print axioms unitary_rotate_det
#print axioms rotate_action
#print axioms rotate_det
#print axioms rotate_normalized
end HeavyQuark.Flavor
