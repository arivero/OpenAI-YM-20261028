import YM.CF.Lattice.Joint
set_option autoImplicit false
noncomputable section
namespace ChiralMass.GenerationLift
open YM YM.CF YM.CF.SU Matrix ExTwo
open scoped Matrix.Norms.L2Operator Matrix BigOperators Kronecker Topology
attribute [local instance] opCStarAlgebra

abbrev Slots (n : ℕ) := Fin n × Sheet

def pairing (n : ℕ) (u : Ket F) : Op (Slots n) :=
  (1 : Op (Fin n)) ⊗ₖ Pair.pairM u.ofLp

def representation (n : ℕ) (g : E) : Op (Slots n) :=
  (1 : Op (Fin n)) ⊗ₖ each (fund g)

theorem pairing_laws (n : ℕ) (u : Ket F) (hu : ‖u‖=1) :
    (pairing n u)ᵀ = pairing n u ∧ (pairing n u).det = 1 ∧
      pairing n u ∈ unitary (Op (Slots n)) := by
  obtain ⟨hs,hd,hm⟩ := Pair.pair_laws u hu
  unfold pairing
  constructor
  · rw [← kroneckerMap_transpose, hs, transpose_one]
  constructor
  · rw [Matrix.det_kronecker, det_one, hd]; simp
  · exact Matrix.kronecker_mem_unitary (unitary _).one_mem hm

theorem pairing_covariant (n : ℕ) (g : E) (u : Ket F) :
    pairing n (acts (fund g) u) = representation n g * pairing n u * (representation n g)ᵀ := by
  simp only [pairing,representation,← kroneckerMap_transpose,transpose_one,op_kron_mul,mul_one]
  rw [show (acts (fund g) u).ofLp = (fund g) *ᵥ u.ofLp from rfl,Pair.pairM_cong]


theorem slots_card (n : ℕ) : Fintype.card (Slots n) = 15*n := by
  simp [Slots, Sheet, SU.pairs, F]
  omega

def localPair (n : ℕ) (x : Ket F) : Op (SpinIdx × Slots n) :=
  spinJ ⊗ₖ pairing n x

theorem localPair_skew (n : ℕ) (x : Ket F) (h : ‖x‖=1) :
    (localPair n x)ᵀ = -localPair n x := by
  rw [localPair, ← Matrix.kroneckerMap_transpose, (pairing_laws n x h).1,
    show spinJᵀ= -spinJ by
      have h := spinJ_real
      unfold cc at h
      rw [← h, Matrix.transpose_transpose,h,spinJ_star], op_kron_neg]

theorem localPair_unitary (n : ℕ) (x : Ket F) (h : ‖x‖=1) :
    localPair n x ∈ unitary _ :=
  Matrix.kronecker_mem_unitary spinJ_unitary (pairing_laws n x h).2.2

open YM.CF.Lat YM.Lattice

noncomputable instance sheetDec : DecidableEq Sheet := by
  classical
  exact instDecidableEqSum
instance spinDec : DecidableEq SpinIdx := inferInstanceAs (DecidableEq (Fin 4))
noncomputable instance siteDec (L : Side) : DecidableEq (Site L) := Fintype.decidablePiFintype
noncomputable instance modelDec (n : ℕ) (L : Side) : DecidableEq (Tx L (Slots n)) :=
  inferInstanceAs (DecidableEq (Site L × SpinIdx × Slots n))

def pairingField (n : ℕ) {L : Side} (v : Site L → Ket F) : Op (Tx L (Slots n)) :=
  jump (Equiv.refl _) (fun x => localPair n (v x))

theorem pairingField_unitary (n : ℕ) [NeZero n] {L : Side} (v : Site L → Ket F)
    (hv : ∀ x, ‖v x‖=1) : pairingField n v ∈ unitary _ :=
  jump_unitary _ _ fun x => localPair_unitary n _ (hv x)

