import ChiralMass.Deformations
import ChiralMass.Branching
import YM.CF.Lattice.Joint
import YM.CF.Reflect.Radial
set_option autoImplicit false
set_option linter.unusedSimpArgs false
noncomputable section
namespace ChiralMass.PhysicalYukawa
open YM YM.CF YM.CF.SU YM.CF.Lat YM.CF.Fock
open scoped Matrix Kronecker BigOperators Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

abbrev K := (Fin 3 × Ten) ⊕ (Fin 3 × F)

def internal (Yu Yd : Op (Fin 3)) (H : Pair.V) : Op K :=
  Matrix.fromBlocks (upYukawa Yu H) (downYukawa Yd H)ᵀ (downYukawa Yd H) 0

def rotation (g : E) : Op K := Matrix.fromBlocks (tenAction 3 g) 0 0 (antiFiveAction 3 g)

theorem internal_symmetric (Yu Yd : Op (Fin 3)) (H : Pair.V) (hY : Yuᵀ = Yu) :
    (internal Yu Yd H)ᵀ = internal Yu Yd H := by
  simp [internal, Matrix.fromBlocks_transpose, up_transpose, hY]

theorem internal_covariant (Yu Yd : Op (Fin 3)) (H : Pair.V) (g : E) :
    (rotation g)ᵀ * internal Yu Yd (fund g *ᵥ H) * rotation g = internal Yu Yd H := by
  have hd := down_covariant Yd H g
  have ht := congrArg Matrix.transpose hd
  simp only [Matrix.transpose_mul, Matrix.transpose_transpose] at ht
  simp only [rotation, internal, Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply,
    Matrix.transpose_zero, Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add]
  rw [up_covariant, down_covariant, Matrix.mul_assoc, ht]

def rearrange : K ≃ Slot := (Equiv.prodSumDistrib (Fin 3) Ten F).symm

def coefficient (Yu Yd : Op (Fin 3)) (H : Pair.V) : Op Slot :=
  Matrix.reindex rearrange rearrange (internal Yu Yd H)

theorem coefficient_symmetric (Yu Yd : Op (Fin 3)) (H : Pair.V) (hY : Yuᵀ = Yu) :
    (coefficient Yu Yd H)ᵀ = coefficient Yu Yd H := by
  rw [coefficient, Matrix.transpose_reindex, internal_symmetric Yu Yd H hY]

theorem rotation_reindex (g : E) : Matrix.reindex rearrange rearrange (rotation g) = (matter g).val := by
  ext ⟨i,a⟩ ⟨j,b⟩
  cases a <;> cases b <;> simp [rearrange, rotation, tenAction, antiFiveAction, matter, triple, each, Join.both, Matrix.kroneckerMap_apply, Matrix.reindex_apply, Matrix.one_apply]

theorem coefficient_covariant (Yu Yd : Op (Fin 3)) (H : Pair.V) (g : E) :
    ((matter g).val)ᵀ * coefficient Yu Yd (fund g *ᵥ H) * (matter g).val = coefficient Yu Yd H := by
  have h := congrArg (Matrix.reindex rearrange rearrange) (internal_covariant Yu Yd H g)
  change ((Matrix.reindexAlgEquiv ℂ ℂ rearrange) ((rotation g)ᵀ * internal Yu Yd (fund g *ᵥ H) * rotation g)) = _ at h
  simp only [map_mul] at h
  change Matrix.reindex rearrange rearrange ((rotation g)ᵀ) * _ * Matrix.reindex rearrange rearrange (rotation g) = _ at h
  rw [← Matrix.transpose_reindex, rotation_reindex] at h
  exact h

/-- Upper Weyl block of the release spin intertwiner. -/
def leftJ : Op SpinIdx := !![0,1,0,0; -1,0,0,0; 0,0,0,0; 0,0,0,0]

theorem leftJ_projection : leftJ = ((1/2 : ℂ) • (1 + grading)) * spinJ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [leftJ, grading, spinJ, Matrix.mul_apply, Fin.sum_univ_succ, Fin.succ, Fin.isValue, Matrix.one_apply]

theorem leftJ_skew : leftJᵀ = -leftJ := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [leftJ]

