import ChiralMass.FamilyYukawa
import YM.CF.Pastry.Works

/-! Recover every up/down matrix entry from the actual pair-creation
operator by one commutator and one anticommutator. In particular the finite
physical source cannot vanish for a nonzero allowed matrix tuple. -/
set_option autoImplicit false
set_option maxHeartbeats 400000
set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false
noncomputable section
namespace ChiralMass.FamilyYukawa
open YM YM.Lattice YM.CF YM.CF.SU YM.CF.Lat YM.CF.Fock ChiralMass.GenerationLift
open scoped Matrix Kronecker BigOperators Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

/-- Taking two external CAR legs off a Fock operator. -/
def extract {ι : Type*} [LinearOrder ι] [Fintype ι] (i j : ι) (A : FC ι) : FC ι :=
  let B := takeF i * A - A * takeF i
  takeF j * B + B * takeF j

theorem extract_coupl {ι : Type*} [LinearOrder ι] [Fintype ι] (K : Op ι) (hs : Kᵀ = -K) (i j : ι) :
    extract i j (coupl K) = K i j • (1:FC ι) := by
  simp only [extract,pair_pull hs,coupleRow]
  rw [Finset.mul_sum,Finset.sum_mul,← Finset.sum_add_distrib]
  simp_rw [Algebra.mul_smul_comm,Algebra.smul_mul_assoc,← smul_add,mixed]
  simp

def a04 : Ten := ⟨(0,4),by decide⟩

variable {n : ℕ} [NeZero n] {l : Side}

theorem read_down (Yu Yd : Op (Fin n)) (i j : Fin n) :
    coefficient Yu Yd Branching.e5 (i,Sum.inr 0) (j,Sum.inl a04) = -Yd i j := by
  change downYukawa Yd Branching.e5 (i,0) (j,a04) = -Yd i j
  rw [Branching.down_all_components]
  simp [a04]

private theorem lattice_skew {J : Op SpinIdx} (hJ : Jᵀ = -J) (Yu Yd : Op (Fin n)) (hY : Yuᵀ = Yu)
    (H : Site l → Pair.V) : (latticeKernel J Yu Yd H)ᵀ = -latticeKernel J Yu Yd H := by
  ext ⟨x,i⟩ ⟨y,j⟩
  by_cases h : x=y
  · subst y
    simp only [latticeKernel,Matrix.transpose_apply,jump_apply,Equiv.refl_apply,ite_true,Matrix.neg_apply]
    exact Matrix.ext_iff.mpr (spinKernel_skew hJ Yu Yd hY (H x)) _ _
  · simp [latticeKernel,jump_apply,h,Ne.symm h]

def upLegs (x : Site l) (i j : Fin n) : ModelN n l × ModelN n l :=
  ((x,0,i,Sum.inl Branching.a01),(x,1,j,Sum.inl Branching.a23))

def downLegs (x : Site l) (i j : Fin n) : ModelN n l × ModelN n l :=
  ((x,0,i,Sum.inr 0),(x,1,j,Sum.inl a04))

theorem create_read_up (Yu Yd : Op (Fin n)) (hY : Yuᵀ=Yu) (x : Site l) (i j : Fin n) :
    extract (upLegs x i j).1 (upLegs x i j).2 (createInsertion Yu Yd (fun _ => Branching.e5)) =
      star (Yu i j) • (1:FC (ModelN n l)) := by
  unfold createInsertion paired
  rw [extract_coupl _ (lattice_skew PhysicalYukawa.leftJ_skew Yu Yd hY _)]
  simp [upLegs,latticeKernel,jump_apply,spinKernel,PhysicalYukawa.leftJ,cc_apply,Matrix.kroneckerMap_apply,read_up]

theorem create_read_down (Yu Yd : Op (Fin n)) (hY : Yuᵀ=Yu) (x : Site l) (i j : Fin n) :
    extract (downLegs x i j).1 (downLegs x i j).2 (createInsertion Yu Yd (fun _ => Branching.e5)) =
      -star (Yd i j) • (1:FC (ModelN n l)) := by
  unfold createInsertion paired
  rw [extract_coupl _ (lattice_skew PhysicalYukawa.leftJ_skew Yu Yd hY _)]
  simp [downLegs,latticeKernel,jump_apply,spinKernel,PhysicalYukawa.leftJ,cc_apply,Matrix.kroneckerMap_apply,read_down]

