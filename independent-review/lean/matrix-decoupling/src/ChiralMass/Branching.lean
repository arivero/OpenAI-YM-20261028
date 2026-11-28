import ChiralMass.Examples
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 0
noncomputable section
namespace ChiralMass.Branching
open YM.CF YM.CF.SU YM.CF.SU.Pair ExTwo
open scoped Matrix BigOperators

def e5 : Pair.V := basisVec (4:F)

def eps5Z (p q : Ten) := Matrix.of ![Pair.zbasis p.val.1, Pair.zbasis p.val.2,
  Pair.zbasis q.val.1, Pair.zbasis q.val.2, Pair.zbasis 4]

theorem eps5_cast (p q : Ten) : ((Pair.lapZ 5 (eps5Z p q) : ℤ) : ℂ) = Pair.eps e5 p q := by
  rw [Pair.lapZ_eq]
  change (Int.castRingHom ℂ) _ = Matrix.det (Pair.rows (basisVec p.val.1) (basisVec p.val.2) (basisVec q.val.1) (basisVec q.val.2) e5)
  rw [RingHom.map_det]
  congr 1
  ext i j
  fin_cases i <;> exact Pair.zbasis_cast _ _

def a01 : Ten := ⟨(0,1), by decide⟩
def a02 : Ten := ⟨(0,2), by decide⟩
def a03 : Ten := ⟨(0,3), by decide⟩
def a12 : Ten := ⟨(1,2), by decide⟩
def a13 : Ten := ⟨(1,3), by decide⟩
def a23 : Ten := ⟨(2,3), by decide⟩

def upTable (p q : Ten) : ℤ :=
  if (p=a01 ∧ q=a23) ∨ (p=a23 ∧ q=a01) ∨ (p=a03 ∧ q=a12) ∨ (p=a12 ∧ q=a03) then 1
  else if (p=a02 ∧ q=a13) ∨ (p=a13 ∧ q=a02) then -1 else 0

set_option maxRecDepth 32000 in
theorem eps5_table_Z : ∀ p q : Ten, Pair.lapZ 5 (eps5Z p q) = upTable p q := by
  decide +kernel

theorem eps5_table (p q : Ten) : Pair.eps e5 p q = (upTable p q : ℂ) := by
  rw [← eps5_cast, eps5_table_Z]

theorem mix5_formula (p : Ten) (i : F) : Pair.mix e5 p i =
    if p.val.2 = 4 ∧ p.val.1 = i then -1 else 0 := by
  rcases p with ⟨⟨a,b⟩,hab⟩
  change a.val < b.val at hab
  fin_cases a <;> fin_cases b <;> fin_cases i <;>
    norm_num [Pair.mix, e5, exterior, basisVec, Pi.single_apply, Fin.ext_iff, Fin.lt_def] at * <;>
    (dsimp at hab; omega)

theorem up_all_components {N : ℕ} (Y : Op (Fin N)) (i j : Fin N) (p q : Ten) :
    upYukawa Y e5 (i,p) (j,q) = Y i j * (upTable p q : ℂ) := by
  simp [upYukawa, Matrix.kroneckerMap_apply, eps5_table]

theorem down_all_components {N : ℕ} (Y : Op (Fin N)) (i j : Fin N) (a : F) (p : Ten) :
    downYukawa Y e5 (i,a) (j,p) =
      if p.val.2 = 4 ∧ p.val.1 = a then -Y i j else 0 := by
  by_cases h : p.val.2 = 4 ∧ p.val.1 = a <;>
    simp [downYukawa, Matrix.kroneckerMap_apply, Matrix.conjTranspose_apply, mix5_formula, h]

#print axioms up_all_components
#print axioms down_all_components
#print axioms eps5_table
#print axioms mix5_formula
end ChiralMass.Branching
