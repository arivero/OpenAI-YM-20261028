import ChiralMass.PhysicalYukawa
set_option autoImplicit false
set_option linter.unusedSimpArgs false
noncomputable section
namespace ChiralMass.PhysicalYukawa
open YM YM.CF YM.CF.SU YM.CF.Lat YM.CF.Fock
open scoped Matrix Kronecker BigOperators Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

theorem eps_smul (c : ℂ) (H : Pair.V) (p q : Ten) : Pair.eps (c • H) p q = c * Pair.eps H p q := by
  let M := Pair.rows (ExTwo.basisVec p.val.1) (ExTwo.basisVec p.val.2) (ExTwo.basisVec q.val.1) (ExTwo.basisVec q.val.2) H
  have e : Pair.rows (ExTwo.basisVec p.val.1) (ExTwo.basisVec p.val.2) (ExTwo.basisVec q.val.1) (ExTwo.basisVec q.val.2) (c • H) = M.updateRow 4 (c • H) := by
    ext i j
    fin_cases i <;> rfl
  have he : M.updateRow 4 H = M := by
    ext i j
    fin_cases i <;> rfl
  change (Pair.rows _ _ _ _ (c • H)).det = c * (Pair.rows _ _ _ _ H).det
  rw [e, Matrix.det_updateRow_smul, he]

theorem mix_smul (c : ℂ) (H : Pair.V) (p : Ten) (i : F) : Pair.mix (c • H) p i = c * Pair.mix H p i := by
  simp [Pair.mix, ExTwo.exterior, Pi.smul_apply, smul_eq_mul]
  ring

theorem coefficient_rsmul (Yu Yd : Op (Fin 3)) (H : Pair.V) (r : ℝ) :
    coefficient Yu Yd ((r : ℂ) • H) = (r : ℂ) • coefficient Yu Yd H := by
  have hr : (r • H : Pair.V) = (r : ℂ) • H := by
    funext i
    simp [Pi.smul_apply, RCLike.real_smul_eq_coe_smul]
  have es (p q : Ten) : Pair.eps (r • H) p q = (r : ℂ) * Pair.eps H p q := by
    rw [hr]
    exact eps_smul (r : ℂ) H p q
  have ms (p : Ten) (i : F) : Pair.mix (r • H) p i = (r : ℂ) * Pair.mix H p i := by
    rw [hr]
    exact mix_smul (r : ℂ) H p i
  ext ⟨i,a⟩ ⟨j,b⟩
  cases a <;> cases b <;>
    simp [coefficient, rearrange, Matrix.reindex_apply, internal, upYukawa, downYukawa,
      Matrix.kroneckerMap_apply, Matrix.conjTranspose_apply, es, ms,
      smul_eq_mul, mul_comm, mul_left_comm, mul_assoc]

theorem local_rsmul (Yu Yd : Op (Fin 3)) (H : Pair.V) (r : ℝ) :
    localKernel Yu Yd ((r : ℂ) • H) = (r : ℂ) • localKernel Yu Yd H := by
  rw [localKernel, coefficient_rsmul, cc_smul, localKernel]
  simp [Matrix.kronecker_smul]

theorem lattice_rsmul {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (r : ℝ) :
    latticeKernel Yu Yd (fun x => (r : ℂ) • H x) = (r : ℂ) • latticeKernel Yu Yd H := by
  ext ⟨x,i⟩ ⟨y,j⟩
  by_cases h : x=y
  · subst y
    simp only [latticeKernel, jump_apply, Equiv.refl_apply, ite_true, Matrix.smul_apply]
    exact congrArg (fun M : Op (SpinIdx × Slot) => M i j) (local_rsmul Yu Yd (H x) r)
  · simp [latticeKernel, jump_apply, h, Ne.symm h]

theorem create_rsmul {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (r : ℝ) :
    createInsertion Yu Yd (fun x => (r : ℂ) • H x) = (r : ℂ) • createInsertion Yu Yd H := by
  unfold createInsertion
  rw [lattice_rsmul]
  unfold coupl squareP
  simp [Finset.smul_sum, smul_smul, mul_comm, mul_left_comm, mul_assoc]

theorem lowerLocal_rsmul (Yu Yd : Op (Fin 3)) (H : Pair.V) (r : ℝ) :
    lowerLocalKernel Yu Yd ((r : ℂ) • H) = (r : ℂ) • lowerLocalKernel Yu Yd H := by
  rw [lowerLocalKernel, coefficient_rsmul, cc_smul, lowerLocalKernel]
  simp [Matrix.kronecker_smul]

theorem lowerLattice_rsmul {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (r : ℝ) :
    lowerLatticeKernel Yu Yd (fun x => (r : ℂ) • H x) = (r : ℂ) • lowerLatticeKernel Yu Yd H := by
  ext ⟨x,i⟩ ⟨y,j⟩
  by_cases h : x=y
  · subst y
    simp only [lowerLatticeKernel, jump_apply, Equiv.refl_apply, ite_true, Matrix.smul_apply]
    exact congrArg (fun M : Op (SpinIdx × Slot) => M i j) (lowerLocal_rsmul Yu Yd (H x) r)
  · simp [lowerLatticeKernel, jump_apply, h, Ne.symm h]

theorem lowerPair_rsmul {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (r : ℝ) :
    lowerPair Yu Yd (fun x => (r : ℂ) • H x) = (r : ℂ) • lowerPair Yu Yd H := by
  unfold lowerPair
  rw [lowerLattice_rsmul]
  unfold coupl squareP
  simp [Finset.smul_sum, smul_smul, mul_comm, mul_left_comm, mul_assoc]

theorem remove_rsmul {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (r : ℝ) :
    removeInsertion Yu Yd (fun x => (r : ℂ) • H x) = (r : ℂ) • removeInsertion Yu Yd H := by
  unfold removeInsertion
  rw [lowerPair_rsmul, star_smul]
  simp

#print axioms remove_rsmul
#print axioms create_rsmul
#print axioms coefficient_rsmul
#print axioms eps_smul
end ChiralMass.PhysicalYukawa
