import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! The finite all-pairs mass fit of November §108. Unordered pairs use only
their increasing orientation. The data in the opposite orientation and on the
diagonal are immaterial. Direct and reciprocal square readings are conditional
algebraic inputs in a common mass normalization. -/

set_option autoImplicit false
set_option maxHeartbeats 3000000
noncomputable section

namespace WilsonReader.MassReadings

open scoped BigOperators

abbrev Flavor := Fin 6
abbrev MassVector := Flavor → ℝ
abbrev PairData := Flavor → Flavor → ℝ

def unorderedPairs : Finset (Flavor × Flavor) :=
  Finset.univ.filter fun ij => ij.1 < ij.2

theorem unorderedPairs_count : unorderedPairs.card = 15 := by decide

def pairLoss (b : PairData) (u : MassVector) : ℝ :=
  ∑ ij ∈ unorderedPairs, (b ij.1 ij.2 - u ij.1 - u ij.2)^2

def pairTotal (b : PairData) : ℝ :=
  ∑ ij ∈ unorderedPairs, b ij.1 ij.2

def incidentTotal (b : PairData) (i : Flavor) : ℝ :=
  ∑ j, if i < j then b i j else if j < i then b j i else 0

def fittedMass (b : PairData) (i : Flavor) : ℝ :=
  incidentTotal b i / 4 - pairTotal b / 20

private theorem residualOrthogonal (b : PairData) (d : MassVector) :
    ∑ ij ∈ unorderedPairs,
      (b ij.1 ij.2 - fittedMass b ij.1 - fittedMass b ij.2) * (d ij.1 + d ij.2) = 0 := by
  simp only [unorderedPairs, fittedMass, incidentTotal, pairTotal, Finset.sum_filter,
    Fintype.sum_prod_type, Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero]
  norm_num [Fin.lt_def]
  ring

private theorem deviationSquares (d : MassVector) :
    ∑ ij ∈ unorderedPairs, (d ij.1 + d ij.2)^2 =
      4 * (∑ i, (d i)^2) + (∑ i, d i)^2 := by
  simp only [unorderedPairs, Finset.sum_filter, Fintype.sum_prod_type, Fin.sum_univ_succ,
    Fin.sum_univ_zero, add_zero]
  norm_num [Fin.lt_def]
  ring

/-- Exact loss increase of every real trial vector relative to the closed fit. -/
theorem lossGap (b : PairData) (u : MassVector) :
    pairLoss b u = pairLoss b (fittedMass b) +
      4 * (∑ i, (u i - fittedMass b i)^2) + (∑ i, (u i - fittedMass b i))^2 := by
  let d : MassVector := fun i => u i - fittedMass b i
  change pairLoss b u = pairLoss b (fittedMass b) + 4 * (∑ i, (d i)^2) + (∑ i, d i)^2
  unfold pairLoss
  calc
    _ = ∑ ij ∈ unorderedPairs,
        ((b ij.1 ij.2 - fittedMass b ij.1 - fittedMass b ij.2)^2 +
          (d ij.1 + d ij.2)^2 -
          2 * ((b ij.1 ij.2 - fittedMass b ij.1 - fittedMass b ij.2) * (d ij.1 + d ij.2))) := by
      apply Finset.sum_congr rfl
      intro ij _
      dsimp [d]
      ring
    _ = _ := by
      rw [Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
        residualOrthogonal, deviationSquares]
      ring

theorem fitMinimizes (b : PairData) (u : MassVector) :
    pairLoss b (fittedMass b) ≤ pairLoss b u := by
  have squares : 0 ≤ ∑ i, (u i - fittedMass b i)^2 :=
    Finset.sum_nonneg fun _ _ => sq_nonneg _
  have totalSquare := sq_nonneg (∑ i, (u i - fittedMass b i))
  linarith [lossGap b u]

theorem fitStrictlyMinimizes (b : PairData) (u : MassVector) (hne : u ≠ fittedMass b) :
    pairLoss b (fittedMass b) < pairLoss b u := by
  obtain ⟨i, hi⟩ : ∃ i, u i ≠ fittedMass b i := by
    by_contra hall
    push Not at hall
    exact hne (funext hall)
  have positive : 0 < (u i - fittedMass b i)^2 :=
    sq_pos_of_ne_zero (sub_ne_zero.mpr hi)
  have squares : (u i - fittedMass b i)^2 ≤ ∑ j, (u j - fittedMass b j)^2 :=
    Finset.single_le_sum (fun j _ => sq_nonneg (u j - fittedMass b j)) (Finset.mem_univ i)
  have totalSquare := sq_nonneg (∑ j, (u j - fittedMass b j))
  linarith [lossGap b u]

