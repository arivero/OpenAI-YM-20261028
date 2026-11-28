import Tenfold.Run
import Tenfold.Full

set_option autoImplicit false
noncomputable section
namespace Tenfold
open Filter YM.Massive YM.QCD.Acre.Stratum.MarchQ.Suburb.Melt.Calendar.JuneP

/-- The two independently constructed sets of gauge and sea-quark
correlators pass the same public coupling calibration. Each fitted mass
vector is kept attached to its own Euclidean fields and reconstructed vacuum. -/
theorem scale_family (ε : ℝ) (hε : 0 < ε) (factor : ℝ) (hf : 1 ≤ factor) :
    ∀ᶠ β : ℝ in atTop, ∃ τ : ℝ, 0 < τ ∧
      ∃ small wide : Signals,
        TheoryAtFor β ε small ∧ TheoryAtFor β ε wide ∧
        OnScale (τ / factor^2) small ∧ OnScale τ wide := by
  filter_upwards [tenfold_ready ε hε factor hf] with β h
  obtain ⟨τ,hτ,hs,hw⟩ := h
  obtain ⟨small,bs,ts⟩ := ready_theory hs
  obtain ⟨wide,bw,tw⟩ := ready_theory hw
  exact ⟨τ,hτ,small,wide,ts,tw,bs,bw⟩

/-- An exactly tenfold change in the *nominal* mass scale q, with the
permitted uncertainty of the nonlinear measured response retained. -/
theorem nominal_tenfold (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ β : ℝ in atTop, ∃ τ : ℝ, 0 < τ ∧
      ∃ small wide : Signals,
        TheoryAtFor β ε small ∧ TheoryAtFor β ε wide ∧
        OnScale (τ / 10) small ∧ OnScale τ wide := by
  have h : (1:ℝ) ≤ Real.sqrt 10 := by
    have := Real.sq_sqrt (by norm_num : (0:ℝ)≤10)
    nlinarith [Real.sqrt_nonneg (10:ℝ)]
  simpa only [Real.sq_sqrt (by norm_num : (0:ℝ)≤10)] using
    scale_family ε hε (Real.sqrt 10) h

/-- At fixed reference coupling, amplify all fifteen *measured* mass
differences by at least the prescribed factor. With factor ≥ 10, the
quadratic separation in the nominal budgets absorbs both response bands.
The reference-coupling threshold is allowed to depend on the factor. -/
theorem amplify (ε : ℝ) (hε : 0 < ε) (factor : ℝ) (hf : 10 ≤ factor) :
    ∀ᶠ β : ℝ in atTop, ∃ small wide : Signals,
      TheoryAtFor β ε small ∧ TheoryAtFor β ε wide ∧
      ∀ i j : Fin 6, i < j →
        0 < small.bMass j - small.bMass i ∧
        factor * (small.bMass j - small.bMass i) ≤ wide.bMass j - wide.bMass i := by
  have hp : 0 < factor := by linarith
  filter_upwards [scale_family ε hε factor (by linarith)] with β h
  obtain ⟨τ,hτ,small,wide,hs,hw,bs,bw⟩ := h
  refine ⟨small,wide,hs,hw,?_⟩
  intro i j hij
  let d : ℝ := (j.val : ℝ) - i.val
  have hd : 0 < d := sub_pos.mpr (by exact_mod_cast hij)
  have hgap := bs i j hij
  have hwide := bw i j hij
  change 2*(τ/factor^2)*d ≤ _ ∧ _ ≤ 20*(τ/factor^2)*d at hgap
  change 2*τ*d ≤ _ ∧ _ ≤ 20*τ*d at hwide
  have hpositive : 0 < 2*(τ/factor^2)*d := by positivity
  refine ⟨hpositive.trans_le hgap.1,?_⟩
  have hratio : 20/factor ≤ (2:ℝ) := (div_le_iff₀ hp).2 (by linarith)
  calc
    factor * (small.bMass j-small.bMass i) ≤ factor*(20*(τ/factor^2)*d) :=
      mul_le_mul_of_nonneg_left hgap.2 hp.le
    _ = (20/factor)*(τ*d) := by field_simp
    _ ≤ 2*(τ*d) := mul_le_mul_of_nonneg_right hratio (mul_nonneg hτ.le hd.le)
    _ = 2*τ*d := by ring
    _ ≤ wide.bMass j-wide.bMass i := hwide.1

/-- Direct instance for the requested tenfold comparison of actual fitted masses. -/
theorem measured_tenfold (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ β : ℝ in atTop, ∃ small wide : Signals,
      TheoryAtFor β ε small ∧ TheoryAtFor β ε wide ∧
      ∀ i j : Fin 6, i < j →
        0 < small.bMass j - small.bMass i ∧
        10 * (small.bMass j - small.bMass i) ≤ wide.bMass j - wide.bMass i :=
  amplify ε hε 10 le_rfl

/-- No finite ceiling on the amplification *between two selected splits*.
Each narrow baseline may depend on the requested multiplier. -/
theorem unbounded_amplification (ε : ℝ) (hε : 0 < ε) (K : ℝ) :
    ∀ᶠ β : ℝ in atTop, ∃ small wide : Signals,
      TheoryAtFor β ε small ∧ TheoryAtFor β ε wide ∧
      ∀ i j : Fin 6, i < j →
        0 < small.bMass j - small.bMass i ∧
        K * (small.bMass j - small.bMass i) < wide.bMass j - wide.bMass i := by
  let factor := max 10 (K+1)
  have h10 : (10:ℝ) ≤ factor := le_max_left _ _
  have hK : K < factor := lt_of_lt_of_le (by linarith : K<K+1) (le_max_right _ _)
  filter_upwards [amplify ε hε factor h10] with β h
  obtain ⟨small,wide,hs,hw,h⟩ := h
  refine ⟨small,wide,hs,hw,?_⟩
  intro i j hij
  obtain ⟨pos,larger⟩ := h i j hij
  exact ⟨pos,(mul_lt_mul_of_pos_right hK pos).trans_le larger⟩

#print axioms nominal_tenfold
#print axioms amplify
#print axioms measured_tenfold
#print axioms unbounded_amplification
end Tenfold