/-- The complex-conjugate coefficient is the creation-operator tensor in the
released Fock convention. The physical Higgs is unrestricted, unlike Cfield. -/
def localKernel (Yu Yd : Op (Fin 3)) (H : Pair.V) : Op (SpinIdx × Slot) :=
  leftJ ⊗ₖ cc (coefficient Yu Yd H)

theorem localKernel_skew (Yu Yd : Op (Fin 3)) (H : Pair.V) (hY : Yuᵀ = Yu) :
    (localKernel Yu Yd H)ᵀ = -localKernel Yu Yd H := by
  have hs : leftJᵀ = -leftJ := leftJ_skew
  have hc : (cc (coefficient Yu Yd H))ᵀ = cc (coefficient Yu Yd H) := by
    ext i j
    simp only [Matrix.transpose_apply, cc_apply]
    have h := Matrix.ext_iff.mpr (coefficient_symmetric Yu Yd H hY) i j
    exact congrArg star h
  rw [localKernel, ← Matrix.kroneckerMap_transpose, hs, hc, op_kron_neg]

theorem coefficient_creation_cov (Yu Yd : Op (Fin 3)) (H : Pair.V) (g : E) :
    cc (coefficient Yu Yd (fund g *ᵥ H)) = (matter g).val * cc (coefficient Yu Yd H) * (matter g).valᵀ := by
  let A := (matter g).val
  have ha : A * star A = 1 := (matter g).property.2
  have hb : cc A * Aᵀ = 1 := by
    rw [cc, ← Matrix.transpose_mul, ha, Matrix.transpose_one]
  have h := congrArg cc (coefficient_covariant Yu Yd H g)
  change cc (Aᵀ * coefficient Yu Yd (fund g *ᵥ H) * A) = _ at h
  rw [cc_mul, cc_mul] at h
  have heq : cc (Aᵀ) = star A := by ext i j; rfl
  rw [heq] at h
  have hh : star A * cc (coefficient Yu Yd (fund g *ᵥ H)) * cc A = cc (coefficient Yu Yd H) := h
  have he : A * (star A * cc (coefficient Yu Yd (fund g *ᵥ H)) * cc A) * Aᵀ =
      (A * star A) * cc (coefficient Yu Yd (fund g *ᵥ H)) * (cc A * Aᵀ) := by noncomm_ring
  rw [ha, hb, Matrix.one_mul, Matrix.mul_one] at he
  rw [← he, hh]


theorem localKernel_cov (Yu Yd : Op (Fin 3)) (H : Pair.V) (g : E) :
    localKernel Yu Yd (fund g *ᵥ H) = color matter g * localKernel Yu Yd H * (color matter g)ᵀ := by
  simp only [localKernel, color, ← Matrix.kroneckerMap_transpose, op_kron_mul, one_mul, Matrix.transpose_one, mul_one,
    coefficient_creation_cov]

def latticeKernel {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) (H : YM.Lattice.Site N → Pair.V) : Op (Model N) :=
  jump (Equiv.refl _) (fun x => localKernel Yu Yd (H x))

theorem latticeKernel_skew {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) (H : YM.Lattice.Site N → Pair.V) (hY : Yuᵀ = Yu) :
    (latticeKernel Yu Yd H)ᵀ = -latticeKernel Yu Yd H := by
  ext ⟨x,i⟩ ⟨y,j⟩
  by_cases e : x = y
  · subst y
    simp only [latticeKernel, Matrix.transpose_apply, jump_apply, Equiv.refl_apply, ite_true, Matrix.neg_apply]
    exact Matrix.ext_iff.mpr (localKernel_skew Yu Yd (H x) hY) _ _
  · simp [latticeKernel, jump_apply, e, Ne.symm e]

