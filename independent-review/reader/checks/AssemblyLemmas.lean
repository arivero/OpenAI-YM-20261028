import Mathlib

/-! Two source-to-source implications in the short paper. The analytic input of
the Wilson construction is explicit in the hypotheses. These proofs use Mathlib
without importing a Yang–Mills solution module. -/

open Filter
open scoped Topology

namespace WilsonReader.Assembly

/-- An upper bound on the inherited and generated remainders closes the
normalized effective-density cap at every step, even when the caps vary. -/
theorem iterateRemainderBound
    (error cap contraction generated : ℕ → ℝ)
    (starts : error 0 ≤ cap 0)
    (nonnegative : ∀ n, 0 ≤ contraction n)
    (step : ∀ n, error (n + 1) ≤ contraction n * error n + generated n)
    (budget : ∀ n, contraction n * cap n + generated n ≤ cap (n + 1)) :
    ∀ n, error n ≤ cap n := by
  intro n
  induction n with
  | zero => exact starts
  | succ n previous =>
    calc error (n + 1) ≤ contraction n * error n + generated n := step n
         _ ≤ contraction n * cap n + generated n :=
           add_le_add (mul_le_mul_of_nonneg_left previous (nonnegative n)) le_rfl
         _ ≤ cap (n + 1) := budget n

/-- A single refinement of any prescribed increasing period sequence serves
all countably many bounded real readings. A uniform test-seminorm estimate
is additionally needed to extend these limits to the full test spaces. -/
theorem commonPeriodRefinement
    (reading : ℕ → ℕ → ℝ) (bound : ℕ → ℝ)
    (bounded : ∀ period test, |reading period test| ≤ bound test)
    (periods : ℕ → ℕ) (increasing : StrictMono periods) :
    ∃ (indices : ℕ → ℕ) (limit : ℕ → ℝ),
      StrictMono indices ∧ StrictMono (periods ∘ indices) ∧
        ∀ test, Tendsto (fun n => reading (periods (indices n)) test) atTop (𝓝 (limit test)) := by
  let box := (i : ℕ) → Set.Icc (-bound i) (bound i)
  let points : ℕ → box := fun n i => ⟨reading (periods n) i, abs_le.mp (bounded _ _)⟩
  obtain ⟨limit, indices, mono, converges⟩ := CompactSpace.tendsto_subseq points
  refine ⟨indices, fun i => (limit i : ℝ), mono, increasing.comp mono, ?_⟩
  intro test
  have coordinate := tendsto_pi_nhds.mp converges test
  exact continuous_subtype_val.continuousAt.tendsto.comp coordinate

/-- Every test shares the same refinement when it can be approximated by a
countable family uniformly in the period. Density in the test seminorm and a
uniform bound in that seminorm give the approximation hypothesis. -/
theorem refinementOnAllTests {Tests : Type*}
    (readAt : ℕ → Tests → ℝ) (reference : ℕ → Tests) (bound : ℕ → ℝ)
    (bounded : ∀ p j, |readAt p (reference j)| ≤ bound j)
    (approximate : ∀ x : Tests, ∀ ε : ℝ, 0 < ε → ∃ j : ℕ, ∀ p,
        dist (readAt p x) (readAt p (reference j)) < ε)
    (periods : ℕ → ℕ) (increasing : StrictMono periods) :
    ∃ (indices : ℕ → ℕ), StrictMono indices ∧ StrictMono (periods ∘ indices) ∧
      ∀ x : Tests, ∃ value : ℝ,
        Tendsto (fun n => readAt (periods (indices n)) x) atTop (𝓝 value) := by
  obtain ⟨indices, limit, mono, periodMono, converges⟩ :=
    commonPeriodRefinement (fun p j => readAt p (reference j)) bound bounded periods increasing
  refine ⟨indices, mono, periodMono, ?_⟩
  intro x
  apply cauchySeq_tendsto_of_complete
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  have third : 0 < ε / 3 := by positivity
  obtain ⟨j, approx⟩ := approximate x (ε / 3) third
  obtain ⟨N, near⟩ := Metric.cauchySeq_iff.mp (converges j).cauchySeq (ε / 3) third
  refine ⟨N, ?_⟩
  intro n hn m hm
  let p := periods (indices n)
  let q := periods (indices m)
  have middle : dist (readAt p (reference j)) (readAt q (reference j)) < ε / 3 :=
    near n hn m hm
  have right : dist (readAt q (reference j)) (readAt q x) < ε / 3 := by
    simpa only [dist_comm] using approx q
  change dist (readAt p x) (readAt q x) < ε
  calc dist (readAt p x) (readAt q x) ≤
      dist (readAt p x) (readAt p (reference j)) +
      dist (readAt p (reference j)) (readAt q (reference j)) +
      dist (readAt q (reference j)) (readAt q x) := by
        grw [dist_triangle (readAt p x) (readAt q (reference j)) (readAt q x),
          dist_triangle (readAt p x) (readAt p (reference j)) (readAt q (reference j))]
       _ < ε := by linarith [approx p]

#print axioms iterateRemainderBound
#print axioms commonPeriodRefinement
#print axioms refinementOnAllTests

end WilsonReader.Assembly
