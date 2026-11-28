import ChiralMass.GenerationPhase
import Mathlib.Analysis.CStarAlgebra.Hom
set_option autoImplicit false
noncomputable section
namespace ChiralMass.GenerationBlocks
open YM YM.CF YM.CF.SU YM.CF.Lat YM.Lattice Matrix ChiralMass.GenerationLift ChiralMass.GenerationPhase
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator Topology Kronecker BigOperators
attribute [local instance] opCStarAlgebra

/-- Reorder the actual site-spin-generation-color space by generation. -/
def blockEquiv (n : ℕ) (L : Side) : (Fin n × Tx L Sheet) ≃ Tx L (Slots n) where
  toFun q := (q.2.1,q.2.2.1,q.1,q.2.2.2)
  invFun q := (q.2.2.1,q.1,q.2.1,q.2.2.2)
  left_inv := by rintro ⟨a,x,s,c⟩; rfl
  right_inv := by rintro ⟨x,s,a,c⟩; rfl

def singleMatter : E →* UNI Sheet where
  toFun g := ⟨each (fund g), each_mem g⟩
  map_one' := by apply Subtype.ext; exact each_one
  map_mul' a b := by apply Subtype.ext; change each (fund (a*b)) = _; rw [fund_mul,each_mul]; rfl

/-- The actual Wilson shift is an identical block for each generation. -/
theorem shift_block (n : ℕ) (L : Side) (U : Bkg L) (cut : Site L) (a : Axis) :
    shift (generationMatter n) U cut a =
      Matrix.reindex (blockEquiv n L) (blockEquiv n L)
        (replicate n (shift singleMatter U cut a)) := by
  ext ⟨x,s,i,c⟩ ⟨y,t,j,d⟩
  simp only [shift,jump_apply, hop,color, generationMatter, representation,
    replicate, Matrix.reindex_apply, Matrix.submatrix_apply,blockEquiv,Equiv.coe_fn_mk,
    Equiv.symm_mk,Matrix.kronecker_apply,Matrix.one_apply,Matrix.smul_apply,
    singleMatter]
  by_cases h : x + step a = y <;> by_cases hij : i=j <;> by_cases hst : s=t <;>
    simp [advance,h,hij,hst]


theorem spin_block (n : ℕ) (L : Side) (A : Op SpinIdx) :
    spin L (Slots n) A = Matrix.reindex (blockEquiv n L) (blockEquiv n L)
      (replicate n (spin L Sheet A)) := by
  ext ⟨x,s,i,c⟩ ⟨y,t,j,d⟩
  simp only [spin,jump_apply,replicate,Matrix.reindex_apply,Matrix.submatrix_apply,blockEquiv,
    Equiv.coe_fn_mk,Equiv.symm_mk,Matrix.kronecker_apply,Matrix.one_apply]
  by_cases h : x=y <;> by_cases hij : i=j <;> by_cases hcd : c=d <;>
    simp [h,hij,hcd]


def blockMap (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) : Op (Tx L (Slots n)) :=
  Matrix.reindex (blockEquiv n L) (blockEquiv n L) (replicate n A)

lemma blockMap_one (n : ℕ) (L : Side) : blockMap n L 1 = 1 := by
  unfold blockMap
  rw [replicate_one]
  exact map_one (Matrix.reindexAlgEquiv ℝ ℂ (blockEquiv n L))

lemma blockMap_add (n : ℕ) (L : Side) (A B : Op (Tx L Sheet)) :
    blockMap n L (A+B) = blockMap n L A + blockMap n L B := by
  unfold blockMap
  rw [replicate_add]
  exact map_add (Matrix.reindexAlgEquiv ℝ ℂ (blockEquiv n L)) _ _

lemma blockMap_mul (n : ℕ) (L : Side) (A B : Op (Tx L Sheet)) :
    blockMap n L (A*B) = blockMap n L A * blockMap n L B := by
  unfold blockMap
  rw [replicate_mul]
  exact map_mul (Matrix.reindexAlgEquiv ℝ ℂ (blockEquiv n L)) _ _

