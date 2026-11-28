import ChiralMass.Algebra
import YM.CF.Matter.PairGauge

set_option autoImplicit false
noncomputable section
namespace ChiralMass

open YM.CF YM.CF.SU YM.CF.ExTwo
open scoped Matrix Matrix.Norms.L2Operator Kronecker BigOperators
attribute [local instance] YM.CF.opCStarAlgebra

section
variable {i j k t : Type*}
private theorem kron_transpose (A : Matrix i j ℂ) (B : Matrix k t ℂ) :
    (A ⊗ₖ B)ᵀ = Aᵀ ⊗ₖ Bᵀ := rfl
end

def tenAction (N : ℕ) (g : E) : Op (Fin N × Ten) :=
  (1 : Op (Fin N)) ⊗ₖ wedgeOp (fund g)

def antiFiveAction (N : ℕ) (g : E) : Op (Fin N × F) :=
  (1 : Op (Fin N)) ⊗ₖ cc (fund g)

/-- The coefficient of two ten-plets and one fundamental Higgs. -/
def upYukawa {N : ℕ} (Y : Op (Fin N)) (H : Pair.V) :
    Op (Fin N × Ten) := Y ⊗ₖ Pair.eps H

/-- The coefficient with a five-bar row and ten-plet column, conjugate-linear in H.
The other block of the full two-Weyl coefficient is its transpose. -/
def downYukawa {N : ℕ} (Y : Op (Fin N)) (H : Pair.V) :
    Matrix (Fin N × F) (Fin N × Ten) ℂ := Y ⊗ₖ (Pair.mix H)ᴴ

theorem up_covariant {N : ℕ} (Y : Op (Fin N)) (H : Pair.V) (g : E) :
    (tenAction N g)ᵀ * upYukawa Y (fund g *ᵥ H) * tenAction N g = upYukawa Y H := by
  unfold tenAction upYukawa
  rw [kron_transpose, Matrix.transpose_one, ← Matrix.mul_kronecker_mul,
    ← Matrix.mul_kronecker_mul,one_mul,mul_one,Pair.eps_formula,fund_det,one_smul]

theorem down_covariant {N : ℕ} (Y : Op (Fin N)) (H : Pair.V) (g : E) :
    (antiFiveAction N g)ᵀ * downYukawa Y (fund g *ᵥ H) * tenAction N g = downYukawa Y H := by
  have inv : (wedgeOp (fund g))ᴴ * wedgeOp (fund g) = 1 := (wedge_mem (fund_U g)).1
  have adj := congrArg Matrix.conjTranspose (Pair.mix_formula (fund g) H)
  simp only [Matrix.conjTranspose_mul] at adj
  have color : (cc (fund g))ᵀ * (Pair.mix (fund g *ᵥ H))ᴴ * wedgeOp (fund g) =
      (Pair.mix H)ᴴ := by
    rw [show (cc (fund g))ᵀ = (fund g)ᴴ by
      rw [cc, Matrix.transpose_transpose,Matrix.star_eq_conjTranspose]]
    rw [← adj, Matrix.mul_assoc, inv, Matrix.mul_one]
  unfold antiFiveAction downYukawa tenAction
  rw [kron_transpose, Matrix.transpose_one, ← Matrix.mul_kronecker_mul,
    ← Matrix.mul_kronecker_mul, one_mul,mul_one,color]

private def exchangePairs : Equiv.Perm SU.F := Equiv.swap 0 2 * Equiv.swap 1 3

theorem eps_symmetric (H : Pair.V) : (Pair.eps H)ᵀ = Pair.eps H := by
  have hsgn : Equiv.Perm.sign exchangePairs = 1 := by
    unfold exchangePairs
    rw [map_mul, Equiv.Perm.sign_swap (by decide : (0:SU.F) ≠ 2),
      Equiv.Perm.sign_swap (by decide : (1:SU.F) ≠ 3)]
    decide
  ext p q
  let a := basisVec p.val.1
  let b := basisVec p.val.2
  let c := basisVec q.val.1
  let d := basisVec q.val.2
  change (Pair.rows c d a b H).det = (Pair.rows a b c d H).det
  have rows : Pair.rows c d a b H = (Pair.rows a b c d H).submatrix exchangePairs id := by
    ext i j
    fin_cases i <;> rfl
  rw [rows,Matrix.det_permute,hsgn]
  simp

theorem up_transpose {N : ℕ} (Y : Op (Fin N)) (H : Pair.V) :
    (upYukawa Y H)ᵀ = upYukawa Yᵀ H := by
  unfold upYukawa
  rw [kron_transpose,eps_symmetric]

/-- Color-singlet pairing after adding the conjugate color representation.
The two sets of generation indices may even have different sizes. -/
theorem conjugate_mass_invariant {n : Type*} [Fintype n] [DecidableEq n]
    {N K : ℕ} (Y : Matrix (Fin N) (Fin K) ℂ) (U : UNI n) :
    (((1 : Op (Fin N)) ⊗ₖ U.val)ᵀ) * (Y ⊗ₖ (1 : Op n)) *
      ((1 : Op (Fin K)) ⊗ₖ cc U.val) = Y ⊗ₖ (1 : Op n) := by
  have inv : U.valᵀ * cc U.val = 1 := by
    change U.valᵀ * (star U.val)ᵀ = 1
    rw [← Matrix.transpose_mul, U.property.1, Matrix.transpose_one]
  rw [kron_transpose, Matrix.transpose_one, ← Matrix.mul_kronecker_mul,
    ← Matrix.mul_kronecker_mul,Matrix.one_mul,Matrix.mul_one,Matrix.mul_one,inv]

end ChiralMass

#print axioms ChiralMass.up_covariant
#print axioms ChiralMass.down_covariant
#print axioms ChiralMass.up_transpose
#print axioms ChiralMass.conjugate_mass_invariant
