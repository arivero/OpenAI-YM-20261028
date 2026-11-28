import ChiralMass.FamilyTensor
import ChiralMass.PhysicalCov

/-! Physical creation and conjugate removal at arbitrary generation number.
Both use the release spin projectors. The diagonal analytic continuation of
the real interaction evaluates the two independent amplitudes at `(z,z)`. -/
set_option autoImplicit false
set_option maxHeartbeats 700000
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
noncomputable section
namespace ChiralMass.FamilyYukawa
open YM YM.Lattice YM.CF YM.CF.SU YM.CF.Lat YM.CF.Fock ChiralMass.GenerationLift
open scoped Matrix Kronecker BigOperators Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

abbrev ModelN (n : ℕ) (l : Side) := Tx l (Slots n)
variable {n : ℕ} [NeZero n] {l : Side}

/-- A single spin matrix is used for either physical chirality block. -/
def spinKernel (J : Op SpinIdx) (Yu Yd : Op (Fin n)) (H : Pair.V) : Op (SpinIdx × Slots n) :=
  J ⊗ₖ cc (coefficient Yu Yd H)

theorem spinKernel_cov (J : Op SpinIdx) (Yu Yd : Op (Fin n)) (H : Pair.V) (g : E) :
    spinKernel J Yu Yd (fund g *ᵥ H) = color (generationMatter n) g * spinKernel J Yu Yd H *
      (color (generationMatter n) g)ᵀ := by
  simp only [spinKernel,color,← Matrix.kroneckerMap_transpose,op_kron_mul,one_mul,
    Matrix.transpose_one,mul_one,conjugate_covariant]

theorem spinKernel_skew {J : Op SpinIdx} (hJ : Jᵀ = -J) (Yu Yd : Op (Fin n)) (hY : Yuᵀ = Yu) (H : Pair.V) :
    (spinKernel J Yu Yd H)ᵀ = -spinKernel J Yu Yd H := by
  have hc : (cc (coefficient Yu Yd H))ᵀ = cc (coefficient Yu Yd H) := by
    ext i j
    simp only [Matrix.transpose_apply,cc_apply]
    exact congrArg star (Matrix.ext_iff.mpr (coefficient_symmetric Yu Yd H hY) i j)
  rw [spinKernel,← Matrix.kroneckerMap_transpose,hJ,hc,op_kron_neg]

def latticeKernel (J : Op SpinIdx) (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) : Op (ModelN n l) :=
  jump (Equiv.refl _) (fun x => spinKernel J Yu Yd (H x))

