import ChiralMass.GenerationLift
import ChiralMass.PhysicalScale

/-! Both Yukawa contractions on the actual generation-by-SU(5) one-particle
labels. The up matrix is symmetric when the spin-contracted action is used;
the down matrix is arbitrary. The scalar is unrestricted. -/
set_option autoImplicit false
set_option maxHeartbeats 600000
noncomputable section
namespace ChiralMass.FamilyYukawa
open YM YM.CF YM.CF.SU YM.CF.Lat ChiralMass.GenerationLift
open scoped Matrix Kronecker BigOperators Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra
variable {n : ℕ}

private abbrev Sectors (n : ℕ) := (Fin n × Ten) ⊕ (Fin n × F)
private def sectors : Sectors n ≃ Slots n := (Equiv.prodSumDistrib (Fin n) Ten F).symm

private def blocks (Yu Yd : Op (Fin n)) (H : Pair.V) : Op (Sectors n) :=
  Matrix.fromBlocks (upYukawa Yu H) (downYukawa Yd H)ᵀ (downYukawa Yd H) 0

private def rotation (n : ℕ) (g : E) : Op (Sectors n) :=
  Matrix.fromBlocks (tenAction n g) 0 0 (antiFiveAction n g)

/-- Physical coefficient in the released generation-first order. -/
def coefficient (Yu Yd : Op (Fin n)) (H : Pair.V) : Op (Slots n) :=
  Matrix.reindex sectors sectors (blocks Yu Yd H)

theorem coefficient_symmetric (Yu Yd : Op (Fin n)) (H : Pair.V) (hY : Yuᵀ=Yu) :
    (coefficient Yu Yd H)ᵀ=coefficient Yu Yd H := by
  simp [coefficient, blocks, Matrix.fromBlocks_transpose, up_transpose, hY]

private theorem blocks_covariant (Yu Yd : Op (Fin n)) (H : Pair.V) (g : E) :
    (rotation n g)ᵀ * blocks Yu Yd (fund g *ᵥ H) * rotation n g = blocks Yu Yd H := by
  have ht := congrArg Matrix.transpose (down_covariant Yd H g)
  simp only [Matrix.transpose_mul, Matrix.transpose_transpose] at ht
  simp only [rotation,blocks,Matrix.fromBlocks_transpose,Matrix.fromBlocks_multiply,
    Matrix.transpose_zero,Matrix.mul_zero,Matrix.zero_mul,add_zero,zero_add]
  rw [up_covariant,down_covariant,Matrix.mul_assoc,ht]

private theorem rotation_reindex (g : E) :
    Matrix.reindex sectors sectors (rotation n g) = (generationMatter n g).val := by
  ext ⟨i,a⟩ ⟨j,b⟩
  cases a <;> cases b <;> simp [sectors, rotation, tenAction, antiFiveAction, generationMatter,
    representation, each, Join.both, Matrix.kroneckerMap_apply, Matrix.reindex_apply, Matrix.one_apply]

theorem coefficient_covariant (Yu Yd : Op (Fin n)) (H : Pair.V) (g : E) :
    (generationMatter n g).valᵀ * coefficient Yu Yd (fund g *ᵥ H) * (generationMatter n g).val =
      coefficient Yu Yd H := by
  have h := congrArg (Matrix.reindex sectors sectors) (blocks_covariant Yu Yd H g)
  change ((Matrix.reindexAlgEquiv ℂ ℂ sectors) ((rotation n g)ᵀ * blocks Yu Yd (fund g *ᵥ H) * rotation n g)) = _ at h
  simp only [map_mul] at h
  change Matrix.reindex sectors sectors ((rotation n g)ᵀ) * _ * Matrix.reindex sectors sectors (rotation n g) = _ at h
  rw [← Matrix.transpose_reindex,rotation_reindex] at h
  exact h

