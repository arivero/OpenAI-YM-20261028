import ChiralMass.Deformations
import YM.CF.Matter.North

set_option autoImplicit false
set_option maxRecDepth 3200
noncomputable section
namespace ChiralMass
open YM.CF YM.CF.SU
open scoped Matrix Kronecker

private def p12 : Ten := ⟨(1,2),by decide⟩
private def p34 : Ten := ⟨(3,4),by decide⟩
private def p01 : Ten := ⟨(0,1),by decide⟩

private theorem eps_unit_entry : Pair.eps Pair.e0 p12 p34 = 1 := by
  rw [← Pair.epsN]
  exact_mod_cast (show Pair.lapZ 5 (Pair.epsZ p12 p34) = 1 by decide)

/-- A nonzero fundamental Higgs reference value detects every flavor entry
of the two-ten Yukawa tensor, so generation symmetry is required exactly. -/
theorem up_symmetric_iff {N : ℕ} (Y : Op (Fin N)) :
    (upYukawa Y Pair.e0)ᵀ = upYukawa Y Pair.e0 ↔ Yᵀ = Y := by
  rw [up_transpose]
  constructor
  · intro h
    ext i j
    have e := Matrix.ext_iff.mpr h (i,p12) (j,p34)
    simpa only [upYukawa,Matrix.kronecker_apply,eps_unit_entry,mul_one] using e
  · intro h
    rw [h]

/-- The mixed five-bar/ten block reads any down-channel generation matrix,
including nonsymmetric matrices, at a single Higgs reference value. -/
theorem down_reads {N : ℕ} (Y : Op (Fin N)) (i j : Fin N) :
    downYukawa Y Pair.e0 (i,(1:SU.F)) (j,p01) = Y i j := by
  have he : Pair.mix Pair.e0 p01 1 = 1 := by
    norm_num [Pair.mix,Pair.e0,ExTwo.exterior,ExTwo.basisVec,p01,Pi.single_apply]
  simp only [downYukawa,Matrix.kronecker_apply,Matrix.conjTranspose_apply,he,star_one,mul_one]

private def sampleUp : Op (Fin 2) := !![1,0;0,2]
private def sampleDown : Op (Fin 2) := !![1,1;0,1]

/-- An explicit two-generation pair of gauge-invariant Yukawa couplings
with noncommuting Hermitian flavor squares. -/
theorem two_generation_yukawa :
    ∃ Yu Yd : Op (Fin 2), Yuᵀ=Yu ∧
      ¬ Commute (Yuᴴ*Yu) (Ydᴴ*Yd) ∧
      (∀ g H, (tenAction 2 g)ᵀ * upYukawa Yu (fund g *ᵥ H) * tenAction 2 g = upYukawa Yu H) ∧
      (∀ g H, (antiFiveAction 2 g)ᵀ * downYukawa Yd (fund g *ᵥ H) * tenAction 2 g =
        downYukawa Yd H) := by
  refine ⟨sampleUp,sampleDown,?_,?_,fun g H => up_covariant _ H g, fun g H => down_covariant _ H g⟩
  · ext i j
    fin_cases i <;> fin_cases j <;> rfl
  · intro h
    have e := Matrix.ext_iff.mpr h.eq 0 1
    norm_num [sampleUp,sampleDown,Matrix.mul_apply,Fin.sum_univ_two,Matrix.conjTranspose_apply] at e
    have hstar : (starRingEnd ℂ) (2:ℂ) = 2 := by
      simpa only [Nat.cast_ofNat] using map_natCast (starRingEnd ℂ) 2
    rw [hstar] at e
    norm_num at e

/-- Flavor factor in an alternative connected three-current experiment. A
diagonal third insertion replaces the third distinct generation. -/
theorem two_generation_oriented_trace :
    let A : Op (Fin 2) := !![0,1;0,0]
    let B : Op (Fin 2) := !![0,0;1,0]
    let C : Op (Fin 2) := !![1,0;0,0]
    (A*B*C).trace = 1 ∧ (C*B*A).trace = 0 := by
  norm_num [Matrix.trace,Matrix.diag_apply,Matrix.mul_apply,Fin.sum_univ_two]

/-- The even-sign character no longer distinguishes complementary pairs at
N=4: x_i are signs and x₁x₂x₃x₄=1. -/
theorem four_pair_degeneracy (a b c d : ℂ)
    (hab : (a*b)^2=1) (ht : a*b*c*d=1) : a*b=c*d := by
  calc
    a*b = a*b*(a*b*c*d) := by rw [ht,mul_one]
    _ = (a*b)^2*(c*d) := by ring
    _ = c*d := by rw [hab,one_mul]

end ChiralMass

#print axioms ChiralMass.up_symmetric_iff
#print axioms ChiralMass.down_reads
#print axioms ChiralMass.two_generation_yukawa
#print axioms ChiralMass.two_generation_oriented_trace
#print axioms ChiralMass.four_pair_degeneracy
