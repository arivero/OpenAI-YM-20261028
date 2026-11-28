import ChiralMass.EpsilonTrace

/-! The two mixed color contractions in the one-loop Yukawa equations. The
five-form alternates in the two Higgs directions, reducing both contractions
to the quadratic indices of the exterior and wedge maps. -/
set_option autoImplicit false
set_option maxRecDepth 8000
noncomputable section
namespace ChiralMass.YukawaTrace
open YM.CF YM.CF.SU YM.CF.SU.Pair ExTwo ChiralMass.EpsilonTrace
open scoped Matrix BigOperators

local notation "E[" a "]" => Pair.eps (basisVec a)
local notation "B[" a "]" => Pair.mix (basisVec a)

theorem epsilon_adjoint (a : F) : E[a]ᴴ = E[a] := by
  ext p q
  change star (E[a] q p) = E[a] p q
  calc
    _ = E[a] q p := by rw [← raw_cast]; simp
    _ = E[a] p q := congrArg (fun M : Op Ten => M p q) (ChiralMass.eps_symmetric (basisVec a))

private theorem entry (a b : F) (p : Ten) (i : F) :
    (E[a] * B[b]) p i = (Pair.rows (basisVec p.val.1) (basisVec p.val.2)
      (basisVec b) (basisVec i) (basisVec a)).det := by
  rw [Pair.expand_eps, exterior_basis, Finset.sum_eq_single p]
  · simp only [Pi.single_eq_same,one_mul,Matrix.mul_apply,Pair.mix,Matrix.of_apply]
    exact Finset.sum_congr rfl fun q _ => mul_comm _ _
  · intro q _ hq
    simp [Pi.single_eq_of_ne hq]
  · simp

theorem alternating (a b : F) : E[a] * B[b] = -(E[b] * B[a]) := by
  ext p i
  simp only [Matrix.neg_apply,entry]
  let R := Pair.rows (basisVec p.val.1) (basisVec p.val.2) (basisVec a) (basisVec i) (basisVec b)
  have hs : Pair.rows (basisVec p.val.1) (basisVec p.val.2) (basisVec b) (basisVec i) (basisVec a) =
      R.submatrix (Equiv.swap (2:F) 4) id := by
    ext j k
    fin_cases j <;> rfl
  rw [hs,Matrix.det_permute,Equiv.Perm.sign_swap (by decide : (2:F) ≠ 4)]
  simp [R]

private def db (a : F) (p : Ten) (i : F) : ℤ :=
  Pair.zbasis a p.val.1 * Pair.zbasis i p.val.2 - Pair.zbasis a p.val.2 * Pair.zbasis i p.val.1

private theorem db_cast (a : F) (p : Ten) (i : F) : (db a p i : ℂ) = B[a] p i := by
  simp only [db,Int.cast_sub,Int.cast_mul,Pair.zbasis_cast]
  rfl

private theorem countB : ∀ p q : Ten, (∑ a : F, ∑ i : F, db a p i*db a q i) =
    if p=q then 2 else 0 := by decide +kernel

private theorem countF : ∀ i j : F, (∑ a : F, ∑ p : Ten, db a p i*db a p j) =
    if i=j then 4 else 0 := by decide +kernel

theorem mix_indices : (∑ a : F, B[a] * B[a]ᴴ) = (2:ℂ) • (1:Op Ten) ∧
    (∑ a : F, B[a]ᴴ * B[a]) = (4:ℂ) • (1:Op F) := by
  have real (a : F) (p : Ten) (i : F) : star (B[a] p i) = B[a] p i := by rw [← db_cast]; simp
  constructor
  · ext p q
    have h := congrArg (fun z : ℤ => (z:ℂ)) (countB p q)
    simp only [Int.cast_sum,Int.cast_mul,db_cast,Int.cast_ite,Int.cast_ofNat,Int.cast_zero] at h
    simp only [Matrix.sum_apply, Matrix.mul_apply,Matrix.conjTranspose_apply,
      Matrix.smul_apply,smul_eq_mul,Matrix.one_apply,real]
    by_cases c : p=q <;> simpa [c] using h
  · ext i j
    have h := congrArg (fun z : ℤ => (z:ℂ)) (countF i j)
    simp only [Int.cast_sum,Int.cast_mul,db_cast,Int.cast_ite,Int.cast_ofNat,Int.cast_zero] at h
    simp only [Matrix.sum_apply, Matrix.mul_apply,Matrix.conjTranspose_apply,
      Matrix.smul_apply,smul_eq_mul,Matrix.one_apply,real]
    by_cases c : i=j <;> simpa [c] using h

theorem mixed_down (a : F) : (∑ b : F, E[b] * E[a]ᴴ * B[b]) = (-3:ℂ) • B[a] := by
  have summand (b : F) : E[b] * E[a]ᴴ * B[b] = -(E[b]ᴴ * E[b] * B[a]) := by
    simp only [epsilon_adjoint,Matrix.mul_assoc,alternating a b,Matrix.mul_neg]
  simp_rw [summand,Finset.sum_neg_distrib,← Matrix.sum_mul,eps_sum,Matrix.smul_mul,Matrix.one_mul,neg_smul]

theorem mixed_up (a : F) : (∑ b : F, B[b] * B[a]ᴴ * E[b]) = (-2:ℂ) • E[a] := by
  have adj (b : F) : B[a]ᴴ * E[b] = -(B[b]ᴴ * E[a]) := by
    have e := congrArg Matrix.conjTranspose (alternating b a)
    simpa only [Matrix.conjTranspose_mul,Matrix.conjTranspose_neg,epsilon_adjoint] using e
  have summand (b : F) : B[b] * B[a]ᴴ * E[b] = -(B[b] * B[b]ᴴ * E[a]) := by
    simp only [Matrix.mul_assoc,adj,Matrix.mul_neg]
  simp_rw [summand,Finset.sum_neg_distrib,← Matrix.sum_mul,mix_indices.1,Matrix.smul_mul,Matrix.one_mul,neg_smul]

end ChiralMass.YukawaTrace
#print axioms ChiralMass.YukawaTrace.alternating
#print axioms ChiralMass.YukawaTrace.mix_indices
#print axioms ChiralMass.YukawaTrace.mixed_down
#print axioms ChiralMass.YukawaTrace.mixed_up
