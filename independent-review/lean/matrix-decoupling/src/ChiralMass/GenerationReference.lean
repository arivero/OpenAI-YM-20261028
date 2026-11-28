import ChiralMass.GenerationGlobal
import YM.CF.Lattice.Reference
set_option autoImplicit false
noncomputable section
namespace ChiralMass.GenerationReference
open YM YM.CF YM.CF.SU YM.CF.Lat YM.CF.Fock YM.CF.Mir YM.CF.Branch YM.Lattice Matrix Finset
open ChiralMass.GenerationLift
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator InnerProductSpace BigOperators Topology Kronecker
attribute [local instance] opCStarAlgebra
variable (n : ℕ) [NeZero n] {L : Side}

def upperN (L : Side) := (Finset.univ : Finset (Tx L (Slots n))).filter fun i => i.2.1 ∈ plusHalf

omit [NeZero n] in
lemma plane_diag : cutM (upperN n L) = spin L (Slots n) (cutM plusHalf) := by
  unfold spin
  ext ⟨x,i,j⟩ ⟨y,k,l⟩
  by_cases h:x=y <;> by_cases g:i=k <;> by_cases e:j=l <;> simp [h,g,e,jump_apply,cutM,upperN]

omit [NeZero n] in
lemma onsite_refN (v : Site L → Vect) : Commute (cutM (upperN n L)) (pairingField n v) := by
  rw [plane_diag]
  unfold spin pairingField Commute SemiconjBy
  simp only [jump_mul,Equiv.refl_trans]
  apply congrArg
  funext i
  simp only [GenerationLift.localPair, Equiv.refl_apply,op_kron_mul,one_mul,mul_one,overJ]

omit [NeZero n] in
lemma turn_plusN (t : Site L → E) :
    cutM (upperN n L) * (conjG (generationMatter n) t).val =
      (conjG (generationMatter n) t).val * cutM (upperN n L) := by
  rw [plane_diag]
  have h := twist_product (conjG (generationMatter n) t) (spin L (Slots n) (cutM plusHalf))
  rw [twist_spin] at h
  exact h

omit [NeZero n] in
lemma generation_det (t : E) : ((generationMatter n t).val).det = 1 := by
  change ((1 : Op (Fin n)) ⊗ₖ each (fund t)).det = 1
  rw [Matrix.det_kronecker,Matrix.det_one,each_det]
  simp

omit [NeZero n] in
lemma det_of_plusN (t : Site L → E) :
    quant (conjG (generationMatter n) t).val (upperN n L) (upperN n L) = 1 := by
  rw [Fock.principal]
  unfold padded
  rw [plane_diag]
  let S := cutM plusHalf
  let A := S ⊗ₖ (1 : Op (Slots n))
  let B (x : Site L) := S ⊗ₖ (generationMatter n (t x)).val
  have hk : spin L (Slots n) S * (conjG (generationMatter n) t).val * spin L (Slots n) S =
      jump (Equiv.refl _) B := by
    simp only [conjG,spin,jump_mul,color,Equiv.refl_trans,Equiv.refl_apply,op_kron_mul,one_mul,mul_one,
      show S*S=S from (cutM_idp _).1]
    rfl
  let X := fun x : Site L => B x + (1-A)
  rw [hk, ←jump_id (X:=Site L) (n:=SpinIdx × Slots n)]
  change (jump _ _ + (_-jump _ (fun _=>A))).det = _
  rw [←jump_sub, ←jump_add,jump_det]
  apply prod_eq_one
  intro x _
  change (X x).det=1
  let C (i : SpinIdx) := if i∈plusHalf then (generationMatter n (t x)).val else (1:Op (Slots n))
  rw [show X x=jump (Equiv.refl _) C by
    unfold X B A S
    ext p q
    by_cases h : p=q
    · subst q
      by_cases g:p.1∈plusHalf <;> simp [C,cutM,jump_apply,g]
    by_cases g:p.1=q.1
    · have hx : p.2≠q.2 := fun e => h (Prod.ext g e)
      by_cases u:p.1∈plusHalf
      · have hu : q.1∈plusHalf := g ▸ u
        simp [C,cutM,g,h,hu,hx,jump_apply]
      have hu : q.1∉plusHalf := g ▸ u
      simp [C,cutM,g,h,hu,hx,jump_apply]
    simp [g,h,jump_apply,cutM],jump_det]
  apply prod_eq_one
  intro i _
  unfold C
  split
  · exact generation_det n (t x)
  · exact Matrix.det_one

lemma pf_gaugeN (v : Site L → Vect) (t : Site L → E) :
    pf (pairingField n (fun i => turn (t i) (v i))) (upperN n L) = pf (pairingField n v) (upperN n L) := by
  rw [pairingField_gauge, pf_frame (turn_plusN n t).symm, det_of_plusN,one_mul]

def uniqueN (L : Side) (_ : Site L) : Vect := basisKet 0

def unitN (L : Side) := pf (pairingField n (uniqueN L)) (upperN n L)

lemma unit_normN : ‖unitN n L‖ = 1 := by
  have hv (x : Site L) : ‖uniqueN L x‖ = 1 := by simp [uniqueN,basisKet]
  exact pf_unit (upperN n L) ⟨_,pairingField_unitary n _ hv⟩
    (pairingField_skew n _ hv) (onsite_refN n _)

theorem pf_freeN (v : Site L → Vect) (hv : ∀ i, ‖v i‖=1) :
    pf (pairingField n v) (upperN n L) = unitN n L := by
  choose a p using fun i => SU.Pair.reachable (v i) (hv i)
  have hx : (fun i => turn (a i) (uniqueN L i)) = v := by
    funext i
    apply PiLp.ext
    intro j
    exact congr_fun (p i) j
  rw [← hx,pf_gaugeN]
  rfl


def referenceBra (L : Side) : Wave (Tx L (Slots n)) :=
  unitN n L • basisKet (upperN n L)

theorem normalized_reference_overlap (v : Site L → Vect) (hv : ∀ i, ‖v i‖=1) :
    inner ℂ (referenceBra n L) (pairWave (pairingField n v)) = 1 := by
  rw [referenceBra,inner_smul_left,YM.CF.basis_inner]
  change star (unitN n L) * pf (pairingField n v) (upperN n L) = 1
  rw [pf_freeN n v hv, scale_unit_self (unit_normN n)]

#print axioms normalized_reference_overlap
#print axioms pf_freeN
#print axioms unit_normN
end ChiralMass.GenerationReference