/-- The lower adjoint-removal pair commutes with an annihilator. Therefore
the two-leg extraction sees the same physical coefficient in the full
first-order real Yukawa insertion as in its upper creation part. -/
theorem extract_physical (Yu Yd : Op (Fin n)) (H : Site l → Pair.V) (i j : ModelN n l) :
    extract i j (createInsertion Yu Yd H + removeInsertion Yu Yd H) =
      extract i j (createInsertion Yu Yd H) := by
  have h : takeF i * removeInsertion Yu Yd H = removeInsertion Yu Yd H * takeF i := by
    have he := congrArg star (put_coupl i (latticeKernel PhysicalYukawa.rightJ Yu Yd H))
    simpa only [takeF,removeInsertion,paired,star_mul] using he.symm
  have hb : takeF i * (createInsertion Yu Yd H + removeInsertion Yu Yd H) -
      (createInsertion Yu Yd H + removeInsertion Yu Yd H) * takeF i =
      takeF i * createInsertion Yu Yd H - createInsertion Yu Yd H * takeF i := by
    rw [mul_add,add_mul,h]
    abel
  simp only [extract,hb]

/-- The actual finite Fock matrix is a faithful test of the two coupling
matrices, even across different generations. -/
theorem nonzero_creation (Yu Yd : Op (Fin n)) (hY : Yuᵀ=Yu) (hne : Yu≠0 ∨ Yd≠0) :
    createInsertion (l:=l) Yu Yd (fun _ => Branching.e5) ≠ 0 := by
  intro h
  have zero_extract (i j : ModelN n l) : extract i j (0 : FC (ModelN n l)) = 0 := by simp [extract]
  have pick (c : ℂ) (e : c • (1:FC (ModelN n l))=0) : c=0 := by
    have z := congrArg (fun M : FC (ModelN n l) => M ∅ ∅) e
    simpa using z
  rcases hne with hu|hd
  · apply hu
    ext i j
    have e := create_read_up Yu Yd hY (0:Site l) i j
    rw [h,zero_extract] at e
    exact star_eq_zero.mp (pick _ e.symm)
  · apply hd
    ext i j
    have e := create_read_down Yu Yd hY (0:Site l) i j
    rw [h,zero_extract] at e
    exact star_eq_zero.mp (neg_eq_zero.mp (pick _ e.symm))

/-- The extraction norm costs at most four, independently of the number of
modes, sites, or generations. -/
theorem norm_extract {ι : Type*} [LinearOrder ι] [Fintype ι] (i j : ι) (A : FC ι) :
    ‖extract i j A‖ ≤ 4*‖A‖ := by
  have ht (k : ι) : ‖takeF k‖ ≤ 1 := by
    have h := Pastry.tag_size ({k}:Finset ι)
    rw [Pastry.poke,Pastry.Poly.tag_once] at h
    change ‖put k‖ ≤ 1 at h
    simpa only [takeF,norm_star] using h
  have hL (k : ι) (B : FC ι) : ‖takeF k*B‖ ≤ ‖B‖ :=
    (norm_mul_le ..).trans ((mul_le_mul_of_nonneg_right (ht k) (norm_nonneg _)).trans_eq (one_mul _))
  have hR (k : ι) (B : FC ι) : ‖B*takeF k‖ ≤ ‖B‖ :=
    (norm_mul_le ..).trans ((mul_le_mul_of_nonneg_left (ht k) (norm_nonneg _)).trans_eq (mul_one _))
  let B := takeF i*A-A*takeF i
  have hb : ‖B‖ ≤ ‖A‖+‖A‖ := (norm_sub_le ..).trans (add_le_add (hL i A) (hR i A))
  have h : ‖extract i j A‖ ≤ ‖B‖+‖B‖ := (norm_add_le ..).trans (add_le_add (hL j B) (hR j B))
  linarith

/-- Any chosen bare matrix entry gives a cutoff-independent operator-norm
lower test at the specified unit Higgs background. -/
theorem fixed_field_bound (Yu Yd : Op (Fin n)) (hY : Yuᵀ = Yu) (x : Site l) (i j : Fin n) :
    let H : Site l → Pair.V := fun _ => Branching.e5
    let V := createInsertion Yu Yd H + removeInsertion Yu Yd H
    ‖Yu i j‖ ≤ 4*‖V‖ ∧ ‖Yd i j‖ ≤ 4*‖V‖ := by
  intro H V
  have hu := norm_extract (upLegs x i j).1 (upLegs x i j).2 V
  have hd := norm_extract (downLegs x i j).1 (downLegs x i j).2 V
  dsimp only [V,H] at hu hd
  rw [extract_physical,create_read_up Yu Yd hY,norm_smul,norm_star,norm_one,mul_one] at hu
  rw [extract_physical,create_read_down Yu Yd hY,norm_smul,norm_neg,norm_star,norm_one,mul_one] at hd
  exact ⟨hu,hd⟩