lemma blockMap_smul (n : ℕ) (L : Side) (r : ℝ) (A : Op (Tx L Sheet)) :
    blockMap n L (r • A) = r • blockMap n L A := by
  unfold blockMap
  rw [replicate_smul]
  exact map_smul (Matrix.reindexAlgEquiv ℝ ℂ (blockEquiv n L)) _ _

lemma blockMap_star (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) :
    blockMap n L (star A) = star (blockMap n L A) := by
  ext a b
  simp only [blockMap,replicate,Matrix.reindex_apply,Matrix.submatrix_apply,Matrix.star_apply]
  have h := congrArg (fun M : Op (Fin n × Tx L Sheet) =>
    M ((blockEquiv n L).symm a) ((blockEquiv n L).symm b)) (op_star_kron (1 : Op (Fin n)) A)
  simpa only [star_one, Matrix.star_apply] using h.symm



lemma blockMap_neg (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) :
    blockMap n L (-A) = -blockMap n L A := by
  have h := blockMap_smul n L (-1) A
  simpa using h

lemma blockMap_sub (n : ℕ) (L : Side) (A B : Op (Tx L Sheet)) :
    blockMap n L (A-B) = blockMap n L A - blockMap n L B := by
  simp only [sub_eq_add_neg, blockMap_add, blockMap_neg]

lemma blockMap_sum (n : ℕ) (L : Side) (A : Fin 4 → Op (Tx L Sheet)) :
    blockMap n L (∑ i, A i) = ∑ i, blockMap n L (A i) := by
  classical
  let f : Op (Tx L Sheet) →ₗ[ℝ] Op (Tx L (Slots n)) :=
    { toFun := blockMap n L, map_add' := blockMap_add n L, map_smul' := blockMap_smul n L }
  exact map_sum f _ _

theorem frameH_block (n : ℕ) (L : Side) (U : Bkg L) (cut : Site L) :
    (frame (generationMatter n) U cut).H =
      blockMap n L (frame singleMatter U cut).H := by
  unfold WilsonFrame.H WilsonFrame.H0 WilsonFrame.inc WilsonFrame.lap WilsonFrame.diff
  simp only [blockMap_mul,blockMap_add,blockMap_neg,blockMap_sum,blockMap_one,
    blockMap_smul,blockMap_sub,blockMap_star]
  congr 1
  · exact spin_block n L grading
  · congr 1
    apply Finset.sum_congr rfl
    intro i _
    change 1 - (1/2 : ℝ) • (shift (generationMatter n) U cut i + star (shift (generationMatter n) U cut i)) +
        spin L (Slots n) (gammaOp i) * ((1/2 : ℝ) • (shift (generationMatter n) U cut i - star (shift (generationMatter n) U cut i))) =
      1 - (1/2 : ℝ) • (blockMap n L (shift singleMatter U cut i) + star (blockMap n L (shift singleMatter U cut i))) +
        blockMap n L (spin L Sheet (gammaOp i)) * ((1/2 : ℝ) • (blockMap n L (shift singleMatter U cut i) - star (blockMap n L (shift singleMatter U cut i))))
    rw [shift_block n L U cut i, spin_block n L (gammaOp i)]
    rfl


def blockMapLinear (n : ℕ) (L : Side) : Op (Tx L Sheet) →ₗ[ℝ] Op (Tx L (Slots n)) where
  toFun := blockMap n L
  map_add' := blockMap_add n L
  map_smul' := blockMap_smul n L

lemma blockMap_pow (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) (k : ℕ) :
    blockMap n L (A^k) = (blockMap n L A)^k := by
  induction k with
  | zero => simp [blockMap_one]
  | succ k ih => rw [pow_succ, blockMap_mul, ih, pow_succ]

lemma blockMap_slack (n : ℕ) [NeZero n] (L : Side) (A : Op (Tx L Sheet)) :
    slack (blockMap n L A) = blockMap n L (slack A) := by
  unfold slack
  rw [blockMap_sub,blockMap_one,blockMap_smul,blockMap_pow]

