import YM.CF.Lattice.Joint
import Mathlib.Probability.Distributions.Gaussian.Multivariate
import Mathlib.Algebra.Order.Chebyshev
import Mathlib

/-! An unconstrained fundamental scalar on the original SU(5) links. The
new field is integrated independently of the auxiliary orientation field. -/
set_option autoImplicit false
set_option maxHeartbeats 250000
noncomputable section
namespace ChiralMass.HiggsField
open YM YM.CF YM.CF.SU YM.CF.Lat YM.Lattice MeasureTheory ProbabilityTheory
open scoped Topology Matrix.Norms.L2Operator BigOperators
attribute [local instance] YM.CF.opCStarAlgebra

abbrev Field (l : Side) := Site l → Vect

def gaussian (l : Side) : Measure (Field l) := Measure.pi (fun _ => stdGaussian Vect)
instance (l : Side) : IsProbabilityMeasure (gaussian l) := by unfold gaussian; infer_instance

variable {l : Side}

def normSum (h : Field l) : ℝ := ∑ x, ‖h x‖^2
def quartic (h : Field l) : ℝ := ∑ x, (‖h x‖^2)^2
def kinetic (u : Bkg l) (h : Field l) : ℝ :=
  ∑ a : Axis, ∑ x : Site l, ‖h x - turn (u (x,a)) (h (advance a x))‖^2

theorem normSum_nonneg (h : Field l) : 0 ≤ normSum h :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _
theorem quartic_nonneg (h : Field l) : 0 ≤ quartic h :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _
theorem kinetic_nonneg (u : Bkg l) (h : Field l) : 0 ≤ kinetic u h :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem normSum_cont : Continuous (normSum (l:=l)) := by
  unfold normSum; fun_prop
theorem quartic_cont : Continuous (quartic (l:=l)) := by
  unfold quartic; fun_prop
theorem kinetic_cont : Continuous (fun p : Bkg l × Field l => kinetic p.1 p.2) := by
  unfold kinetic
  fun_prop

theorem quartic_controls (h : Field l) :
    normSum h ^ 2 ≤ (Fintype.card (Site l):ℝ) * quartic h := by
  exact sq_sum_le_card_mul_sum_sq (s:=Finset.univ) (f:=fun x => ‖h x‖^2)

theorem kinetic_controls (u : Bkg l) (h : Field l) : kinetic u h ≤ 16*normSum h := by
  have pair (a : Axis) (x : Site l) : ‖h x - turn (u (x,a)) (h (advance a x))‖^2 ≤
      2 * ‖h x‖^2 + 2 * ‖h (advance a x)‖^2 := by
    have hb := norm_sub_le (h x) (turn (u (x,a)) (h (advance a x)))
    rw [turn_norm] at hb
    have he := pow_le_pow_left₀ (norm_nonneg _) hb 2
    nlinarith only [he,sq_nonneg (‖h x‖ - ‖h (advance a x)‖)]
  have axis (a : Axis) : (∑ x : Site l, ‖h x - turn (u (x,a)) (h (advance a x))‖^2) ≤
      4*normSum h := by
    apply (Finset.sum_le_sum (fun x _ => pair a x)).trans_eq
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum,
      Equiv.sum_comp (advance a) (fun x => ‖h x‖^2)]
    unfold normSum
    ring
  exact (Finset.sum_le_sum (fun a _ => axis a)).trans_eq (by
    simp [YM.Axis]; ring)

theorem turn_comp (g k : SU.E) (v : Vect) : turn (g*k) v = turn g (turn k v) := by
  unfold turn
  rw [fund_mul]
  unfold acts
  rw [map_mul]
  rfl

theorem kinetic_gauge (g : Site l → SU.E) (u : Bkg l) (h : Field l) :
    kinetic (YM.Lattice.gauge g u) (fun x => turn (g x) (h x)) = kinetic u h := by
  unfold kinetic
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro x _
  have e : (YM.Lattice.gauge g u) (x,a) * g (advance a x) = g x * u (x,a) := by
    change (g x * u (x,a) * (g (x+step a))⁻¹) * g (x+step a) = _
    group
  rw [← turn_comp,e,turn_comp]
  have lin := (acts (fund (g x))).map_sub (h x) (turn (u (x,a)) (h (advance a x)))
  change turn (g x) (h x - turn (u (x,a)) (h (advance a x))) =
    turn (g x) (h x) - turn (g x) (turn (u (x,a)) (h (advance a x))) at lin
  dsimp only
  rw [← lin, turn_norm]

end ChiralMass.HiggsField
#print axioms ChiralMass.HiggsField.kinetic_gauge
#print axioms ChiralMass.HiggsField.kinetic_controls
#print axioms ChiralMass.HiggsField.quartic_controls
