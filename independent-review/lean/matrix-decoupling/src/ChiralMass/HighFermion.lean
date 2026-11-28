import YM.CF.BProof.Wick.Dict
import YM.CF.BPress.Pf.Recursive

/-! The release's signed contraction under its row and column hypotheses,
and a norm bound for the manuscript's dressed occupied compression. -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.HighFermion

open YM.CF YM.CF.Fock YM.CF.Branch YM.CF.BProof.Stint
open scoped Matrix Matrix.Norms.L2Operator BigOperators

/-- Under the release's `Deck` and uniform input prices, the same matrix
that supplies the signed Fock coefficients has weighted row and column bounds.
The price is chosen before the finite site and slot types. -/
theorem signedContractionPrice {c r bound : ℝ}
    (hc : 0 < c) (hr : r < 1) (hb : 0 ≤ bound) (a p q u : Pay) :
    ∃ v : Pay, ∀ {I D G Y : Type} [Fintype I] [LinearOrder I] [Nonempty I]
      [Fintype Y] [DecidableEq Y] [TopologicalSpace D]
      {b : Stage Y I D G} {t : Tag b} {A P Q C : D → Op I},
      Capacity b bound → Earn a t t A → Earn p t t P → Earn q t t Q →
      Earn u t t.reverseV C → (∀ x, BProof.Double.Deck (A x) (P x) (Q x) (C x) c r) →
      Earn v (BProof.Double.dye t).reverseV (BProof.Double.dye t)
        (fun x => BProof.Double.cern (A x) (P x) (Q x) (C x)) ∧
      ∀ x, ‖BProof.Double.cern (A x) (P x) (Q x) (C x)‖ ≤ v.cash := by
  obtain ⟨v, hv⟩ := BProof.Double.pullF hc hr hb a p q u
  refine ⟨v, ?_⟩
  intro I D G Y _ _ _ _ _ _ b t A P Q C hcap hA hP hQ hC hdeck
  have he := hv hcap hA hP hQ hC hdeck
  exact ⟨he, fun x => he.norm x⟩

/-- `cern` is the coefficient of the *ordered* basis word in the actual
Fock quotient. The recursion also fixes its sign in longer words. -/
theorem signedContractionValue {I : Type} [Fintype I] [LinearOrder I] [Nonempty I]
    {p q : Finset I} {A C : Op I} {c r : ℝ} {x : Wave I}
    (h : BProof.Wick.Task A x) (hd : Disjoint p q)
    (deck : BProof.Double.Deck A (cutM p) (cutM q) C c r) :
    BProof.Wick.Scores (fun i j : BProof.Double.Tree I =>
      BProof.Double.cern A (cutM p) (cutM q) C i j)
      (BProof.Wick.claim basisKet x (BProof.Double.pressB p q C)) := by
  simpa only [BProof.Wick.issue_std] using
    BProof.Wick.finalGauge h hd deck (basisKet (n:=BProof.Double.Tree I))

section Dressed

variable {R : Type*} [NormedRing R] [NormOneClass R]

/-- For the finite compression take `M = K * W * C` and write the dressing
factor `Q = (1 + M)⁻¹`. This estimate uses only the right-inverse identity,
so the same proof applies in a unital submultiplicative kernel norm. -/
theorem dressInverseBound {M Q : R} (hQ : (1 + M) * Q = 1)
    (hM : ‖M‖ < 1) : ‖Q‖ ≤ (1 - ‖M‖)⁻¹ := by
  have hid : Q = 1 - M * Q := by
    rw [add_mul, one_mul] at hQ
    rw [← hQ, add_sub_cancel_right]
  have ht : ‖Q‖ ≤ 1 + ‖M‖ * ‖Q‖ := calc
    ‖Q‖ = ‖1 - M * Q‖ := congrArg norm hid
    _ ≤ ‖(1 : R)‖ + ‖M * Q‖ := norm_sub_le _ _
    _ ≤ 1 + ‖M‖ * ‖Q‖ := by rw [norm_one]; exact add_le_add_right (norm_mul_le M Q) 1
  rw [← one_div, le_div_iff₀ (sub_pos.mpr hM)]
  nlinarith

/-- Uniform bound for the exact contraction `(1+C)QΠ` of §119.6. -/
theorem dressedContractionBound (C M Q contraction : R) (hQ : (1 + M) * Q = 1)
    (hM : ‖M‖ < 1) : ‖(1 + C) * Q * contraction‖ ≤
      (1 + ‖C‖) * (1 - ‖M‖)⁻¹ * ‖contraction‖ := by
  have h₁ : ‖(1 : R) + C‖ ≤ 1 + ‖C‖ := by
    simpa only [norm_one] using (norm_add_le (1 : R) C)
  calc
    _ ≤ ‖(1 + C) * Q‖ * ‖contraction‖ := norm_mul_le _ _
    _ ≤ (‖(1 + C : R)‖ * ‖Q‖) * ‖contraction‖ :=
      mul_le_mul_of_nonneg_right (norm_mul_le _ _) (norm_nonneg _)
    _ ≤ _ := mul_le_mul_of_nonneg_right
      (mul_le_mul h₁ (dressInverseBound hQ hM) (norm_nonneg _) (by positivity)) (norm_nonneg _)

omit [NormOneClass R] in
/-- Perturbing the occupied graph changes the contraction by exactly this
left factor. The inverse here is an occupied overlap, which is gapped. -/
theorem dressedContractionDifference (C M Q contraction : R) (hQ : (1 + M) * Q = 1) :
    (1 + C) * Q * contraction - contraction = (C - M) * Q * contraction := by
  have hx : (1 + C) * Q - 1 = (C - M) * Q := calc
    _ = (1 + C) * Q - (1 + M) * Q := by rw [hQ]
    _ = (C - M) * Q := by rw [← sub_mul, add_sub_add_left_eq_sub]
  rw [← hx, sub_mul, one_mul]

end Dressed
end ChiralMass.HighFermion

#print axioms ChiralMass.HighFermion.signedContractionPrice
#print axioms ChiralMass.HighFermion.signedContractionValue
#print axioms ChiralMass.HighFermion.dressedContractionBound
#print axioms ChiralMass.HighFermion.dressedContractionDifference