lemma blockMap_rsTerm (n : ℕ) [NeZero n] (L : Side) (A : Op (Tx L Sheet)) (k : ℕ) :
    rsTerm (blockMap n L A) k = blockMap n L (rsTerm A k) := by
  unfold rsTerm
  rw [blockMap_smul, blockMap_pow, ← blockMap_slack]

/-- Exact naturality of the released analytic occupied projector under
site-spin-generation reindexing and n-fold block replication. -/
theorem projector_block (n : ℕ) [NeZero n] (L : Side) (A : Op (Tx L Sheet))
    (hA : Safe A) (hB : Safe (blockMap n L A)) :
    projector (blockMap n L A) = blockMap n L (projector A) := by
  have ha : ‖slack A‖ < 1 := hA.good.trans_lt rho_lt
  have hb : ‖slack (blockMap n L A)‖ < 1 := hB.good.trans_lt rho_lt
  let K := blockMapLinear n L
  have hm := (rs_sum ha).map K K.continuous_of_finiteDimensional
  have hs : rsEval (blockMap n L A) = blockMap n L (rsEval A) := by
    apply (rs_sum hb).unique
    convert hm using 1
    · funext k
      exact blockMap_rsTerm n L A k
    · rfl
  unfold projector polarity
  rw [hs,blockMap_smul,blockMap_add,blockMap_one,blockMap_mul,blockMap_smul]

/-- The actual n-copy occupied projector is the block replica of the
one-copy occupied projector, provided both released plaquette caps hold. -/
theorem occupied_block (n : ℕ) [NeZero n] (L : Side) (U : Bkg L) (cut : Site L)
    (h1 : PlaqBound singleMatter U (1/60))
    (hn : PlaqBound (generationMatter n) U (1/60)) :
    projector (frame (generationMatter n) U cut).H =
      blockMap n L (projector (frame singleMatter U cut).H) := by
  rw [frameH_block]
  exact projector_block n L _ (band singleMatter U cut h1) (by
    rw [← frameH_block n L U cut]
    exact band (generationMatter n) U cut hn)


def singlePairField {L : Side} (v : Site L → Vect) : Op (Tx L Sheet) :=
  jump (Equiv.refl _) (fun x => spinJ ⊗ₖ Pair.pairM (v x).ofLp)

theorem pairingField_block (n : ℕ) (L : Side) (v : Site L → Vect) :
    pairingField n v = blockMap n L (singlePairField v) := by
  ext ⟨x,s,i,c⟩ ⟨y,t,j,d⟩
  simp only [pairingField, GenerationLift.localPair, pairing, singlePairField, blockMap, replicate,
    Matrix.reindex_apply, Matrix.submatrix_apply, blockEquiv, Equiv.coe_fn_mk,
    Equiv.symm_mk, jump_apply, Equiv.refl_apply, Matrix.kronecker_apply, Matrix.one_apply]
  by_cases h : x=y <;> by_cases hij : i=j <;> simp [h,hij]


/-- Reindexing preserves the exact complex trace. -/
lemma reindex_trace (n : ℕ) (L : Side) (A : Op (Fin n × Tx L Sheet)) :
    (Matrix.reindex (blockEquiv n L) (blockEquiv n L) A).trace = A.trace := by
  unfold Matrix.trace
  simp only [Matrix.reindex_apply]
  exact (blockEquiv n L).symm.sum_comp (fun i => A i i)

lemma blockMap_trace (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) :
    (blockMap n L A).trace = (n:ℂ) * A.trace := by
  unfold blockMap replicate
  rw [reindex_trace, Matrix.trace_kronecker,Matrix.trace_one]
  simp

lemma blockMap_inv (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) (h : IsUnit A) :
    (blockMap n L A)⁻¹ = blockMap n L A⁻¹ := by
  apply Matrix.inv_eq_left_inv
  rw [← blockMap_mul, (YM.CF.Fock.live h).2, blockMap_one]

