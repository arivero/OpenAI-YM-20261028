import Mathlib.Tactic

/-! Algebra of conventional one-loop heavy-quark matching. All inputs here
are logarithms of positive energies in one reference unit. These definitions
do not assert a matching from the constructive coupling or axial masses. -/
set_option autoImplicit false
noncomputable section
namespace Tenfold.Thresholds

def coefficient (k : ℕ) : ℝ := 11 - 2 * (k:ℝ) / 3

def heavySum (k : ℕ) (m : Fin 6 → ℝ) : ℝ :=
  ∑ i, if k ≤ i.val then m i else 0

/-- Log Λ with k active flavors, given log Λ₆ and the log thresholds. -/
noncomputable def matchedLog (k : ℕ) (m : Fin 6 → ℝ) (uv : ℝ) : ℝ :=
  (7*uv + (2/3)*heavySum k m) / coefficient k

/-- The ultraviolet boundary value needed for a given low-energy log scale. -/
noncomputable def uvFor (k : ℕ) (m : Fin 6 → ℝ) (low : ℝ) : ℝ :=
  (coefficient k * low - (2/3)*heavySum k m) / 7

private theorem coefficient_pos (k : ℕ) (hk : k ≤ 6) : 0 < coefficient k := by
  have h : (k:ℝ) ≤ 6 := by exact_mod_cast hk
  unfold coefficient
  linarith

theorem matched_inverse {k : ℕ} (hk : k ≤ 6) (m : Fin 6 → ℝ) (low : ℝ) :
    matchedLog k m (uvFor k m low) = low := by
  unfold matchedLog uvFor
  apply (div_eq_iff (coefficient_pos k hk).ne').2
  ring

theorem allowed_interval {k : ℕ} (hk : k ≤ 6)
    (m : Fin 6 → ℝ) (uv lo hi : ℝ) :
    (lo < matchedLog k m uv ∧ matchedLog k m uv < hi) ↔
      (uvFor k m lo < uv ∧ uv < uvFor k m hi) := by
  unfold matchedLog uvFor
  rw [lt_div_iff₀ (coefficient_pos k hk), div_lt_iff₀ (coefficient_pos k hk),
    div_lt_iff₀ (by norm_num : (0:ℝ)<7), lt_div_iff₀ (by norm_num : (0:ℝ)<7)]
  constructor <;> rintro ⟨a,b⟩ <;> constructor <;> linarith

private theorem heavySum_shift {k : ℕ} (hk : k ≤ 6) (m : Fin 6 → ℝ) (c : ℝ) :
    heavySum k (fun i => m i+c) = heavySum k m + (6-(k:ℝ))*c := by
  interval_cases k <;> norm_num [heavySum, Fin.sum_univ_succ] <;> ring

/-- A change in the overall energy unit shifts all logs by c. -/
theorem common_scale_covariance {k : ℕ} (hk : k ≤ 6)
    (m : Fin 6 → ℝ) (uv c : ℝ) :
    matchedLog k (fun i => m i+c) (uv+c) = matchedLog k m uv + c := by
  unfold matchedLog
  rw [heavySum_shift hk]
  field_simp [(coefficient_pos k hk).ne']
  unfold coefficient
  ring

/-- Strict inequality at every threshold. Degenerate thresholds can remove
some of the intermediate windows. -/
def HasLightCount (k : ℕ) (m : Fin 6 → ℝ) (low : ℝ) : Prop :=
  ∀ i : Fin 6, (i.val < k → m i < low) ∧ (k ≤ i.val → low < m i)

/-- Every cut of a strictly ordered finite spectrum has a separating real value. -/
theorem exists_separating_cut {k : ℕ} (hk : k ≤ 6) (m : Fin 6 → ℝ) (hm : StrictMono m) :
    ∃ cut : ℝ, HasLightCount k m cut := by
  by_cases h0 : k=0
  · subst k
    refine ⟨m 0-1, ?_⟩
    intro i
    exact ⟨fun h => False.elim (Nat.not_lt_zero _ h),
      fun _ => lt_of_lt_of_le (by linarith : m 0-1<m 0) (hm.monotone (Fin.zero_le i))⟩
  by_cases h6 : k=6
  · subst k
    refine ⟨m 5+1, ?_⟩
    intro i
    have hlast : i ≤ (5:Fin 6) := by change i.val ≤ 5; omega
    exact ⟨fun _ => lt_of_le_of_lt (hm.monotone hlast) (by linarith),
      fun h => False.elim ((Nat.not_le_of_lt i.isLt) h)⟩
  let a : Fin 6 := ⟨k-1,by omega⟩
  let b : Fin 6 := ⟨k,by omega⟩
  have hab : m a < m b := hm (by change k-1<k; omega)
  let y := (m a + m b)/2
  refine ⟨y, ?_⟩
  intro i
  constructor
  · intro hi
    have hia : i ≤ a := by change i.val ≤ k-1; omega
    exact (hm.monotone hia).trans_lt (by unfold y; linarith)
  · intro hi
    have hbi : b ≤ i := hi
    exact lt_of_lt_of_le (by unfold y; linarith : y<m b) (hm.monotone hbi)

/-- For any fixed six distinct thresholds, varying the ultraviolet input
realizes every count 0 … 6 in the sharp one-loop model. -/
theorem every_count {k : ℕ} (hk : k ≤ 6) (m : Fin 6 → ℝ) (hm : StrictMono m) :
    ∃ uv : ℝ, HasLightCount k m (matchedLog k m uv) := by
  obtain ⟨cut,hcut⟩ := exists_separating_cut hk m hm
  exact ⟨uvFor k m cut, (matched_inverse hk m cut).symm ▸ hcut⟩

/-- A separation by log-margin h on both sides takes a log mass gap > 2h. -/
theorem guarded_window (lo hi h : ℝ) :
    (∃ low : ℝ, lo+h < low ∧ low < hi-h) ↔ 2*h < hi-lo := by
  constructor
  · rintro ⟨low,hl,hh⟩
    linarith
  · intro hgap
    exact ⟨(lo+hi)/2, by linarith, by linarith⟩

#print axioms allowed_interval
#print axioms common_scale_covariance
#print axioms every_count
#print axioms guarded_window
end Tenfold.Thresholds
