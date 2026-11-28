import ChiralMass.Branching
set_option autoImplicit false
set_option maxRecDepth 32000
set_option maxHeartbeats 0
noncomputable section
namespace ChiralMass.EpsilonTrace
open YM.CF YM.CF.SU YM.CF.SU.Pair ExTwo
open scoped Matrix BigOperators

def raw (a : F) (p q : Ten) : ℤ := Pair.lapZ 5 (Matrix.of ![Pair.zbasis p.val.1, Pair.zbasis p.val.2, Pair.zbasis q.val.1, Pair.zbasis q.val.2, Pair.zbasis a])

theorem raw_cast (a : F) (p q : Ten) : (raw a p q : ℂ) = Pair.eps (basisVec a) p q := by
  unfold raw
  rw [Pair.lapZ_eq]
  change (Int.castRingHom ℂ) _ = Matrix.det (Pair.rows (basisVec p.val.1) (basisVec p.val.2) (basisVec q.val.1) (basisVec q.val.2) (basisVec a))
  rw [RingHom.map_det]
  congr 1
  ext i j
  fin_cases i <;> exact Pair.zbasis_cast _ _

theorem sum_int : ∀ p q : Ten, (∑ a : F, ∑ r : Ten, raw a r p * raw a r q) = if p=q then 3 else 0 := by
  decide +kernel

theorem trace_int : ∀ a b : F, (∑ p : Ten, ∑ r : Ten, raw a r p * raw b r p) = if a=b then 6 else 0 := by
  decide +kernel

theorem eps_sum : (∑ a : F, (Pair.eps (basisVec a))ᴴ * Pair.eps (basisVec a)) = (3 : ℂ) • (1 : Op Ten) := by
  ext p q
  have h := sum_int p q
  have hc := congrArg (fun z : ℤ => (z : ℂ)) h
  simp only [Int.cast_sum, Int.cast_mul, raw_cast, Int.cast_ite, Int.cast_ofNat, Int.cast_zero] at hc
  simp only [Matrix.sum_apply, Matrix.mul_apply, Matrix.conjTranspose_apply, Matrix.smul_apply, smul_eq_mul, Matrix.one_apply]
  have real (a : F) (r p : Ten) : star (Pair.eps (basisVec a) r p) = Pair.eps (basisVec a) r p := by rw [← raw_cast]; simp
  simp_rw [real]
  by_cases hp : p=q <;> simp [hp] at hc ⊢ <;> exact hc

theorem eps_trace (a b : F) : ((Pair.eps (basisVec a))ᴴ * Pair.eps (basisVec b)).trace = if a=b then 6 else 0 := by
  have h := trace_int a b
  have hc := congrArg (fun z : ℤ => (z : ℂ)) h
  simp only [Int.cast_sum, Int.cast_mul, raw_cast, Int.cast_ite, Int.cast_ofNat, Int.cast_zero] at hc
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.conjTranspose_apply]
  have real (r p : Ten) : star (Pair.eps (basisVec a) r p) = Pair.eps (basisVec a) r p := by rw [← raw_cast]; simp
  simp_rw [real]
  exact hc

theorem fourth_int : (∑ p : Ten, ∑ q : Ten, (∑ r : Ten, raw 4 r p * raw 4 r q) *
    (∑ r : Ten, raw 4 r q * raw 4 r p)) = 6 := by
  decide +kernel

theorem eps_fourth : let E := Pair.eps (basisVec (4:F)); ((Eᴴ * E) * (Eᴴ * E)).trace = 6 := by
  dsimp only
  have hc := congrArg (fun z : ℤ => (z : ℂ)) fourth_int
  simp only [Int.cast_sum, Int.cast_mul, raw_cast, Int.cast_ofNat] at hc
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.conjTranspose_apply]
  have real (r p : Ten) : star (Pair.eps (basisVec (4:F)) r p) = Pair.eps (basisVec (4:F)) r p := by rw [← raw_cast]; simp
  simp_rw [real]
  exact hc

#print axioms eps_fourth
#print axioms eps_sum
#print axioms eps_trace
end ChiralMass.EpsilonTrace