lemma blockMap_beam (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) (t : ℂ) :
    YM.CF.Fock.beam (blockMap n L A) t = blockMap n L (YM.CF.Fock.beam A t) := by
  unfold YM.CF.Fock.beam blockMap
  rw [replicate_add, replicate_one]
  have hf : replicate n (t • A) = t • replicate n A := by
    unfold replicate
    exact Matrix.kronecker_smul _ _ _
  rw [hf]
  ext a b
  simp only [Matrix.reindex_apply, Matrix.submatrix_apply, Matrix.add_apply, Matrix.smul_apply]
  by_cases h : a=b
  · subst b
    simp
  · have he : (blockEquiv n L).symm a ≠ (blockEquiv n L).symm b := fun h' => h ((blockEquiv n L).symm.injective h')
    simp [h, he]

theorem invoice_block (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) (h : ‖A‖ < 1) :
    YM.CF.Fock.invoice (blockMap n L A) = (n:ℂ) * YM.CF.Fock.invoice A := by
  unfold YM.CF.Fock.invoice
  rw [← intervalIntegral.integral_const_mul]
  apply intervalIntegral.integral_congr
  intro t ht
  have hu := YM.CF.Fock.beam_active h t ht
  unfold YM.CF.Fock.slope
  rw [blockMap_beam,blockMap_inv n L _ hu, ← blockMap_mul,blockMap_trace]


lemma blockMap_cc (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) :
    cc (blockMap n L A) = blockMap n L (cc A) := by
  ext a b
  simp only [cc_apply,blockMap,replicate,Matrix.reindex_apply,Matrix.submatrix_apply]
  have h := congrArg (fun M : Op (Fin n × Tx L Sheet) =>
    M ((blockEquiv n L).symm a) ((blockEquiv n L).symm b))
      (op_cc_kron (1 : Op (Fin n)) A)
  simpa only [cc_one,cc_apply] using h

lemma blockMap_body (n : ℕ) (L : Side) (P A : Op (Tx L Sheet)) :
    YM.CF.Fock.body (blockMap n L P) (blockMap n L A) = blockMap n L (YM.CF.Fock.body P A) := by
  unfold YM.CF.Fock.body
  rw [blockMap_cc, ← blockMap_mul, ← blockMap_mul]

lemma blockMap_stage (n : ℕ) (L : Side) (P A : Op (Tx L Sheet)) :
    YM.CF.Fock.stage (blockMap n L P) (blockMap n L A) = blockMap n L (YM.CF.Fock.stage P A) := by
  unfold YM.CF.Fock.stage
  rw [← blockMap_one n L, ← blockMap_sub,blockMap_body,blockMap_body,← blockMap_add]

lemma blockMap_relay (n : ℕ) (L : Side) (P A C : Op (Tx L Sheet))
    (h : IsUnit (YM.CF.Fock.stage P A)) :
    YM.CF.Fock.relay (blockMap n L P) (blockMap n L A) (blockMap n L C) =
      blockMap n L (YM.CF.Fock.relay P A C) := by
  unfold YM.CF.Fock.relay
  rw [blockMap_body,blockMap_stage,blockMap_inv n L _ h,← blockMap_mul,
    ← blockMap_one n L, ← blockMap_sub, ← blockMap_add]

theorem spark_block (n : ℕ) (L : Side) (P A C : Op (Tx L Sheet))
    (h : IsUnit (YM.CF.Fock.stage P A)) (hsmall : ‖YM.CF.Fock.relay P A C - 1‖ < 1) :
    YM.CF.Fock.spark (blockMap n L P) (blockMap n L A) (blockMap n L C) =
      (n : ℂ) * YM.CF.Fock.spark P A C := by
  unfold YM.CF.Fock.spark
  rw [blockMap_relay n L P A C h, ← blockMap_one n L, ← blockMap_sub,
    invoice_block n L _ hsmall]
  ring


