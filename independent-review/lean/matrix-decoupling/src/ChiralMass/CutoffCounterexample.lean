import Mathlib

/-! A bounded triangular family with identical ultraviolet values and
pointwise convergent increments at the harmonic majorant. -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.CutoffCounterexample
open Filter
open scoped Topology

def direction (n : ℕ) : ℝ := if n % 2 = 0 then 1 else -1
def row (n q : ℕ) : ℝ :=
  1 + direction n * (((n:ℝ)+1)-(q:ℝ))/(4*((n:ℝ)+1))

theorem endpoint (n : ℕ) : row n (n+1)=1 := by simp [row]

theorem bounded (n q : ℕ) (hq : q≤n+1) : 3/4 ≤ row n q ∧ row n q ≤ 5/4 := by
  have hp : (0:ℝ)<4*((n:ℝ)+1) := by positivity
  have hc : (q:ℝ) ≤ (n:ℝ)+1 := by exact_mod_cast hq
  have hn := Nat.cast_nonneg (α:=ℝ) q
  unfold row direction
  split <;> constructor <;> field_simp <;> linarith

theorem increment (n q : ℕ) : row n (q+1)-row n q = -direction n/(4*((n:ℝ)+1)) := by
  unfold row
  rw [Nat.cast_add,Nat.cast_one]
  ring

theorem norm_increment (n q : ℕ) : |row n (q+1)-row n q| = 1/(4*((n:ℝ)+1)) := by
  rw [increment,abs_div,abs_neg,abs_of_pos (by positivity : (0:ℝ)<4*((n:ℝ)+1))]
  unfold direction
  split <;> norm_num

theorem harmonic_price (n q : ℕ) (hq : q≤n) :
    |row n (q+1)-row n q| ≤ 1/(4*((q:ℝ)+1)) := by
  rw [norm_increment]
  exact one_div_le_one_div_of_le (by positivity) (by gcongr)

theorem increments_vanish (q : ℕ) : Tendsto (fun n => row n (q+1)-row n q) atTop (𝓝 0) := by
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  simp only [Real.norm_eq_abs,norm_increment,one_div]
  apply Filter.Tendsto.inv_tendsto_atTop
  exact (tendsto_atTop_add_const_right _ 1 tendsto_natCast_atTop_atTop).const_mul_atTop
    (by norm_num : (0:ℝ)<4)

theorem observing_nonconvergence : ¬∃ x : ℝ, Tendsto (fun n => row n 0) atTop (𝓝 x) := by
  rintro ⟨x,h⟩
  have ev : Tendsto (fun k : ℕ => 2*k) atTop atTop :=
    tendsto_atTop_mono (fun k => by simp only [id_eq]; omega) tendsto_id
  have od : Tendsto (fun k : ℕ => 2*k+1) atTop atTop :=
    tendsto_atTop_mono (fun k => by simp only [id_eq]; omega) tendsto_id
  have a (k : ℕ) : row (2*k) 0 = 5/4 := by
    unfold row direction
    rw [if_pos (by omega)]
    push_cast
    field_simp
    ring
  have b (k : ℕ) : row (2*k+1) 0 = 3/4 := by
    unfold row direction
    rw [if_neg (by omega)]
    push_cast
    field_simp
    ring
  have ha : (5/4:ℝ)=x := tendsto_nhds_unique tendsto_const_nhds
    (by simpa only [Function.comp_def,a] using h.comp ev)
  have hb : (3/4:ℝ)=x := tendsto_nhds_unique tendsto_const_nhds
    (by simpa only [Function.comp_def,b] using h.comp od)
  linarith

end ChiralMass.CutoffCounterexample
#print axioms ChiralMass.CutoffCounterexample.endpoint
#print axioms ChiralMass.CutoffCounterexample.bounded
#print axioms ChiralMass.CutoffCounterexample.harmonic_price
#print axioms ChiralMass.CutoffCounterexample.increments_vanish
#print axioms ChiralMass.CutoffCounterexample.observing_nonconvergence