private theorem eps_last (H : Pair.V) : Pair.eps H Branching.a01 Branching.a23 = H 4 := by
  change (Pair.rows (ExTwo.basisVec 0) (ExTwo.basisVec 1) (ExTwo.basisVec 2)
    (ExTwo.basisVec 3) H).det = H 4
  have h : Pair.rows (ExTwo.basisVec 0) (ExTwo.basisVec 1) (ExTwo.basisVec 2)
      (ExTwo.basisVec 3) H = (1 : Op F).updateRow 4 H := by
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  rw [h]
  have he : (∑ k, H k • (1:Op F) k) = H := by
    funext j
    simp [Finset.sum_apply, Pi.smul_apply, Matrix.one_apply, smul_eq_mul]
  simpa only [he, Matrix.det_one, smul_eq_mul, mul_one] using Matrix.det_updateRow_sum (1:Op F) 4 H

private theorem up_component (Yu Yd : Op (Fin n)) (H : Pair.V) (i j : Fin n) :
    coefficient Yu Yd H (i,Sum.inl Branching.a01) (j,Sum.inl Branching.a23) = Yu i j*H 4 := by
  change upYukawa Yu H (i,Branching.a01) (j,Branching.a23) = Yu i j*H 4
  simp [upYukawa,Matrix.kroneckerMap_apply,eps_last]

private theorem down_component (Yu Yd : Op (Fin n)) (H : Pair.V) (i j : Fin n) :
    coefficient Yu Yd H (i,Sum.inr 0) (j,Sum.inl a04) = -(Yd i j*star (H 4)) := by
  change downYukawa Yd H (i,0) (j,a04) = -(Yd i j*star (H 4))
  simp [downYukawa,Matrix.kroneckerMap_apply,Matrix.conjTranspose_apply,Pair.mix,ExTwo.exterior,
    ExTwo.basisVec,Pi.single_apply,a04]

/-- The two actual CAR legs recover the local scalar component multiplying
an arbitrary pair of matrix entries at an arbitrary Higgs configuration. -/
theorem field_readouts (Yu Yd : Op (Fin n)) (hY : Yuᵀ=Yu) (H : Site l → Pair.V)
    (x : Site l) (i j : Fin n) :
    let V := createInsertion Yu Yd H + removeInsertion Yu Yd H
    extract (upLegs x i j).1 (upLegs x i j).2 V = star (Yu i j * H x 4) • (1:FC (ModelN n l)) ∧
    extract (downLegs x i j).1 (downLegs x i j).2 V = -star (Yd i j * star (H x 4)) • (1:FC (ModelN n l)) := by
  dsimp only
  constructor
  · rw [extract_physical]
    unfold createInsertion paired
    rw [extract_coupl _ (lattice_skew PhysicalYukawa.leftJ_skew Yu Yd hY _)]
    simp [upLegs,latticeKernel,jump_apply,spinKernel,PhysicalYukawa.leftJ,cc_apply,Matrix.kroneckerMap_apply,up_component]
  · rw [extract_physical]
    unfold createInsertion paired
    rw [extract_coupl _ (lattice_skew PhysicalYukawa.leftJ_skew Yu Yd hY _)]
    simp [downLegs,latticeKernel,jump_apply,spinKernel,PhysicalYukawa.leftJ,cc_apply,Matrix.kroneckerMap_apply,down_component]

/-- These lower tests hold pointwise, including for the fluctuating scalar.
The exceptional hyperplane H_x,4=0 has zero ordinary scalar measure. -/
theorem fluctuating_field_bound (Yu Yd : Op (Fin n)) (hY : Yuᵀ=Yu) (H : Site l → Pair.V)
    (x : Site l) (i j : Fin n) :
    let V := createInsertion Yu Yd H + removeInsertion Yu Yd H
    ‖Yu i j‖ * ‖H x 4‖ ≤ 4*‖V‖ ∧ ‖Yd i j‖ * ‖H x 4‖ ≤ 4*‖V‖ := by
  intro V
  obtain ⟨hu,hd⟩ := field_readouts Yu Yd hY H x i j
  have u := norm_extract (upLegs x i j).1 (upLegs x i j).2 V
  have d := norm_extract (downLegs x i j).1 (downLegs x i j).2 V
  dsimp only [V] at u d
  rw [hu,norm_smul,norm_star,norm_one,mul_one,norm_mul] at u
  rw [hd,norm_smul,norm_neg,norm_star,norm_one,mul_one,norm_mul,norm_star] at d
  exact ⟨u,d⟩

end ChiralMass.FamilyYukawa
#print axioms ChiralMass.FamilyYukawa.extract_coupl
#print axioms ChiralMass.FamilyYukawa.create_read_up
#print axioms ChiralMass.FamilyYukawa.create_read_down
#print axioms ChiralMass.FamilyYukawa.nonzero_creation
#print axioms ChiralMass.FamilyYukawa.extract_physical
#print axioms ChiralMass.FamilyYukawa.fixed_field_bound
#print axioms ChiralMass.FamilyYukawa.field_readouts
#print axioms ChiralMass.FamilyYukawa.fluctuating_field_bound