/-- Every repeated block has operator norm no larger than the full
replica, by testing vectors supported in the first generation. -/
lemma norm_single_le_replicate (n : ℕ) [NeZero n] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Op ι) : ‖A‖ ≤ ‖replicate n A‖ := by
  rw [← Matrix.l2_opNorm_toEuclideanCLM]
  apply ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg _)
  intro v
  let w : Ket (Fin n × ι) := WithLp.toLp 2 (fun p => if p.1 = 0 then v.ofLp p.2 else 0)
  have hw : ‖w‖ = ‖v‖ := by
    apply (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq, Fintype.sum_prod_type]
    rw [Finset.sum_eq_single (0 : Fin n)]
    · simp [w]
    · intro b _ hb
      simp [w,hb]
    · simp
  have he : ‖acts A v‖ ≤ ‖acts (replicate n A) w‖ := by
    rw [← sq_le_sq₀ (norm_nonneg _) (norm_nonneg _), EuclideanSpace.norm_sq_eq,
      EuclideanSpace.norm_sq_eq, Fintype.sum_prod_type]
    apply (Finset.single_le_sum (s:=Finset.univ) (f:=fun i : Fin n => ∑ j : ι, ‖(acts (replicate n A) w).ofLp (i,j)‖^2)
      (fun i _ => Finset.sum_nonneg fun _ _ => sq_nonneg _) (Finset.mem_univ 0)).trans'
    apply Finset.sum_le_sum
    intro j _
    apply le_of_eq
    congr 1
    rw [act_at,act_at]
    simp [replicate, Matrix.mulVec, dotProduct, Matrix.one_apply, Fintype.sum_prod_type, w]
  calc
    ‖acts A v‖ ≤ ‖acts (replicate n A) w‖ := he
    _ ≤ ‖replicate n A‖ * ‖w‖ := by
      simpa only [acts, Matrix.l2_opNorm_toEuclideanCLM] using (acts (replicate n A)).le_opNorm w
    _ = _ := by rw [hw]


theorem norm_replicate (n : ℕ) [NeZero n] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (A : Op ι) : ‖replicate n A‖ = ‖A‖ :=
  le_antisymm (replicas_bound (X:=Fin n) A) (norm_single_le_replicate n A)

theorem plaquette_bound_equiv (n : ℕ) [NeZero n] (L : Side) (U : Bkg L) (ε : ℝ) :
    PlaqBound (generationMatter n) U ε ↔ PlaqBound singleMatter U ε := by
  unfold PlaqBound
  constructor <;> intro h x i j hij
  · have hh := h x i j hij
    change ‖replicate n (each (fund (travel U x (square i j)))) - 1‖ ≤ ε at hh
    rw [← replicate_one (ι:=Sheet) n, ← replicate_sub, norm_replicate] at hh
    exact hh
  · have hh := h x i j hij
    change ‖replicate n (each (fund (travel U x (square i j)))) - 1‖ ≤ ε
    rw [← replicate_one (ι:=Sheet) n, ← replicate_sub, norm_replicate]
    exact hh


/-- The actual local unsquared log increments on the same lattice and
background have an exact 3:n relation, with no root extraction. -/
theorem actual_spark_three_relation (n : ℕ) [NeZero n] (L : Side)
    (U : Bkg L) (cut : Site L) (v w : Site L → Vect)
    (hcap : PlaqBound matter U (1/60))
    (hstage : IsUnit (YM.CF.Fock.stage (projector (frame singleMatter U cut).H) (singlePairField v)))
    (hsmall : ‖YM.CF.Fock.relay (projector (frame singleMatter U cut).H)
      (singlePairField v) (singlePairField w) - 1‖ < 1) :
    (3:ℂ) * YM.CF.Fock.spark (GenerationLift.occ n cut U) (pairingField n v) (pairingField n w) =
      (n:ℂ) * YM.CF.Fock.spark (GenerationLift.occ 3 cut U) (pairingField 3 v) (pairingField 3 w) := by
  have hthree : PlaqBound (generationMatter 3) U (1/60) := by rwa [matter_three]
  have hone : PlaqBound singleMatter U (1/60) := (plaquette_bound_equiv 3 L U _).mp hthree
  have hn : PlaqBound (generationMatter n) U (1/60) := (plaquette_bound_equiv n L U _).mpr hone
  unfold GenerationLift.occ
  rw [occupied_block n L U cut hone hn,occupied_block 3 L U cut hone hthree,
    pairingField_block n L v,pairingField_block n L w,
    pairingField_block 3 L v,pairingField_block 3 L w,
    spark_block n L _ _ _ hstage hsmall,spark_block 3 L _ _ _ hstage hsmall]
  ring


