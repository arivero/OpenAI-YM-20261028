import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! The finite all-pairs mass fit of November §108. Unordered pairs use only
their increasing orientation. The data in the opposite orientation and on the
diagonal are immaterial. Exact square readings are a separate algebraic input. -/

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

/-- Two independent constituent-moment hypotheses imply a relation among three
signed amplitudes at a common mass calibration. -/
theorem tripletMomentRelation (A x y z : ℝ) (centered : x + y + z = 0)
    (balanced : x^2 + y^2 + z^2 = 3 * A^2) :
    2 * ((A + x) + (A + y) + (A + z))^2 =
      3 * ((A + x)^2 + (A + y)^2 + (A + z)^2) := by
  have hz : z = -(x + y) := by linarith
  subst z
  nlinarith [balanced]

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
#print axioms tripletMomentRelation

end WilsonReader.MassReadings
