import YM.CF.Fock.Invoice
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Tactic.NoncommRing

/-! Algebra and norm bounds for the joint scalar--quasifree Weyl shell.
`J` is the upper-creator/lower-remover contraction, not a positive
covariance. The Pfaffian interpretation of the branch uses Wick's rule;
the matrix identities below apply to any complex matrices. -/
set_option autoImplicit false
set_option maxHeartbeats 500000
noncomputable section
namespace ChiralMass.JointShell
open YM.CF
open scoped Matrix Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

variable {n m : Type*} [Fintype n] [DecidableEq n] [Fintype m] [DecidableEq m]

def contractions (J : Matrix n m ℂ) : Op (n ⊕ m) := Matrix.fromBlocks 0 J (-Jᵀ) 0
def vertex (A : Op n) (B : Op m) : Op (n ⊕ m) := Matrix.fromBlocks A 0 0 B

def roundTrip (J : Matrix n m ℂ) (B : Op m) (A : Op n) : Op n := (J*B)*(Jᵀ*A)

def closed (G D : Op n) : ℂ := Complex.exp (Fock.invoice (-(G*D))/2)

/-- The branch is anchored at one along the release's actual `invoice` path. -/
theorem closed_sq (G D : Op n) (h : ‖G*D‖ < 1) : (closed G D)^2=(1-G*D).det := by
  unfold closed
  rw [pow_two,← Complex.exp_add,add_halves]
  simpa only [sub_eq_add_neg] using Fock.factor (-(G*D)) (by rwa [norm_neg])

private theorem schur_blocks (J : Matrix n m ℂ) (A : Op n) (B : Op m) :
    1-contractions J * vertex A B = Matrix.fromBlocks 1 (-(J*B)) (Jᵀ*A) 1 := by
  unfold contractions vertex
  rw [Matrix.fromBlocks_multiply]
  ext i j
  cases i <;> cases j <;> simp [Matrix.one_apply]

/-- The same-charge Schur denominator, with the sign fixed by the ordering
of the two fermion letter species. -/
theorem det_schur (J : Matrix n m ℂ) (A : Op n) (B : Op m) :
    (1-contractions J * vertex A B).det = (1+roundTrip J B A).det := by
  rw [schur_blocks,Matrix.det_fromBlocks_one₂₂]
  simp [roundTrip]

/-- Exact upper-upper block after a quasifree integration. -/
theorem upper_schur (J : Matrix n m ℂ) (A : Op n) (B : Op m)
    (h : IsUnit (1+roundTrip J B A)) :
    (vertex A B * (1-contractions J*vertex A B)⁻¹).toBlocks₁₁ = A*(1+roundTrip J B A)⁻¹ := by
  let D := 1+roundTrip J B A
  let U := 1-contractions J*vertex A B
  let F : Op (n ⊕ m) := Matrix.fromBlocks D⁻¹ 0 (-(Jᵀ*A)*D⁻¹) 0
  let E : Op (n ⊕ m) := Matrix.fromBlocks (1:Op n) 0 0 0
  have hD : IsUnit D.det := (Matrix.isUnit_iff_isUnit_det _).mp h
  have hU : IsUnit U.det := by simpa only [U,det_schur,D] using hD
  have he : U*F=E := by
    rw [show U=Matrix.fromBlocks 1 (-(J*B)) (Jᵀ*A) 1 from schur_blocks J A B]
    unfold F E
    rw [Matrix.fromBlocks_multiply]
    simp only [Matrix.one_mul,Matrix.mul_zero,add_zero,Matrix.neg_mul,
      Matrix.mul_neg,neg_neg,add_neg_cancel]
    congr 1
    calc D⁻¹+(J*B)*((Jᵀ*A)*D⁻¹) = D*D⁻¹ := by simp [D,roundTrip,add_mul,Matrix.mul_assoc]
         _ = _ := Matrix.mul_nonsing_inv D hD
  have hi : U⁻¹*E=F := by rw [← he,← Matrix.mul_assoc,Matrix.nonsing_inv_mul U hU,Matrix.one_mul]
  have hUpper : ((vertex A B * U⁻¹)*E).toBlocks₁₁ = A*D⁻¹ := by
    rw [Matrix.mul_assoc,hi]
    simp [vertex,F,Matrix.fromBlocks_multiply]
  have pick (X : Op (n ⊕ m)) : (X*E).toBlocks₁₁=X.toBlocks₁₁ := by
    rw [← Matrix.fromBlocks_toBlocks X]
    simp [E,Matrix.fromBlocks_multiply]
  simpa only [pick] using hUpper