theorem pairingField_skew (n : ℕ) {L : Side} (v : Site L → Ket F)
    (hv : ∀ x, ‖v x‖=1) : (pairingField n v)ᵀ = -pairingField n v := by
  ext ⟨x,i⟩ ⟨y,j⟩; by_cases e : x=y
  · subst y
    simp only [pairingField,Matrix.transpose_apply,jump_apply,Equiv.refl_apply,ite_true,Matrix.neg_apply]
    exact Matrix.ext_iff.mpr (localPair_skew n _ (hv _)) _ _
  simp [pairingField,jump_apply,e,Ne.symm e]

private noncomputable abbrev alt (α : Type*) [d : DecidableEq α] (l : LinearOrder α) : LinearOrder α := { l with
  toDecidableEq := d
  compare_eq_compareOfLessAndEq := by
    haveI : LinearOrder α := l
    have h : d=l.toDecidableEq := Subsingleton.elim _ _
    rw [h]
    exact l.compare_eq_compareOfLessAndEq }
noncomputable instance modelOrder (n : ℕ) (L : Side) : LinearOrder (Tx L (Slots n)) :=
  alt _ (LinearOrder.lift' (Fintype.equivFin _) (Fintype.equivFin _).injective)

/-- Arbitrary-generation determinant-line lift given the missing
volume-uniform commutator estimate. -/
theorem anchored_of_compression (n : ℕ) [NeZero n] {L : Side} (v : Site L → Ket F)
    (hv : ∀ x, ‖v x‖=1) (P : Op (Tx L (Slots n))) (hp : IsStarProjection P)
    (hcomp : ‖P * pairingField n v - pairingField n v * cc P‖ < 1) :
    YM.CF.Fock.Sea P (YM.CF.Fock.anchored P (pairingField n v)) := by
  have hu : pairingField n v ∈ unitary _ := pairingField_unitary n v hv
  exact YM.CF.Fock.anchorSea P _ hp (pairingField_skew n v hv)
    (YM.CF.Fock.nonsingSmall ⟨pairingField n v,hu⟩ hcomp)


theorem pairing_cont (n : ℕ) : Continuous (pairing n) := by
  have hp : Continuous (fun u : Ket F => Pair.pairM u.ofLp) := by
    apply continuous_matrix
    intro i j
    have h := Pair.full_cont.matrix_elem ((0:Fin 3),i) ((0:Fin 3),j)
    simpa [Pair.fullM, Matrix.kronecker_apply] using h
  apply continuous_matrix
  rintro ⟨i,a⟩ ⟨j,b⟩
  exact continuous_const.mul (hp.matrix_elem a b)

theorem localPair_cont (n : ℕ) : Continuous (localPair n) := by
  apply continuous_matrix
  rintro ⟨i,a⟩ ⟨j,b⟩
  exact continuous_const.mul ((pairing_cont n).matrix_elem a b)

/-- The common sphere modulus can be chosen for every fixed positive
number of generations, independently of lattice volume. -/
theorem localPair_uniform (n : ℕ) :
    UniformContinuousOn (localPair n) {u : Ket F | ‖u‖ = 1} :=
  (show IsCompact {u : Ket F | ‖u‖=1} by
    rw [show {u : Ket F | ‖u‖=1}=Metric.sphere 0 1 by ext; simp]
    exact isCompact_sphere ..).uniformContinuousOn_of_continuous (localPair_cont n).continuousOn


/-- n copies of the released 10 plus antifundamental representation. -/
def generationMatter (n : ℕ) : E →* UNI (Slots n) where
  toFun g := ⟨representation n g, Matrix.kronecker_mem_unitary (unitary _).one_mem (each_mem g)⟩
  map_one' := by
    apply Subtype.ext
    simp [representation, fund_one, each_one]
  map_mul' a b := by
    apply Subtype.ext
    change representation n (a*b) = representation n a * representation n b
    simp only [representation, fund_mul, each_mul, op_kron_mul, mul_one]

theorem generationMatter_cont (n : ℕ) : Continuous (fun g => (generationMatter n g).val) := by
  apply continuous_matrix
  rintro ⟨i,a⟩ ⟨j,b⟩
  exact continuous_const.mul ((each_cont.comp fund_cont).matrix_elem a b)


theorem localPair_turn (n : ℕ) (g : E) (x : Vect) :
    localPair n (turn g x) = color (generationMatter n) g * localPair n x *
      (color (generationMatter n) g)ᵀ := by
  simp only [localPair,color, ← Matrix.kroneckerMap_transpose,op_kron_mul,one_mul,
    Matrix.transpose_one,mul_one,turn,pairing_covariant]
  rfl

theorem localPair_hop (n : ℕ) {L : Side} (x : Vect) (z : Site L)
    (U : Bkg L) (cut : Site L) (i : Axis) :
    hop (generationMatter n) U cut i z * localPair n x =
      localPair n (turn (U (z,i)) x) * cc (hop (generationMatter n) U cut i z) := by
  let g := U (z,i)
  let G := color (generationMatter n) g
  have hi : Gᵀ * cc G = 1 := by
    rw [cc, ← Matrix.transpose_mul, show star G * G = 1 from (color_mem ..).1,Matrix.transpose_one]
  rw [hop, cc_smul,seam_real, localPair_turn, Algebra.smul_mul_assoc,Algebra.mul_smul_comm,
    mul_assoc (G*localPair n x)]
  change _= _ • ((G*localPair n x)*(Gᵀ * cc G))
  rw [hi,mul_one]


theorem inter_hop (n : ℕ) [NeZero n] (ε : ℝ) (hε : 0 < ε) :
    ∃ δ > 0, ∀ (L : Side) (cut : Site L) (U : Bkg L) (v : Site L → Vect),
      (∀ x, ‖v x‖=1) → Slow U v δ → ∀ i,
        ‖shift (generationMatter n) U cut i * pairingField n v -
          pairingField n v * cc (shift (generationMatter n) U cut i)‖ ≤ ε := by
  obtain ⟨δ,hδ,h⟩ := Metric.uniformContinuousOn_iff.mp (localPair_uniform n) ε hε
  refine ⟨δ,hδ,?_⟩
  intro L cut U v hv hs i
  unfold pairingField shift
  rw [jump_cc,jump_mul,jump_mul,Equiv.refl_trans,Equiv.trans_refl,← jump_sub]
  apply jump_bound _ _ hε.le
  intro x
  let y := v (x+step i)
  let g := U (x,i)
  let J := hop (generationMatter n) U cut i x
  change ‖hop (generationMatter n) U cut i x * localPair n y - localPair n (v x)*cc J‖ ≤ ε
  have ht : dist (turn g y) (v x) < δ := by rw [dist_eq_norm]; exact hs x i
  have hkey := h _ (show _ from Eq.trans (turn_norm g y) (hv _)) _ (show _ from hv x) ht
  change dist (localPair n (turn g y)) (localPair n (v x)) < _ at hkey
  rw [dist_eq_norm] at hkey
  rw [localPair_hop]
  change ‖localPair n (turn g y) * cc J - localPair n (v x)*cc J‖ ≤ _
  rw [← sub_mul]
  apply (norm_mul_le ..).trans
  have hk : cc J ∈ unitary _ := (ccU ⟨J,hop_mem ..⟩).property
  rw [CStarRing.norm_of_mem_unitary hk,mul_one]
  exact hkey.le


theorem inter_spin (n : ℕ) [NeZero n] {L : Side} (v : Site L → Vect)
    (A : Op SpinIdx) (h : A * spinJ = spinJ * cc A) :
    spin L (Slots n) A * pairingField n v = pairingField n v * cc (spin L (Slots n) A) := by
  simp only [spin,pairingField,jump_cc,jump_mul,Equiv.refl_trans,Equiv.refl_apply,localPair,
    op_cc_kron,op_kron_mul,one_mul,h,cc_one,mul_one]

theorem compressible (n : ℕ) [NeZero n] : ∃ δ : ℝ, 0 < δ ∧
    ∀ (L : Side) (cut : Site L) (U : Bkg L) (v : Site L → Vect),
      PlaqBound (generationMatter n) U (1/60) → (∀ x, ‖v x‖=1) → Slow U v δ →
      let P := projector (frame (generationMatter n) U cut).H
      ‖P * pairingField n v - pairingField n v * cc P‖ ≤ 1/3 := by
  let e : ℝ := 1/400000
  obtain ⟨δ,hδ,h⟩ := inter_hop n e (by unfold e; norm_num)
  refine ⟨δ,hδ,?_⟩
  intro L cut U v hp hv hs P
  let W := frame (generationMatter n) U cut
  let G : UNI (Tx L (Slots n)) := ⟨pairingField n v, pairingField_unitary n v hv⟩
  have hi (i) : skewError G (W.inc i) (e+e) := by
    have ht : skewError G (W.T i) e := h _ _ _ _ hv hs _
    have hx := (skewError.one G).diff (skewError.half (ht.add ht.orth))
    rw [zero_add] at hx
    apply skewError.add hx
    exact (skewError.half (ht.diff ht.orth)).times (inter_spin n v _ (spinJ_inter i)) (W.gamma_norm _)
  have hb := (skewError.one G).neg.add (skewError.collect _ hi)
  rw [zero_add] at hb
  have he : skewError G W.H (4*(e+e)) := hb.times (inter_spin n v _ spinJ_grading) W.chir_norm
  apply ((band _ _ _ hp).antiunitary G).trans
  apply (mul_le_mul_of_nonneg_left he (show (0:ℝ)≤16400 by norm_num)).trans
  unfold e
  norm_num


open YM.CF.Fock

def occ (n : ℕ) {L : Side} (cut : Site L) (U : Bkg L) :=
  projector (frame (generationMatter n) U cut).H

def sectionJ (n : ℕ) {L : Side} (cut : Site L) (U : Bkg L) (v : Site L → Vect) :=
  anchored (occ n cut U) (pairingField n v)

def Joint (n : ℕ) (L : Side) (δ : ℝ) :=
  {p : Bkg L × (Site L → Vect) | PlaqBound (generationMatter n) p.1 (1/60) ∧
    (∀ x, ‖p.2 x‖=1) ∧ Slow p.1 p.2 δ}

theorem pairingField_cont (n : ℕ) {L : Side} : Continuous (pairingField n (L:=L)) :=
  (jump_cont _).comp (continuous_pi fun _ => (localPair_cont n).comp (continuous_apply _))

/-- Actual continuous nowhere-zero normalized occupied sea section for
arbitrary fixed positive generation number, with δ independent of volume. -/
theorem lifting (n : ℕ) [NeZero n] : ∃ δ : ℝ, 0 < δ ∧
    ∀ (L : Side) (cut : Site L),
      ContinuousOn (fun p => sectionJ n cut p.1 p.2) (Joint n L δ) ∧
      ∀ p ∈ Joint n L δ, Sea (occ n cut p.1) (sectionJ n cut p.1 p.2) := by
  obtain ⟨δ,he,hδ⟩ := compressible n
  refine ⟨δ,he,?_⟩
  intro L cut
  have hp := projector_cont (generationMatter n) cut (generationMatter_cont n)
  have ht (x) (hx : x ∈ Joint n L δ) : Nonsing (occ n cut x.1) (pairingField n x.2) :=
    nonsingSmall (P:=occ n cut x.1) ⟨pairingField n x.2,pairingField_unitary n x.2 hx.2.1⟩
      ((hδ L cut _ _ hx.1 hx.2.1 hx.2.2).trans_lt (by norm_num))
  constructor
  · have h : ContinuousOn (fun p => (occ n cut p.1,pairingField n p.2)) (Joint n L δ) :=
      (hp.comp continuous_fst.continuousOn (fun _ g => g.1)).prodMk
        ((pairingField_cont n).comp continuous_snd).continuousOn
    intro p g
    let f := fun p : Bkg L × (Site L → Vect) => (occ n cut p.1,pairingField n p.2)
    have hy : filled (occ n cut p.1) (pairingField n p.2) ≠ 0 :=
      nonemptyFill _ _ (band (generationMatter n) p.1 cut g.1).projection
        (pairingField_skew n p.2 g.2.1) (ht p g)
    have H : ContinuousAt (fun t : Op (Tx L (Slots n)) × Op (Tx L (Slots n)) => anchored t.1 t.2) (f p) :=
      anchor_cont _ _ hy
    exact H.comp_continuousWithinAt (f:=f) (h p g)
  exact fun p g => anchored_of_compression n p.2 g.2.1 _
    (band (generationMatter n) p.1 cut g.1).projection
    ((hδ L cut _ _ g.1 g.2.1 g.2.2).trans_lt (by norm_num))


theorem pairingField_gauge (n : ℕ) [NeZero n] {L : Side}
    (v : Site L → Vect) (t : Site L → E) :
    pairingField n (fun x => turn (t x) (v x)) =
      (conjG (generationMatter n) t).val * pairingField n v *
        (conjG (generationMatter n) t).valᵀ := by
  rw [show (conjG (generationMatter n) t).valᵀ =
      jump (Equiv.refl _) (fun x => (color (generationMatter n) (t x))ᵀ) by
    ext ⟨x,i⟩ ⟨y,j⟩
    by_cases h : x=y
    · subst y; simp [jump_apply,conjG]
    simp [jump_apply,conjG,h,Ne.symm h]]
  simp only [conjG,pairingField,jump_mul,Equiv.refl_trans,Equiv.refl_apply,localPair_turn]

theorem section_covariant (n : ℕ) [NeZero n] {L : Side} (t : Site L → E)
    (cut : Site L) (U : Bkg L) (v : Site L → Vect)
    (hg : PlaqBound (generationMatter n) U (1/60)) :
    sectionJ n cut (gauge t U) (fun x => turn (t x) (v x)) =
      acts (quantU (n:=Tx L (Slots n)) (conjG (generationMatter n) t)).val (sectionJ n cut U v) := by
  unfold sectionJ occ
  rw [twist_projection (generationMatter n) t U cut hg, pairingField_gauge]
  exact anchor_g ..


theorem localPair_diff_bound (n : ℕ) [NeZero n] (x y : Ket F) :
    ‖localPair n x - localPair n y‖ ≤ ‖Pair.pairM x.ofLp - Pair.pairM y.ofLp‖ := by
  let D := Pair.pairM x.ofLp - Pair.pairM y.ofLp
  have hd : localPair n x - localPair n y = spinJ ⊗ₖ ((1 : Op (Fin n)) ⊗ₖ D) := by
    unfold localPair pairing D
    rw [op_kron_sub, op_kron_sub]
  rw [hd]
  have hf : spinJ ⊗ₖ ((1 : Op (Fin n)) ⊗ₖ D) =
      (spinJ ⊗ₖ (1 : Op (Slots n))) *
        ((1 : Op SpinIdx) ⊗ₖ ((1 : Op (Fin n)) ⊗ₖ D)) := by
    rw [op_kron_mul, mul_one, one_mul]
  rw [hf]
  have hu : (spinJ ⊗ₖ (1 : Op (Slots n))) ∈ unitary _ :=
    Matrix.kronecker_mem_unitary spinJ_unitary (unitary _).one_mem
  calc
    _ ≤ ‖spinJ ⊗ₖ (1 : Op (Slots n))‖ *
        ‖(1 : Op SpinIdx) ⊗ₖ ((1 : Op (Fin n)) ⊗ₖ D)‖ := norm_mul_le _ _
    _ = ‖(1 : Op SpinIdx) ⊗ₖ ((1 : Op (Fin n)) ⊗ₖ D)‖ := by
      rw [CStarRing.norm_of_mem_unitary hu, one_mul]
    _ ≤ ‖(1 : Op (Fin n)) ⊗ₖ D‖ := replicas_bound _
    _ ≤ ‖D‖ := replicas_bound _

theorem inter_hop_all (ε : ℝ) (hε : 0 < ε) :
    ∃ δ > 0, ∀ (n : ℕ) [NeZero n] (L : Side) (cut : Site L) (U : Bkg L) (v : Site L → Vect),
      (∀ x, ‖v x‖=1) → Slow U v δ → ∀ i,
        ‖shift (generationMatter n) U cut i * pairingField n v -
          pairingField n v * cc (shift (generationMatter n) U cut i)‖ ≤ ε := by
  have hp : Continuous (fun u : Ket F => Pair.pairM u.ofLp) := by
    apply continuous_matrix
    intro i j
    have h := Pair.full_cont.matrix_elem ((0:Fin 3),i) ((0:Fin 3),j)
    simpa [Pair.fullM, Matrix.kronecker_apply] using h
  have hcompact : IsCompact {u : Ket F | ‖u‖=1} := by
    rw [show {u : Ket F | ‖u‖=1}=Metric.sphere 0 1 by ext; simp]
    exact isCompact_sphere ..
  obtain ⟨δ,hδ,h⟩ := Metric.uniformContinuousOn_iff.mp
    (hcompact.uniformContinuousOn_of_continuous hp.continuousOn) ε hε
  refine ⟨δ,hδ,?_⟩
  intro n _ L cut U v hv hs i
  unfold pairingField shift
  rw [jump_cc,jump_mul,jump_mul,Equiv.refl_trans,Equiv.trans_refl,← jump_sub]
  apply jump_bound _ _ hε.le
  intro x
  let y := v (x+step i)
  let g := U (x,i)
  let J := hop (generationMatter n) U cut i x
  change ‖hop (generationMatter n) U cut i x * localPair n y - localPair n (v x)*cc J‖ ≤ ε
  have ht : dist (turn g y) (v x) < δ := by rw [dist_eq_norm]; exact hs x i
  have hkey := h _ (show _ from Eq.trans (turn_norm g y) (hv _)) _ (show _ from hv x) ht
  rw [dist_eq_norm] at hkey
  have hkey' : ‖localPair n (turn g y) - localPair n (v x)‖ < ε :=
    (localPair_diff_bound n _ _).trans_lt hkey
  rw [localPair_hop]
  change ‖localPair n (turn g y) * cc J - localPair n (v x)*cc J‖ ≤ _
  rw [← sub_mul]
  apply (norm_mul_le ..).trans
  have hk : cc J ∈ unitary _ := (ccU ⟨J,hop_mem ..⟩).property
  rw [CStarRing.norm_of_mem_unitary hk,mul_one]
  exact hkey'.le



theorem compressible_all : ∃ δ : ℝ, 0 < δ ∧
    ∀ (n : ℕ) [NeZero n] (L : Side) (cut : Site L) (U : Bkg L) (v : Site L → Vect),
      PlaqBound (generationMatter n) U (1/60) → (∀ x, ‖v x‖=1) → Slow U v δ →
      let P := projector (frame (generationMatter n) U cut).H
      ‖P * pairingField n v - pairingField n v * cc P‖ ≤ 1/3 := by
  let e : ℝ := 1/400000
  obtain ⟨δ,hδ,h⟩ := inter_hop_all e (by unfold e; norm_num)
  refine ⟨δ,hδ,?_⟩
  intro n _ L cut U v hp hv hs P
  let W := frame (generationMatter n) U cut
  let G : UNI (Tx L (Slots n)) := ⟨pairingField n v, pairingField_unitary n v hv⟩
  have hi (i) : skewError G (W.inc i) (e+e) := by
    have ht : skewError G (W.T i) e := h n _ _ _ _ hv hs _
    have hx := (skewError.one G).diff (skewError.half (ht.add ht.orth))
    rw [zero_add] at hx
    apply skewError.add hx
    exact (skewError.half (ht.diff ht.orth)).times (inter_spin n v _ (spinJ_inter i)) (W.gamma_norm _)
  have hb := (skewError.one G).neg.add (skewError.collect _ hi)
  rw [zero_add] at hb
  have he : skewError G W.H (4*(e+e)) := hb.times (inter_spin n v _ spinJ_grading) W.chir_norm
  apply ((band _ _ _ hp).antiunitary G).trans
  apply (mul_le_mul_of_nonneg_left he (show (0:ℝ)≤16400 by norm_num)).trans
  unfold e
  norm_num



theorem lifting_all : ∃ δ : ℝ, 0 < δ ∧
    ∀ (n : ℕ) [NeZero n] (L : Side) (cut : Site L),
      ContinuousOn (fun p => sectionJ n cut p.1 p.2) (Joint n L δ) ∧
      ∀ p ∈ Joint n L δ, Sea (occ n cut p.1) (sectionJ n cut p.1 p.2) := by
  obtain ⟨δ,he,hδ⟩ := compressible_all
  refine ⟨δ,he,?_⟩
  intro n _ L cut
  have hp := projector_cont (generationMatter n) cut (generationMatter_cont n)
  have ht (x) (hx : x ∈ Joint n L δ) : Nonsing (occ n cut x.1) (pairingField n x.2) :=
    nonsingSmall (P:=occ n cut x.1) ⟨pairingField n x.2,pairingField_unitary n x.2 hx.2.1⟩
      ((hδ n L cut _ _ hx.1 hx.2.1 hx.2.2).trans_lt (by norm_num))
  constructor
  · have h : ContinuousOn (fun p => (occ n cut p.1,pairingField n p.2)) (Joint n L δ) :=
      (hp.comp continuous_fst.continuousOn (fun _ g => g.1)).prodMk
        ((pairingField_cont n).comp continuous_snd).continuousOn
    intro p g
    let f := fun p : Bkg L × (Site L → Vect) => (occ n cut p.1,pairingField n p.2)
    have hy : filled (occ n cut p.1) (pairingField n p.2) ≠ 0 :=
      nonemptyFill _ _ (band (generationMatter n) p.1 cut g.1).projection
        (pairingField_skew n p.2 g.2.1) (ht p g)
    have H : ContinuousAt (fun t : Op (Tx L (Slots n)) × Op (Tx L (Slots n)) => anchored t.1 t.2) (f p) :=
      anchor_cont _ _ hy
    exact H.comp_continuousWithinAt (f:=f) (h p g)
  exact fun p g => anchored_of_compression n p.2 g.2.1 _
    (band (generationMatter n) p.1 cut g.1).projection
    ((hδ n L cut _ _ g.1 g.2.1 g.2.2).trans_lt (by norm_num))




/-- The three-copy representation is definitionally the one in the release. -/
theorem matter_three : generationMatter 3 = matter := by
  ext g i j
  rfl

theorem pairing_three (u : Ket F) : pairing 3 u = Pair.fullM u := rfl

theorem localPair_three (u : Ket F) : localPair 3 u = YM.CF.Lat.localPair u := rfl

theorem pairingField_three {L : Side} (v : Site L → Vect) :
    pairingField 3 v = YM.CF.Lat.Cfield v := rfl

#print axioms matter_three
#print axioms pairingField_three
#print axioms compressible_all
#print axioms lifting_all
#print axioms inter_hop_all
#print axioms localPair_diff_bound
#print axioms section_covariant
#print axioms lifting
#print axioms compressible
#print axioms inter_hop
#print axioms localPair_hop
#print axioms generationMatter_cont
#print axioms localPair_uniform
#print axioms slots_card
#print axioms anchored_of_compression
#print axioms pairing_laws
#print axioms pairing_covariant
end ChiralMass.GenerationLift