theorem fitUnique (b : PairData) (u : MassVector) :
    (∀ v : MassVector, pairLoss b u ≤ pairLoss b v) ↔ u = fittedMass b := by
  constructor
  · intro best
    by_contra hne
    exact (not_lt_of_ge (best (fittedMass b))) (fitStrictlyMinimizes b u hne)
  · rintro rfl v
    exact fitMinimizes b v

/-- Every exactly additive set of unordered readings recovers its masses. -/
theorem recoverExactPairSums (b : PairData) (m : MassVector)
    (exactSums : ∀ i j, i < j → b i j = m i + m j) :
    fittedMass b = m := by
  have zeroLoss : pairLoss b m = 0 := by
    refine Finset.sum_eq_zero ?_
    intro ij hij
    have ordered : ij.1 < ij.2 := (Finset.mem_filter.mp hij).2
    rw [exactSums _ _ ordered]
    ring
  have fitNonneg : 0 ≤ pairLoss b (fittedMass b) :=
    Finset.sum_nonneg fun _ _ => sq_nonneg _
  by_contra hne
  have strict := fitStrictlyMinimizes b m (Ne.symm hne)
  linarith

/-- Exact pair sums of square readings recover each square in the fit. -/
theorem recoverSquareMasses (b : PairData) (A : ℝ) (offset : MassVector)
    (exactSums : ∀ i j, i < j → b i j = (A + offset i)^2 + (A + offset j)^2)
    (i : Flavor) :
    fittedMass b i = (A + offset i)^2 :=
  congrFun (recoverExactPairSums b (fun j => (A + offset j)^2) exactSums) i

theorem sqrtSquareMass (A : ℝ) (offset : MassVector) (i : Flavor) :
    Real.sqrt ((A + offset i)^2) = |A + offset i| :=
  Real.sqrt_sq_eq_abs _

theorem sqrtRecoveredMass (b : PairData) (A : ℝ) (offset : MassVector)
    (exactSums : ∀ i j, i < j → b i j = (A + offset i)^2 + (A + offset j)^2)
    (i : Flavor) :
    Real.sqrt (fittedMass b i) = |A + offset i| := by
  rw [recoverSquareMasses b A offset exactSums i, sqrtSquareMass]

theorem squareMassDifference (A : ℝ) (offset : MassVector) (i j : Flavor) :
    (A + offset i)^2 - (A + offset j)^2 =
      (offset i - offset j) * (2 * A + offset i + offset j) := by
  ring

theorem recoveredMassDifference (b : PairData) (A : ℝ) (offset : MassVector)
    (exactSums : ∀ i j, i < j → b i j = (A + offset i)^2 + (A + offset j)^2)
    (i j : Flavor) :
    fittedMass b i - fittedMass b j = (offset i - offset j) * (2 * A + offset i + offset j) := by
  rw [recoverSquareMasses b A offset exactSums i, recoverSquareMasses b A offset exactSums j,
    squareMassDifference]

def inverseSquareMass (S A : ℝ) (offset : MassVector) (i : Flavor) : ℝ :=
  S^2 / (A + offset i)^2

/-- A direct square and its reciprocal alternative at the same amplitude
have a product fixed by the common pivot. -/
theorem directInverseMassProduct (S A : ℝ) (offset : MassVector) (i : Flavor)
    (amplitude_ne : A + offset i ≠ 0) :
    (A + offset i)^2 * inverseSquareMass S A offset i = S^2 := by
  unfold inverseSquareMass
  field_simp

/-- Exact inverse-square pair readings recover the inverse-square masses.
Nonzero amplitudes allow the equivalent reciprocal product reading. -/
theorem recoverInverseSquareMasses (b : PairData) (S A : ℝ) (offset : MassVector)
    (exactSums : ∀ i j, i < j → b i j =
      inverseSquareMass S A offset i + inverseSquareMass S A offset j)
    (i : Flavor) (amplitude_ne : A + offset i ≠ 0) :
    fittedMass b i = inverseSquareMass S A offset i ∧
      (A + offset i)^2 * fittedMass b i = S^2 := by
  have recovery := congrFun (recoverExactPairSums b (inverseSquareMass S A offset) exactSums) i
  refine ⟨recovery, ?_⟩
  rw [recovery, directInverseMassProduct S A offset i amplitude_ne]

/-- Separate exact fits for the two alternatives have the same constant
product at each flavor, provided the amplitudes and pivot are common. -/
theorem pairedFitsMassProduct (direct inverse : PairData) (S A : ℝ) (offset : MassVector)
    (directSums : ∀ i j, i < j → direct i j = (A + offset i)^2 + (A + offset j)^2)
    (inverseSums : ∀ i j, i < j → inverse i j =
      inverseSquareMass S A offset i + inverseSquareMass S A offset j)
    (i : Flavor) (amplitude_ne : A + offset i ≠ 0) :
    fittedMass direct i * fittedMass inverse i = S^2 := by
  rw [recoverSquareMasses direct A offset directSums i]
  exact (recoverInverseSquareMasses inverse S A offset inverseSums i amplitude_ne).2