/-- Exact signed cubic coefficient and its first possible higher-order term. -/
theorem cubic_identity (A R : Op n) (h : IsUnit (1+R)) :
    A*(1+R)⁻¹-(A-A*R) = A*(R*R)*(1+R)⁻¹ := by
  let S := (1+R)⁻¹
  have h1 : S+R*S=1 := by
    simpa only [S,add_mul,Matrix.one_mul] using Matrix.mul_nonsing_inv (1+R) ((Matrix.isUnit_iff_isUnit_det _).mp h)
  have h2 := congrArg (fun X : Op n => R*X) h1
  change R*(S+R*S) = R*1 at h2
  have h3 : S = 1-R+R*R*S := by
    rw [Matrix.mul_add,← Matrix.mul_assoc,Matrix.mul_one] at h2
    linear_combination (norm := abel) h1 - h2
  change A*S-(A-A*R) = A*(R*R)*S
  calc _ = A*(S-(1-R)) := by noncomm_ring
       _ = A*(R*R*S) := by
         have hs : S-(1-R)=R*R*S := by linear_combination (norm := abel) h3
         rw [hs]
       _ = _ := by simp only [Matrix.mul_assoc]

private theorem inv_bound [Nonempty n] (R : Op n) (q : ‖R‖ < 1) :
    ‖(1+R)⁻¹‖ ≤ (1-‖R‖)⁻¹ := by
  have h : IsUnit (1+R) := by
    simpa only [sub_neg_eq_add] using isUnit_one_sub_of_norm_lt_one (x := -R) (by rwa [norm_neg])
  let S := (1+R)⁻¹
  have he : S+R*S=1 := by
    simpa only [S,add_mul,Matrix.one_mul] using Matrix.mul_nonsing_inv (1+R) ((Matrix.isUnit_iff_isUnit_det _).mp h)
  have eq := eq_sub_of_add_eq he
  have hnorm : ‖S‖ ≤ 1+‖R‖*‖S‖ := calc
    ‖S‖ = ‖1-R*S‖ := congrArg norm eq
    _ ≤ ‖(1:Op n)‖+‖R*S‖ := norm_sub_le ..
    _ ≤ _ := by simpa only [norm_one] using add_le_add_right (norm_mul_le R S) (1:ℝ)
  change ‖S‖ ≤ (1-‖R‖)⁻¹
  have hb : ‖S‖ ≤ 1 / (1-‖R‖) := by
    apply (le_div_iff₀ (sub_pos.mpr q)).2
    nlinarith only [hnorm]
  simpa only [one_div] using hb

theorem cubic_error [Nonempty n] (A R : Op n) (q : ‖R‖ < 1) :
    ‖A*(1+R)⁻¹-(A-A*R)‖ ≤ ‖A‖*‖R‖^2/(1-‖R‖) := by
  have h : IsUnit (1+R) := by
    simpa only [sub_neg_eq_add] using isUnit_one_sub_of_norm_lt_one (x := -R) (by rwa [norm_neg])
  rw [cubic_identity A R h,div_eq_mul_inv]
  apply (norm_mul_le ..).trans
  apply mul_le_mul _ (inv_bound R q) (norm_nonneg _) (by positivity)
  exact (norm_mul_le ..).trans (mul_le_mul_of_nonneg_left (by simpa only [pow_two] using norm_mul_le R R) (norm_nonneg A))

end ChiralMass.JointShell
#print axioms ChiralMass.JointShell.closed_sq
#print axioms ChiralMass.JointShell.det_schur
#print axioms ChiralMass.JointShell.upper_schur
#print axioms ChiralMass.JointShell.cubic_identity
#print axioms ChiralMass.JointShell.cubic_error
