import YM.CF.Matter.Mass
import YM.CF.Matter.Anomaly

set_option autoImplicit false
noncomputable section
namespace ChiralMass

open YM.CF YM.CF.SU
open scoped Matrix Matrix.Norms.L2Operator Topology Kronecker BigOperators
attribute [local instance] YM.CF.opCStarAlgebra

/-- The same gauge group and one-generation representation as the release. -/
abbrev Slots (N : ℕ) := Fin N × SU.Sheet

def action (N : ℕ) (g : SU.E) : Op (Slots N) :=
  (1 : Op (Fin N)) ⊗ₖ SU.each (SU.fund g)

theorem action_one (N : ℕ) : action N 1 = 1 := by
  simp only [action, SU.fund_one, SU.each_one, Matrix.one_kronecker_one]

theorem action_mul (N : ℕ) (g h : SU.E) :
    action N (g*h) = action N g * action N h := by
  simp only [action, SU.fund_mul, SU.each_mul, op_kron_mul, mul_one]

theorem action_three (g : SU.E) : action 3 g = (SU.matter g).val := rfl

def sheetCharge (i : SU.Sheet) : ℕ := SU.charge (0, i)

theorem action_central (N : ℕ) :
    action N SU.central = Matrix.diagonal (fun i : Slots N => SU.z ^ sheetCharge i.2) := by
  change (1 : Op (Fin N)) ⊗ₖ SU.each (Matrix.diagonal fun _ => SU.z) = _
  have he : cc (Matrix.diagonal fun _ : SU.F => SU.z) =
      Matrix.diagonal (fun _ => SU.z ^ 4) := by
    ext i j
    by_cases h : i=j <;> simp [h, SU.z_star]
  simp only [SU.each, ExTwo.wedge_diag, he]
  ext ⟨b,i⟩ ⟨d,j⟩
  by_cases e : b=d <;> cases i <;> cases j <;>
    simp [Matrix.diagonal_apply, Join.both, sheetCharge, SU.charge,
      SU.F, Slots, SU.Sheet, sq, e]

/-- A complex bilinear in two left Weyl fields, with arbitrary generation mixing. -/
def InvariantMass (N : ℕ) (B : Op (Slots N)) : Prop :=
  ∀ g : SU.E, (action N g)ᵀ * B * action N g = B

theorem invariantMass_iff_zero (N : ℕ) (B : Op (Slots N)) :
    InvariantMass N B ↔ B=0 := by
  constructor
  · intro h
    have he := h SU.central
    rw [action_central, Matrix.diagonal_transpose] at he
    ext i j
    by_contra hij
    have hn : B i j ≠ 0 := hij
    have hij' := Matrix.ext_iff.mpr he i j
    rw [Matrix.mul_diagonal, Matrix.diagonal_mul] at hij'
    apply SU.charge_protect (0,i.2) (0,j.2) (SU.z_prim.dvd_of_pow_eq_one _ ?_)
    apply mul_right_cancel₀ hn
    rw [one_mul,pow_add]
    calc
      _ = SU.z ^ sheetCharge i.2 * B i j * SU.z ^ sheetCharge j.2 := by
        unfold sheetCharge
        ring
      _ = B i j := hij'
  · rintro rfl g
    simp

def dAction (N : ℕ) (X : Op SU.F) : Op (Slots N) :=
  (1 : Op (Fin N)) ⊗ₖ SU.sheetD X

theorem trace_power (N : ℕ) (X : Op SU.F) (k : ℕ) :
    ((dAction N X)^k).trace =
      (N:ℂ) * (((ExTwo.gen X)^k).trace + ((cc X)^k).trace) := by
  have hp (j : ℕ) : (dAction N X)^j =
      (1 : Op (Fin N)) ⊗ₖ Join.both ((ExTwo.gen X)^j) ((cc X)^j) := by
    induction j with
    | zero => simp only [pow_zero, Join.both_one, Matrix.one_kronecker_one]
    | succ j ih =>
      rw [pow_succ, ih, dAction, SU.sheetD, op_kron_mul, mul_one, Join.both_mul,
        pow_succ, pow_succ]
  rw [hp, Matrix.trace_kronecker, Matrix.trace_one]
  simp [Matrix.trace, Fintype.sum_sum_type, Join.both]

/-- Cancellation of the local anomaly polynomial and the screening index,
for N generations of the original matched representations. -/
theorem local_indices (N : ℕ) (X : Op SU.F) (h : SU.suLie X) :
    (dAction N X).trace = 0 ∧ ((dAction N X)^2).trace = 4*(N:ℂ)*(X^2).trace ∧
      ((dAction N X)^3).trace = 0 := by
  rw [show Matrix.trace (dAction N X) = _ from congrArg Matrix.trace (pow_one (dAction N X)).symm,
    trace_power, trace_power, trace_power, pow_one, pow_one, ExTwo.trace_gen,
    ExTwo.quad_gen, ExTwo.cubic_gen]
  simp only [cc, h.skew, ← Matrix.transpose_pow, Matrix.trace_transpose, Matrix.trace_neg, h.erase]
  rw [Odd.neg_pow (by decide : Odd 3), Matrix.trace_neg]
  norm_num [SU.F,h.erase]
  ring

def beta0 (N : ℕ) : ℝ := (55 - 4 * (N:ℝ)) / 3

theorem beta0_positive_iff (N : ℕ) : 0 < beta0 N ↔ N ≤ 13 := by
  unfold beta0
  constructor
  · intro h
    by_contra! hn
    have hN : (14 : ℝ) ≤ N := by exact_mod_cast hn
    linarith
  · intro h
    have hN : (N : ℝ) ≤ 13 := by exact_mod_cast h
    linarith

theorem beta0_release_iff (N : ℕ) : beta0 N = 43/3 ↔ N = 3 := by
  unfold beta0
  constructor
  · intro h
    have hN : (N:ℝ) = 3 := by linarith
    exact_mod_cast hN
  · rintro rfl
    norm_num

/-- Compatibility of the proposed slope with the unchanged lower edge in
November (121.4). This is a test of a proof schedule, not of existence. -/
theorem original_center_band (N : ℕ) :
    (3/4:ℝ) ≤ beta0 N/(55/3) ↔ N ≤ 3 := by
  unfold beta0
  constructor
  · intro h
    by_contra! hn
    have hN : (4:ℝ) ≤ N := by exact_mod_cast hn
    linarith
  · intro h
    have hN : (N:ℝ) ≤ 3 := by exact_mod_cast h
    linarith

theorem original_holomorphic_lower_edge (N : ℕ) :
    (53/100:ℝ) < beta0 N/(55/3) ↔ N ≤ 6 := by
  unfold beta0
  constructor
  · intro h
    by_contra! hn
    have hN : (7:ℝ) ≤ N := by exact_mod_cast hn
    linarith
  · intro h
    have hN : (N:ℝ) ≤ 6 := by exact_mod_cast h
    linarith

end ChiralMass

#print axioms ChiralMass.invariantMass_iff_zero
#print axioms ChiralMass.local_indices
#print axioms ChiralMass.beta0_positive_iff
#print axioms ChiralMass.beta0_release_iff
#print axioms ChiralMass.original_center_band
#print axioms ChiralMass.original_holomorphic_lower_edge
