import ChiralMass.Algebra

set_option autoImplicit false
noncomputable section
namespace ChiralMass

open YM.CF
open scoped Matrix

/-- Flip the signs on two distinct generations. -/
def pairFlip {N : ℕ} (a b : Fin N) : Op (Fin N) :=
  Matrix.diagonal fun i => if i = a ∨ i = b then -1 else 1

/-- Signed interchange on a coordinate plane, a determinant-one quarter turn
when a and b are distinct. -/
def quarterTurn {N : ℕ} (a b : Fin N) : Op (Fin N) := fun i j =>
  if i = a then (if j = b then -1 else 0)
  else if i = b then (if j = a then 1 else 0)
  else if i = j then 1 else 0

def FlavorInvariant {N : ℕ} (Q : Op (Fin N)) : Prop :=
  (∀ a b : Fin N, a ≠ b → Commute Q (pairFlip a b)) ∧
  (∀ a b : Fin N, a ≠ b → Commute Q (quarterTurn a b))

/-- An endomorphism preserving the signed generation symmetries has identical
diagonal entries and no off-diagonal entries once a third index is available. -/
theorem flavorInvariant_iff_scalar {N : ℕ} (hN : 3 ≤ N) (Q : Op (Fin N)) :
    FlavorInvariant Q ↔ ∃ z : ℂ, Q = Matrix.diagonal (fun _ => z) := by
  constructor
  · rintro ⟨flip,turn⟩
    have off (i j : Fin N) (hij : i≠j) : Q i j=0 := by
      obtain ⟨k,hki,hkj⟩ := Fin.exists_ne_and_ne_of_two_lt i j hN
      have eq := Matrix.ext_iff.mpr (flip i k hki.symm).eq i j
      simp [pairFlip, Matrix.mul_diagonal, Matrix.diagonal_mul, hij.symm, hkj.symm] at eq
      linear_combination (1/2:ℂ) * eq
    have hd : Q = Matrix.diagonal (fun i => Q i i) := by
      ext i j
      by_cases hij : i=j
      · subst j; simp
      · simp [hij,off i j hij]
    have same (i j : Fin N) : Q i i = Q j j := by
      by_cases hij : i=j
      · subst j; rfl
      have hm : Matrix.diagonal (fun i => Q i i) * quarterTurn i j =
          quarterTurn i j * Matrix.diagonal (fun i => Q i i) := by
        calc
          _ = Q * quarterTurn i j := congrArg (· * quarterTurn i j) hd.symm
          _ = quarterTurn i j * Q := (turn i j hij).eq
          _ = _ := congrArg (quarterTurn i j * ·) hd
      have entry := Matrix.ext_iff.mpr hm i j
      simpa [Matrix.diagonal_mul, Matrix.mul_diagonal,quarterTurn] using entry
    let i₀ : Fin N := ⟨0,by omega⟩
    refine ⟨Q i₀ i₀, hd.trans ?_⟩
    exact congrArg Matrix.diagonal (funext fun i => same i i₀)
  · rintro ⟨z,rfl⟩
    have h (M : Op (Fin N)) : Commute (Matrix.diagonal (fun _ => z)) M := by
      show Matrix.diagonal _ * M = M * Matrix.diagonal _
      ext i j
      simp only [Matrix.diagonal_mul,Matrix.mul_diagonal]
      exact mul_comm _ _
    exact ⟨fun a b _ => h _,fun a b _ => h _⟩

/-- In two generations the imaginary multiple of a quarter turn is a
non-scalar Hermitian endomorphism preserving these generators. -/
theorem two_generation_exception : ∃ Q : Op (Fin 2),
    Q.IsHermitian ∧ FlavorInvariant Q ∧ ¬ ∃ z : ℂ, Q = Matrix.diagonal (fun _ => z) := by
  let Q : Op (Fin 2) := Complex.I • quarterTurn 0 1
  refine ⟨Q,?_,⟨?_,?_⟩,?_⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> norm_num [Q,quarterTurn, Matrix.conjTranspose_apply]
  · intro a b hab
    show Q * pairFlip a b = pairFlip a b * Q
    ext i j
    fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
      norm_num [pairFlip,Q,quarterTurn,Matrix.diagonal_mul,Matrix.mul_diagonal] at *
  · intro a b hab
    show Q * quarterTurn a b = quarterTurn a b * Q
    ext i j
    fin_cases a <;> fin_cases b <;> fin_cases i <;> fin_cases j <;>
      norm_num [Q,quarterTurn,Matrix.mul_apply,Fin.sum_univ_two] at *
  · rintro ⟨z,h⟩
    have e := Matrix.ext_iff.mpr h 0 1
    norm_num [Q,quarterTurn,Matrix.diagonal_apply] at e

end ChiralMass

#print axioms ChiralMass.flavorInvariant_iff_scalar
#print axioms ChiralMass.two_generation_exception