theorem latticeKernel_cov {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (t : YM.Lattice.Site N → E) :
    latticeKernel Yu Yd (fun x => fund (t x) *ᵥ H x) =
      (conjG matter t).val * latticeKernel Yu Yd H * (conjG matter t).valᵀ := by
  rw [show (conjG matter t).valᵀ = jump (Equiv.refl _) (fun x => (color matter (t x))ᵀ) by
    ext ⟨x,i⟩ ⟨y,j⟩
    by_cases h : x=y
    · subst y; simp [jump_apply,conjG]
    · simp [jump_apply,conjG,h,Ne.symm h]]
  simp only [conjG,latticeKernel,jump_mul,Equiv.refl_trans,Equiv.refl_apply,localKernel_cov]

def createInsertion {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) (H : YM.Lattice.Site N → Pair.V) : FC (Model N) :=
  coupl (latticeKernel Yu Yd H)

theorem create_cov {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (t : YM.Lattice.Site N → E) :
    quant (conjG matter t).val * createInsertion Yu Yd H =
      createInsertion Yu Yd (fun x => fund (t x) *ᵥ H x) * quant (conjG matter t).val := by
  rw [createInsertion, createInsertion, latticeKernel_cov]
  exact coupl_cov _ _

/-- Lower two-component Weyl block, used for the independently barred pair. -/
def rightJ : Op SpinIdx := !![0,0,0,0; 0,0,0,0; 0,0,0,1; 0,0,-1,0]

theorem rightJ_skew : rightJᵀ = -rightJ := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [rightJ]

theorem rightJ_projection : rightJ = ((1/2 : ℂ) • (1 - grading)) * spinJ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [rightJ, grading, spinJ, Matrix.mul_apply, Fin.sum_univ_succ, Fin.succ, Fin.isValue, Matrix.one_apply]

/-- Gamma-four exchanges the two spin blocks with the displayed phase;
this matrix identity alone does not prove the full lattice reflection law. -/
theorem gamma4_exchange : gammaOp 3 * leftJ * (gammaOp 3)ᵀ = rightJ := by
  rw [show gammaOp 3 = !![0,0,1,0; 0,0,0,1; 1,0,0,0; 0,1,0,0] from rfl]
  ext i j
  fin_cases i <;> fin_cases j <;>
    norm_num [rightJ,leftJ,Matrix.mul_apply,Matrix.transpose_apply,
      Fin.sum_univ_succ,Fin.succ,Fin.isValue]

def lowerLocalKernel (Yu Yd : Op (Fin 3)) (H : Pair.V) : Op (SpinIdx × Slot) :=
  rightJ ⊗ₖ cc (coefficient Yu Yd H)

def lowerLatticeKernel {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) (H : YM.Lattice.Site N → Pair.V) : Op (Model N) :=
  jump (Equiv.refl _) (fun x => lowerLocalKernel Yu Yd (H x))

def lowerPair {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) (H : YM.Lattice.Site N → Pair.V) : FC (Model N) :=
  coupl (lowerLatticeKernel Yu Yd H)

def removeInsertion {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) (H : YM.Lattice.Site N → Pair.V) : FC (Model N) :=
  star (lowerPair Yu Yd H)

/-- Finite Taylor polynomial in a creation or annihilation operator; ordering
is retained explicitly and no equality with the ordinary combined exponential
is asserted. -/
def finiteExp {ι : Type*} [LinearOrder ι] [Fintype ι] (z : ℂ) (A : FC ι) : FC ι :=
  ∑ k ∈ Finset.range (Fintype.card ι + 1), (z^k / (k.factorial : ℂ)) • A^k

def bivariateSource {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (z w : ℂ) : FC (Model N) :=
  finiteExp z (createInsertion Yu Yd H) * finiteExp w (removeInsertion Yu Yd H)

def normalSource {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (z : ℂ) : FC (Model N) :=
  bivariateSource Yu Yd H z (star z)

theorem real_source {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (t : ℝ) :
    normalSource Yu Yd H (t : ℂ) = bivariateSource Yu Yd H (t : ℂ) (t : ℂ) := by
  simp [normalSource]

theorem nonzero_local_component :
    localKernel (1 : Op (Fin 3)) 0 Branching.e5
      (0, (0, Sum.inl Branching.a01)) (1, (0, Sum.inl Branching.a23)) = 1 := by
  simp [localKernel, leftJ, cc_apply, coefficient, rearrange, internal, upYukawa,
    Matrix.reindex_apply, Matrix.kroneckerMap_apply, Branching.eps5_table, Branching.upTable,
    Branching.a01, Branching.a23]

#print axioms gamma4_exchange
#print axioms rightJ_projection
#print axioms leftJ_projection
#print axioms nonzero_local_component

theorem eps_continuous (p q : Ten) : Continuous (fun H : Pair.V => Pair.eps H p q) := by
  change Continuous (fun H : Pair.V => (Pair.rows (ExTwo.basisVec p.val.1) (ExTwo.basisVec p.val.2) (ExTwo.basisVec q.val.1) (ExTwo.basisVec q.val.2) H).det)
  unfold Pair.rows
  apply Continuous.matrix_det
  apply continuous_matrix
  intro i j
  fin_cases i <;> simp <;> fun_prop

theorem mix_continuous (p : Ten) (i : F) : Continuous (fun H : Pair.V => Pair.mix H p i) := by
  unfold Pair.mix ExTwo.exterior
  fun_prop

theorem coefficient_continuous (Yu Yd : Op (Fin 3)) : Continuous (coefficient Yu Yd) := by
  apply continuous_matrix
  intro i j
  rcases i with ⟨i,a⟩
  rcases j with ⟨j,b⟩
  cases a <;> cases b <;>
    simp only [coefficient, rearrange, Matrix.reindex_apply, internal, Matrix.fromBlocks_apply₁₁,
      Matrix.fromBlocks_apply₁₂, Matrix.fromBlocks_apply₂₁, Matrix.fromBlocks_apply₂₂,
      Matrix.transpose_apply, upYukawa, downYukawa, Matrix.kroneckerMap_apply,
      Matrix.conjTranspose_apply] <;>
    first | exact continuous_const | exact continuous_const.mul (eps_continuous _ _) |
      exact continuous_const.mul (mix_continuous _ _).star

theorem localKernel_continuous (Yu Yd : Op (Fin 3)) : Continuous (localKernel Yu Yd) := by
  apply continuous_matrix
  rintro ⟨a,i⟩ ⟨b,j⟩
  simp only [localKernel, Matrix.kroneckerMap_apply, cc_apply]
  exact continuous_const.mul ((coefficient_continuous Yu Yd).matrix_elem i j).star

theorem latticeKernel_continuous {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) : Continuous (latticeKernel (N:=N) Yu Yd) := by
  unfold latticeKernel
  exact (jump_cont _).comp (continuous_pi fun x => (localKernel_continuous Yu Yd).comp (continuous_apply x))

theorem creation_continuous {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) : Continuous (createInsertion (N:=N) Yu Yd) :=
  coupl_cont.comp (latticeKernel_continuous Yu Yd)

theorem lowerLocal_continuous (Yu Yd : Op (Fin 3)) : Continuous (lowerLocalKernel Yu Yd) := by
  apply continuous_matrix
  rintro ⟨a,i⟩ ⟨b,j⟩
  simp only [lowerLocalKernel, Matrix.kroneckerMap_apply, cc_apply]
  exact continuous_const.mul ((coefficient_continuous Yu Yd).matrix_elem i j).star

theorem lowerPair_continuous {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) : Continuous (lowerPair (N:=N) Yu Yd) := by
  unfold lowerPair lowerLatticeKernel
  exact coupl_cont.comp ((jump_cont _).comp (continuous_pi fun x => (lowerLocal_continuous Yu Yd).comp (continuous_apply x)))

theorem removal_continuous {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) : Continuous (removeInsertion (N:=N) Yu Yd) :=
  (lowerPair_continuous (N:=N) Yu Yd).star

theorem normalSource_background_continuous {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) (z : ℂ) :
    Continuous (fun H : YM.Lattice.Site N → Pair.V => normalSource Yu Yd H z) := by
  unfold normalSource bivariateSource finiteExp
  have hc := creation_continuous (N:=N) Yu Yd
  have hd := removal_continuous (N:=N) Yu Yd
  fun_prop

#print axioms normalSource_background_continuous

theorem finiteExp_cont {ι : Type*} [LinearOrder ι] [Fintype ι] (A : FC ι) :
    Continuous (fun z : ℂ => finiteExp z A) := by
  unfold finiteExp
  apply continuous_finsetSum
  intro k hk
  exact ((continuous_id.pow k).div_const _).smul continuous_const

theorem bivariateSource_cont {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) :
    Continuous (fun zw : ℂ × ℂ => bivariateSource Yu Yd H zw.1 zw.2) := by
  unfold bivariateSource
  exact ((finiteExp_cont _).comp continuous_fst).mul ((finiteExp_cont _).comp continuous_snd)

theorem bivariateSource_polynomial {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (z w : ℂ) :
    bivariateSource Yu Yd H z w =
      ∑ k ∈ Finset.range (Fintype.card (Model N) + 1),
        ∑ l ∈ Finset.range (Fintype.card (Model N) + 1),
          (z^k * w^l / ((k.factorial : ℂ) * (l.factorial : ℂ))) •
            ((createInsertion Yu Yd H)^k * (removeInsertion Yu Yd H)^l) := by
  unfold bivariateSource finiteExp
  simp only [Finset.sum_mul, Finset.mul_sum, Algebra.smul_mul_assoc, Algebra.mul_smul_comm, Finset.smul_sum, smul_smul]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k hk
  apply Finset.sum_congr rfl
  intro l hl
  congr 1
  ring

#print axioms bivariateSource_polynomial

theorem finiteExp_bound {ι : Type*} [LinearOrder ι] [Fintype ι] (z : ℂ) (A : FC ι) :
    ‖finiteExp z A‖ ≤ ∑ k ∈ Finset.range (Fintype.card ι + 1),
      (‖z‖^k / (k.factorial : ℝ)) * ‖A‖^k := by
  unfold finiteExp
  apply (norm_sum_le _ _).trans
  apply Finset.sum_le_sum
  intro k hk
  rw [norm_smul, norm_div, norm_pow, Complex.norm_natCast]
  exact mul_le_mul_of_nonneg_left (norm_pow_le _ _) (div_nonneg (pow_nonneg (norm_nonneg _) _) (Nat.cast_nonneg _))

theorem bivariateSource_bound {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (z w : ℂ) :
    ‖bivariateSource Yu Yd H z w‖ ≤
      (∑ k ∈ Finset.range (Fintype.card (Model N) + 1), (‖z‖^k / (k.factorial : ℝ)) * ‖createInsertion Yu Yd H‖^k) *
      (∑ k ∈ Finset.range (Fintype.card (Model N) + 1), (‖w‖^k / (k.factorial : ℝ)) * ‖removeInsertion Yu Yd H‖^k) := by
  unfold bivariateSource
  apply (norm_mul_le _ _).trans
  have h1 := finiteExp_bound z (createInsertion Yu Yd H)
  have h2 := finiteExp_bound w (removeInsertion Yu Yd H)
  exact mul_le_mul h1 h2 (norm_nonneg _) (le_trans (norm_nonneg _) h1)

theorem normalSource_zero {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3)) (H : YM.Lattice.Site N → Pair.V) :
    normalSource Yu Yd H 0 = 1 := by
  have hz (A : FC (Model N)) : finiteExp 0 A = 1 := by
    unfold finiteExp
    rw [Finset.sum_eq_single 0]
    · simp
    · intro k _ hk
      simp [zero_pow hk]
    · simp
  simp [normalSource,bivariateSource,hz]

/-- The unmodified release finite-test type accepts an independent physical
Higgs background through this normal-ordered test multiplier. -/
def testedSource {m B : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.CF.Phase.Pack m B → YM.Lattice.Site (YM.CF.Cube.CSide m B) → Pair.V)
    (z : ℂ) (f : YM.CF.RP.Test m B) : YM.CF.RP.Test m B :=
  fun x => f x * normalSource Yu Yd (H x) z

theorem testedSource_zero {m B : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.CF.Phase.Pack m B → YM.Lattice.Site (YM.CF.Cube.CSide m B) → Pair.V)
    (f : YM.CF.RP.Test m B) : testedSource Yu Yd H 0 f = f := by
  funext x
  simp [testedSource,normalSource_zero]

#print axioms bivariateSource_bound
#print axioms finiteExp_bound
#print axioms bivariateSource_cont
theorem rawE_source_zero {m B : YM.Lattice.Side} {c : YM.CF.Phase.Part m B}
    (W : YM.CF.Phase.Scroll m B c) (e β τ k : ℝ) (l : YM.CF.RP.Foot m B)
    (Yu Yd : Op (Fin 3))
    (H : YM.CF.Phase.Pack m B → YM.Lattice.Site (YM.CF.Cube.CSide m B) → Pair.V)
    (f : YM.CF.RP.Test m B) :
    YM.CF.RP.rawE W e β τ k l (testedSource Yu Yd H 0 f) = YM.CF.RP.rawE W e β τ k l f := by
  rw [testedSource_zero]

#print axioms rawE_source_zero
#print axioms testedSource_zero
#print axioms create_cov
#print axioms latticeKernel_cov
#print axioms latticeKernel_skew
#print axioms coefficient_covariant
#print axioms internal_covariant
#print axioms internal_symmetric
end ChiralMass.PhysicalYukawa