theorem sqrtRecoveredInverseMass (b : PairData) (S A : ℝ) (offset : MassVector)
    (exactSums : ∀ i j, i < j → b i j =
      inverseSquareMass S A offset i + inverseSquareMass S A offset j)
    (i : Flavor) (amplitude_ne : A + offset i ≠ 0) :
    Real.sqrt (fittedMass b i) = |S| / |A + offset i| := by
  rw [(recoverInverseSquareMasses b S A offset exactSums i amplitude_ne).1]
  unfold inverseSquareMass
  rw [Real.sqrt_div (sq_nonneg S), Real.sqrt_sq_eq_abs, Real.sqrt_sq_eq_abs]

theorem inverseSquareMassDifference (S A : ℝ) (offset : MassVector) (i j : Flavor)
    (hi : A + offset i ≠ 0) (hj : A + offset j ≠ 0) :
    inverseSquareMass S A offset i - inverseSquareMass S A offset j =
      -(S^2) * ((offset i - offset j) * (2 * A + offset i + offset j)) /
        ((A + offset i)^2 * (A + offset j)^2) := by
  unfold inverseSquareMass
  field_simp
  ring

/-- For a nonnegative heavy diagonal M, this is the light eigenvalue magnitude
of the real two-by-two matrix with zero light diagonal and mixing d. The
algebraic identity holds for every real M and d. -/
theorem seesawLightMassIdentity (M d : ℝ) :
    let light := (Real.sqrt (M^2 + 4 * d^2) - M) / 2
    light * (M + light) = d^2 := by
  dsimp
  have radicandNonneg : 0 ≤ M^2 + 4 * d^2 := by
    nlinarith [sq_nonneg M, sq_nonneg d]
  nlinarith only [Real.sq_sqrt radicandNonneg]

/-! Use root readings in common reference units at three deformation values
fixed independently of the measured masses. The algebraic identities below
apply to every positive triple. Equal spacing enters the model predictions as
the stated affine condition on the underlying amplitudes. -/

def directResidual (a b c : ℝ) : ℝ :=
  a + c - 2 * b

def reciprocalResidual (a b c : ℝ) : ℝ :=
  1 / a + 1 / c - 2 / b