theorem conjugate_covariant (Yu Yd : Op (Fin n)) (H : Pair.V) (g : E) :
    cc (coefficient Yu Yd (fund g *ᵥ H)) =
      (generationMatter n g).val * cc (coefficient Yu Yd H) * (generationMatter n g).valᵀ := by
  let A := (generationMatter n g).val
  have ha : A * star A=1 := (generationMatter n g).property.2
  have hb : cc A*Aᵀ=1 := by rw [cc,← Matrix.transpose_mul,ha,Matrix.transpose_one]
  have h := congrArg cc (coefficient_covariant Yu Yd H g)
  change cc (Aᵀ * coefficient Yu Yd (fund g *ᵥ H) * A) = _ at h
  rw [cc_mul,cc_mul] at h
  have heq : cc (Aᵀ)=star A := by ext i j; rfl
  rw [heq] at h
  have hs : A*(star A*cc (coefficient Yu Yd (fund g *ᵥ H))*cc A)*Aᵀ =
      (A*star A)*cc (coefficient Yu Yd (fund g *ᵥ H))*(cc A*Aᵀ) := by noncomm_ring
  rw [ha,hb,Matrix.one_mul,Matrix.mul_one] at hs
  rw [← hs,h]

set_option linter.unusedSimpArgs false in
theorem coefficient_continuous (Yu Yd : Op (Fin n)) : Continuous (coefficient Yu Yd) := by
  apply continuous_matrix
  rintro ⟨i,a⟩ ⟨j,b⟩
  cases a <;> cases b <;>
    simp only [coefficient,sectors,Matrix.reindex_apply,blocks,Matrix.fromBlocks_apply₁₁,
      Matrix.fromBlocks_apply₁₂,Matrix.fromBlocks_apply₂₁,Matrix.fromBlocks_apply₂₂,
      Matrix.transpose_apply,upYukawa,downYukawa,Matrix.kroneckerMap_apply,Matrix.conjTranspose_apply] <;>
    first | exact continuous_const | exact continuous_const.mul (PhysicalYukawa.eps_continuous _ _) |
      exact continuous_const.mul (PhysicalYukawa.mix_continuous _ _).star

set_option linter.unusedSimpArgs false in
theorem coefficient_rsmul (Yu Yd : Op (Fin n)) (H : Pair.V) (r : ℝ) :
    coefficient Yu Yd ((r:ℂ) • H) = (r:ℂ) • coefficient Yu Yd H := by
  have hr : (r • H : Pair.V) = (r:ℂ) • H := by
    funext i; simp [Pi.smul_apply,RCLike.real_smul_eq_coe_smul]
  have es (p q : Ten) : Pair.eps (r • H) p q = (r:ℂ) * Pair.eps H p q := by
    rw [hr]; exact PhysicalYukawa.eps_smul _ H p q
  have ms (p : Ten) (i : F) : Pair.mix (r • H) p i = (r:ℂ) * Pair.mix H p i := by
    rw [hr]; exact PhysicalYukawa.mix_smul _ H p i
  ext ⟨i,a⟩ ⟨j,b⟩
  cases a <;> cases b <;> simp [coefficient,sectors,Matrix.reindex_apply,blocks,upYukawa,downYukawa,
    Matrix.kroneckerMap_apply,Matrix.conjTranspose_apply,es,ms,smul_eq_mul,mul_comm,mul_left_comm,mul_assoc]

/-- The two channels individually read every generation matrix entry at H=e₅. -/
theorem read_up (Yu Yd : Op (Fin n)) (i j : Fin n) :
    coefficient Yu Yd Branching.e5 (i,Sum.inl Branching.a01) (j,Sum.inl Branching.a23) = Yu i j := by
  simp [coefficient,sectors,Matrix.reindex_apply,blocks,upYukawa,Matrix.kroneckerMap_apply,
    Branching.eps5_table,Branching.upTable,Branching.a01,Branching.a23]

end ChiralMass.FamilyYukawa
#print axioms ChiralMass.FamilyYukawa.coefficient_covariant
#print axioms ChiralMass.FamilyYukawa.coefficient_symmetric
#print axioms ChiralMass.FamilyYukawa.coefficient_continuous
#print axioms ChiralMass.FamilyYukawa.coefficient_rsmul
#print axioms ChiralMass.FamilyYukawa.read_up
