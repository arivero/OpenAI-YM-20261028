import YM.Massive.Target.Statement

/-! Exact finite algebra on the frozen QCD target's actual ordered-pair loss.
The constructed readings are a signal-level illustration, not a model of Goal. -/

open YM.Massive
open scoped BigOperators

namespace QCDTargetReadings

noncomputable def fourEdge (t : ℝ) (i j : Copies) : ℝ :=
  if (i.val = 0 ∧ j.val = 1) ∨ (i.val = 1 ∧ j.val = 0) ∨
     (i.val = 2 ∧ j.val = 3) ∨ (i.val = 3 ∧ j.val = 2) then t
  else if (i.val = 0 ∧ j.val = 2) ∨ (i.val = 2 ∧ j.val = 0) ∨
     (i.val = 1 ∧ j.val = 3) ∨ (i.val = 3 ∧ j.val = 1) then -t else 0

/-- A nonzero symmetric raw-reading residual has zero effect on the fit:
the actual 30-ordered-pair loss is changed by a constant independent of u. -/
theorem blind_loss (b : Copies → Copies → ℝ) (u v : Copies → ℝ) (t : ℝ) :
    Signals.loss (fun i j => b i j + fourEdge t i j) u - Signals.loss b u =
    Signals.loss (fun i j => b i j + fourEdge t i j) v - Signals.loss b v := by
  simp only [Signals.loss, Fin.sum_univ_succ, Fin.sum_univ_zero]
  norm_num [fourEdge, Fin.val_succ, Fin.succ_inj, Fin.ext_iff]
  ring

theorem fourEdge_symmetric (t : ℝ) (i j : Copies) : fourEdge t i j = fourEdge t j i := by
  fin_cases i <;> fin_cases j <;> norm_num [fourEdge, Fin.val_succ]

theorem fourEdge_nonzero (t : ℝ) (ht : t ≠ 0) : fourEdge t 0 1 ≠ 0 := by
  simpa [fourEdge] using ht

/-- The same set of minimizers survives the nonzero balanced perturbation. -/
theorem fit_preserved (b : Copies → Copies → ℝ) (u : Copies → ℝ) (t : ℝ)
    (h : ∀ v, Signals.loss b u ≤ Signals.loss b v) :
    ∀ v, Signals.loss (fun i j => b i j + fourEdge t i j) u ≤
      Signals.loss (fun i j => b i j + fourEdge t i j) v := by
  intro v
  have hi := blind_loss b u v t
  have hv := h v
  linarith

/-- Any sufficiently small residual remains in the raw axial tolerance. -/
theorem arbitrary_tolerance (r : Copies → ℝ) (margin t : ℝ)
    (ht : |t| ≤ margin / 100) :
    ∀ i j, |((r i + r j) + fourEdge t i j) - (r i + r j)| ≤ margin / 100 := by
  intro i j
  have hb : |fourEdge t i j| ≤ margin / 100 := by
    have hm : 0 ≤ margin / 100 := (abs_nonneg t).trans ht
    unfold fourEdge
    split_ifs <;> first | exact ht | simpa only [abs_neg] using ht | simpa only [abs_zero] using hm
  have heq : (r i + r j) + fourEdge t i j - (r i + r j) = fourEdge t i j := by ring
  rw [heq]
  exact hb

/-- For ideal pair sums this nonzero symmetric residual fits inside the actual
`Read.axialPaid` error margin. This is only a numerical signal test. -/
theorem tolerance_test (r : Copies → ℝ) (margin : ℝ) (hm : 0 < margin) :
    (∀ i j, |((r i + r j) + fourEdge (margin / 200) i j) - (r i + r j)| ≤ margin / 100) ∧
    fourEdge (margin / 200) 0 1 ≠ 0 := by
  constructor
  · intro i j
    have ht : 0 ≤ margin / 200 := by positivity
    have hb : |fourEdge (margin / 200) i j| ≤ margin / 100 := by
      unfold fourEdge
      split_ifs <;> simp [abs_of_nonneg ht, abs_neg] <;> linarith
    have heq : (r i + r j) + fourEdge (margin / 200) i j - (r i + r j) =
        fourEdge (margin / 200) i j := by ring
    rw [heq]
    exact hb
  · apply fourEdge_nonzero
    positivity

/-- Project mass observations directly out of the actual existential target. -/
theorem target_has_signals {β ε : ℝ} (h : TheoryAt β ε) :
    ∃ (C : Sequence) (s : Signals), s.Read C ∧ s.Masses := by
  obtain ⟨C, P, F, m, s, B, T, S, V, hβ, hgeo, hpath, hsys, hread, hrest⟩ := h
  exact ⟨C, s, hread, hrest.2.2.2.2.1⟩

#print axioms blind_loss
#print axioms fourEdge_symmetric
#print axioms fourEdge_nonzero
#print axioms fit_preserved
#print axioms arbitrary_tolerance
#print axioms tolerance_test
#print axioms target_has_signals
end QCDTargetReadings