/-- Permuting lattice/generation indices is a C-star isometry. -/
def reindexStar (n : ℕ) [NeZero n] (L : Side) :
    Op (Fin n × Tx L Sheet) ≃⋆ₐ[ℂ] Op (Tx L (Slots n)) :=
  { Matrix.reindexAlgEquiv ℂ ℂ (blockEquiv n L) with
    map_smul' := by
      intro r A
      exact map_smul (Matrix.reindexAlgEquiv ℂ ℂ (blockEquiv n L)) r A
    map_star' := by
      intro A
      change (Matrix.reindex (blockEquiv n L) (blockEquiv n L)) (star A) =
        star ((Matrix.reindex (blockEquiv n L) (blockEquiv n L)) A)
      ext a b
      simp only [Matrix.reindex_apply,Matrix.submatrix_apply,Matrix.star_apply] }

lemma blockMap_norm (n : ℕ) [NeZero n] (L : Side) (A : Op (Tx L Sheet)) :
    ‖blockMap n L A‖ = ‖A‖ := by
  change ‖(reindexStar n L) (replicate n A)‖ = ‖A‖
  rw [StarAlgEquiv.norm_map, norm_replicate]


theorem blockMap_det (n : ℕ) (L : Side) (A : Op (Tx L Sheet)) :
    (blockMap n L A).det = A.det ^ n := by
  unfold blockMap
  rw [Matrix.reindex_apply, Matrix.det_submatrix_equiv_self, determinant_replicate]

theorem blockMap_isUnit_iff (n : ℕ) [NeZero n] (L : Side) (A : Op (Tx L Sheet)) :
    IsUnit (blockMap n L A) ↔ IsUnit A := by
  rw [Matrix.isUnit_iff_isUnit_det,blockMap_det, isUnit_pow_iff (NeZero.ne n),
    ← Matrix.isUnit_iff_isUnit_det]

/-- Stage invertibility and local relay norm needed for unsquared log
transport are reflected exactly by the actual three-copy block embedding. -/
theorem reflect_transport (L : Side) (P A C : Op (Tx L Sheet))
    (hstage : IsUnit (YM.CF.Fock.stage (blockMap 3 L P) (blockMap 3 L A)))
    (hsmall : ‖YM.CF.Fock.relay (blockMap 3 L P) (blockMap 3 L A) (blockMap 3 L C) - 1‖ < 1) :
    IsUnit (YM.CF.Fock.stage P A) ∧ ‖YM.CF.Fock.relay P A C - 1‖ < 1 := by
  rw [blockMap_stage] at hstage
  have hs := (blockMap_isUnit_iff 3 L _).mp hstage
  rw [blockMap_relay 3 L _ _ _ hs, ← blockMap_one 3 L, ← blockMap_sub,blockMap_norm] at hsmall
  exact ⟨hs,hsmall⟩

#print axioms reflect_transport
#print axioms blockMap_norm
#print axioms actual_spark_three_relation
#print axioms plaquette_bound_equiv
#print axioms norm_single_le_replicate
#print axioms spark_block
#print axioms invoice_block
#print axioms pairingField_block
#print axioms occupied_block
#print axioms projector_block
#print axioms frameH_block
#print axioms blockMap_star
#print axioms spin_block
#print axioms shift_block
end ChiralMass.GenerationBlocks