theorem deformationResidualIdentity (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c) :
    (a - c)^2 = (a + c) * directResidual a b c + 2 * b * a * c * reciprocalResidual a b c := by
  unfold directResidual reciprocalResidual
  field_simp [ha.ne', hb.ne', hc.ne']
  ring

theorem deformationResidualBound (a b c etaPlus etaMinus : ℝ)
    (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hplus : |directResidual a b c| ≤ etaPlus) (hminus : |reciprocalResidual a b c| ≤ etaMinus) :
    (a - c)^2 ≤ (a + c) * etaPlus + 2 * b * a * c * etaMinus := by
  rw [deformationResidualIdentity a b c ha hb hc]
  exact add_le_add (mul_le_mul_of_nonneg_left ((le_abs_self _).trans hplus) (by positivity))
    (mul_le_mul_of_nonneg_left ((le_abs_self _).trans hminus) (by positivity))

theorem zeroDeformationResiduals_imply_constant (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (hplus : directResidual a b c = 0) (hminus : reciprocalResidual a b c = 0) :
    a = b ∧ b = c := by
  have endpointSquare := deformationResidualIdentity a b c ha hb hc
  rw [hplus, hminus, mul_zero, mul_zero, add_zero] at endpointSquare
  have endpointEqual : a = c := by nlinarith
  unfold directResidual at hplus
  constructor <;> linarith

private theorem abs_of_same_sign_branch (x sign : ℝ) (hsign : sign = 1 ∨ sign = -1)
    (hx : 0 < sign * x) : |x| = sign * x := by
  rcases hsign with rfl | rfl
  · rw [one_mul] at hx ⊢
    exact abs_of_pos hx
  · rw [neg_one_mul] at hx ⊢
    exact abs_of_neg (neg_pos.mp hx)

/-- A direct square of an affine amplitude on a fixed nonzero sign branch
has zero midpoint residual in its positive roots. -/
theorem directSquareResidual_zero (x y z sign : ℝ) (affine : x + z = 2 * y)
    (hsign : sign = 1 ∨ sign = -1) (hx : 0 < sign * x) (hy : 0 < sign * y)
    (hz : 0 < sign * z) :
    directResidual (Real.sqrt (x^2)) (Real.sqrt (y^2)) (Real.sqrt (z^2)) = 0 := by
  unfold directResidual
  rw [Real.sqrt_sq_eq_abs, Real.sqrt_sq_eq_abs, Real.sqrt_sq_eq_abs,
    abs_of_same_sign_branch x sign hsign hx, abs_of_same_sign_branch y sign hsign hy,
    abs_of_same_sign_branch z sign hsign hz]
  nlinarith only [congrArg (fun v : ℝ => sign * v) affine]

/-- A reciprocal square with a common nonzero pivot and the same branch
condition has zero midpoint residual in the reciprocals of its roots. -/
theorem reciprocalSquareResidual_zero (S x y z sign : ℝ) (hS : S ≠ 0) (affine : x + z = 2 * y)
    (hsign : sign = 1 ∨ sign = -1) (hx : 0 < sign * x) (hy : 0 < sign * y)
    (hz : 0 < sign * z) :
    reciprocalResidual (Real.sqrt (S^2 / x^2)) (Real.sqrt (S^2 / y^2))
      (Real.sqrt (S^2 / z^2)) = 0 := by
  have reciprocalRoot (v : ℝ) (hv : 0 < sign * v) :
      1 / Real.sqrt (S^2 / v^2) = (sign * v) / |S| := by
    rw [Real.sqrt_div (sq_nonneg S), Real.sqrt_sq_eq_abs, Real.sqrt_sq_eq_abs,
      abs_of_same_sign_branch v sign hsign hv, one_div_div]
  unfold reciprocalResidual
  rw [show 2 / Real.sqrt (S^2 / y^2) = 2 * (1 / Real.sqrt (S^2 / y^2)) by ring,
    reciprocalRoot x hx, reciprocalRoot y hy, reciprocalRoot z hz]
  field_simp [abs_ne_zero.mpr hS]
  nlinarith only [congrArg (fun v : ℝ => sign * v) affine]

/-- An exact dimensionless sector normalization can hold while the
individual family products differ from its common squared target. -/
theorem sectorNormalization_counterexample :
    let light₁ : ℝ := 9 / 2
    let light₂ : ℝ := 3 / 2
    let light₃ : ℝ := 1
    let heavy₁ : ℝ := 1
    let heavy₂ : ℝ := 2
    let heavy₃ : ℝ := 4
    let target : ℝ := 2
    (light₁ + light₂ + light₃) / (1 / heavy₁ + 1 / heavy₂ + 1 / heavy₃) = target^2 ∧
      (light₁ * heavy₁, light₂ * heavy₂, light₃ * heavy₃) = ((9 / 2 : ℝ), 3, 4) ∧
      ¬ (light₁ * heavy₁ = target^2 ∧ light₂ * heavy₂ = target^2 ∧ light₃ * heavy₃ = target^2) := by
  norm_num

/-- A positive nonconstant mass that is affine in the chosen control has
a negative direct-root residual and a positive reciprocal-root residual. -/
theorem affineMassControl (a b c : ℝ) (ha : 0 < a) (hb : 0 < b) (hc : 0 < c)
    (varies : a ≠ c) (affine : a^2 + c^2 = 2*b^2) :
    directResidual a b c < 0 ∧ 0 < reciprocalResidual a b c := by
  have spread : 0 < (a-c)^2 := sq_pos_of_ne_zero (sub_ne_zero.mpr varies)
  have d : a+c < 2*b := by
    by_contra! h
    have sqh : (2*b)^2 ≤ (a+c)^2 :=
      pow_le_pow_left₀ (by positivity) h 2
    nlinarith [spread]
  have rd : directResidual a b c < 0 := by unfold directResidual; linarith
  refine ⟨rd, ?_⟩
  have id := deformationResidualIdentity a b c ha hb hc
  by_contra! h
  have n := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ 2*a*b*c by positivity) h
  have m := mul_neg_of_pos_of_neg (show 0 < a+c by positivity) rd
  linarith

#print axioms unorderedPairs_count
#print axioms lossGap
#print axioms fitMinimizes
#print axioms fitStrictlyMinimizes
#print axioms fitUnique
#print axioms recoverExactPairSums
#print axioms recoverSquareMasses
#print axioms sqrtRecoveredMass
#print axioms squareMassDifference
#print axioms recoveredMassDifference
#print axioms directInverseMassProduct
#print axioms recoverInverseSquareMasses
#print axioms pairedFitsMassProduct
#print axioms sqrtRecoveredInverseMass
#print axioms inverseSquareMassDifference
#print axioms seesawLightMassIdentity
#print axioms deformationResidualIdentity
#print axioms deformationResidualBound
#print axioms zeroDeformationResiduals_imply_constant
#print axioms directSquareResidual_zero
#print axioms reciprocalSquareResidual_zero
#print axioms sectorNormalization_counterexample
#print axioms affineMassControl

end WilsonReader.MassReadings