theorem latticeKernel_cov (J : Op SpinIdx) (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (t : Site l → E) :
    latticeKernel J Yu Yd (fun x => fund (t x) *ᵥ H x) =
      (conjG (generationMatter n) t).val * latticeKernel J Yu Yd H * (conjG (generationMatter n) t).valᵀ := by
  rw [show (conjG (generationMatter n) t).valᵀ = jump (Equiv.refl _) (fun x => (color (generationMatter n) (t x))ᵀ) by
    ext ⟨x,i⟩ ⟨y,j⟩
    by_cases h : x=y
    · subst y; simp [jump_apply,conjG]
    · simp [jump_apply,conjG,h,Ne.symm h]]
  simp only [conjG,latticeKernel,jump_mul,Equiv.refl_trans,Equiv.refl_apply,spinKernel_cov]

def paired (J : Op SpinIdx) (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) : FC (ModelN n l) :=
  coupl (latticeKernel J Yu Yd H)

def createInsertion (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) : FC (ModelN n l) :=
  paired PhysicalYukawa.leftJ Yu Yd H

def removeInsertion (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) : FC (ModelN n l) :=
  star (paired PhysicalYukawa.rightJ Yu Yd H)

private theorem paired_twist (J : Op SpinIdx) (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (t : Site l → E) :
    twist (quantU (n:=ModelN n l) (conjG (generationMatter n) t)) (paired J Yu Yd H) =
      paired J Yu Yd (fun x => fund (t x) *ᵥ H x) := by
  let Q := conjG (generationMatter n) t
  unfold paired
  rw [latticeKernel_cov,twist_formula]
  change quant (n:=ModelN n l) Q.val * coupl (latticeKernel J Yu Yd H) * star (quant (n:=ModelN n l) Q.val) = _
  rw [coupl_cov,Matrix.mul_assoc,←quant_star,←quant_mul,Q.property.2,quant_one,Matrix.mul_one]

theorem create_twist (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (t : Site l → E) :
    twist (quantU (n:=ModelN n l) (conjG (generationMatter n) t)) (createInsertion Yu Yd H) =
      createInsertion Yu Yd (fun x => fund (t x) *ᵥ H x) := paired_twist _ _ _ _ _

theorem remove_twist (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (t : Site l → E) :
    twist (quantU (n:=ModelN n l) (conjG (generationMatter n) t)) (removeInsertion Yu Yd H) =
      removeInsertion Yu Yd (fun x => fund (t x) *ᵥ H x) := by
  unfold removeInsertion; rw [map_star,paired_twist]

private theorem paired_continuous (J : Op SpinIdx) (Yu Yd : Op (Fin n)) :
    Continuous (paired (l:=l) J Yu Yd) := by
  have hc : Continuous (spinKernel J Yu Yd) := by
    apply continuous_matrix
    rintro ⟨a,i⟩ ⟨b,j⟩
    simp only [spinKernel,Matrix.kroneckerMap_apply,cc_apply]
    exact continuous_const.mul ((coefficient_continuous Yu Yd).matrix_elem i j).star
  unfold paired latticeKernel
  exact coupl_cont.comp ((jump_cont _).comp (continuous_pi fun x => hc.comp (continuous_apply x)))

theorem creation_continuous (Yu Yd : Op (Fin n)) : Continuous (createInsertion (l:=l) Yu Yd) :=
  paired_continuous _ _ _

theorem removal_continuous (Yu Yd : Op (Fin n)) : Continuous (removeInsertion (l:=l) Yu Yd) :=
  (paired_continuous (l:=l) _ Yu Yd).star

private theorem paired_rsmul (J : Op SpinIdx) (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (r : ℝ) :
    paired J Yu Yd (fun x => (r:ℂ) • H x) = (r:ℂ) • paired J Yu Yd H := by
  have hK (z : Pair.V) : spinKernel J Yu Yd ((r:ℂ) • z) = (r:ℂ) • spinKernel J Yu Yd z := by
    rw [spinKernel,coefficient_rsmul,cc_smul,spinKernel]
    simp [Matrix.kronecker_smul]
  have hL : latticeKernel J Yu Yd (fun x => (r:ℂ) • H x) = (r:ℂ) • latticeKernel J Yu Yd H := by
    ext ⟨x,i⟩ ⟨y,j⟩
    by_cases h : x=y
    · subst y
      simp only [latticeKernel,jump_apply,Equiv.refl_apply,ite_true,Matrix.smul_apply]
      exact congrArg (fun M : Op (SpinIdx × Slots n) => M i j) (hK (H x))
    · simp [latticeKernel,jump_apply,h,Ne.symm h]
  unfold paired
  rw [hL]
  unfold coupl squareP
  simp [Finset.smul_sum,smul_smul,mul_comm,mul_left_comm,mul_assoc]

theorem create_rsmul (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (r : ℝ) :
    createInsertion Yu Yd (fun x => (r:ℂ) • H x) = (r:ℂ) • createInsertion Yu Yd H :=
  paired_rsmul _ _ _ _ _

theorem remove_rsmul (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (r : ℝ) :
    removeInsertion Yu Yd (fun x => (r:ℂ) • H x) = (r:ℂ) • removeInsertion Yu Yd H := by
  unfold removeInsertion; rw [paired_rsmul,star_smul]; simp

def bivariateSource (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (z w : ℂ) : FC (ModelN n l) :=
  PhysicalYukawa.finiteExp z (createInsertion Yu Yd H) * PhysicalYukawa.finiteExp w (removeInsertion Yu Yd H)

def normalSource (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (z : ℂ) : FC (ModelN n l) :=
  bivariateSource Yu Yd H z (star z)

def scalarSource (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (z : ℂ) : FC (ModelN n l) :=
  bivariateSource Yu Yd H z z

theorem real_source (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (t : ℝ) :
    normalSource Yu Yd H (t:ℂ) = scalarSource Yu Yd H (t:ℂ) := by
  simp [normalSource,scalarSource]

theorem bivariate_cov (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (t : Site l → E) (z w : ℂ) :
    twist (quantU (n:=ModelN n l) (conjG (generationMatter n) t)) (bivariateSource Yu Yd H z w) =
      bivariateSource Yu Yd (fun x => fund (t x) *ᵥ H x) z w := by
  simp only [bivariateSource,map_mul,PhysicalYukawa.twist_finiteExp,create_twist,remove_twist]

theorem normalSource_cov (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (t : Site l → E) (z : ℂ) :
    twist (quantU (n:=ModelN n l) (conjG (generationMatter n) t)) (normalSource Yu Yd H z) =
      normalSource Yu Yd (fun x => fund (t x) *ᵥ H x) z := bivariate_cov _ _ _ _ _ _

theorem bivariateSource_polynomial (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (z w : ℂ) :
    bivariateSource Yu Yd H z w =
      ∑ k ∈ Finset.range (Fintype.card (ModelN n l)+1), ∑ j ∈ Finset.range (Fintype.card (ModelN n l)+1),
        (z^k*w^j/((k.factorial:ℂ)*(j.factorial:ℂ))) •
          ((createInsertion Yu Yd H)^k*(removeInsertion Yu Yd H)^j) := by
  unfold bivariateSource PhysicalYukawa.finiteExp
  simp only [Finset.sum_mul,Finset.mul_sum,Algebra.smul_mul_assoc,Algebra.mul_smul_comm,Finset.smul_sum,smul_smul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl; intro k hk
  apply Finset.sum_congr rfl; intro j hj
  congr 1
  ring

theorem scalarSource_zero (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) : scalarSource Yu Yd H 0 = 1 := by
  have hz (A : FC (ModelN n l)) : PhysicalYukawa.finiteExp 0 A = 1 := by
    unfold PhysicalYukawa.finiteExp
    rw [Finset.sum_eq_single 0]
    · simp
    · intro k _ hk; simp [zero_pow hk]
    · simp
  simp [scalarSource,bivariateSource,hz]

end ChiralMass.FamilyYukawa
#print axioms ChiralMass.FamilyYukawa.bivariate_cov
#print axioms ChiralMass.FamilyYukawa.bivariateSource_polynomial
#print axioms ChiralMass.FamilyYukawa.creation_continuous
#print axioms ChiralMass.FamilyYukawa.removal_continuous
#print axioms ChiralMass.FamilyYukawa.create_rsmul
#print axioms ChiralMass.FamilyYukawa.remove_rsmul
#print axioms ChiralMass.FamilyYukawa.scalarSource_zero
