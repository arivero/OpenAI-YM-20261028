import Mathlib

/-! Arithmetic of the one-loop equations with one unconstrained complex
fundamental scalar, the original chiral families and only an up Yukawa.
These equations are a perturbative input, separate from the lattice theorem.
x_i = y_i²/g² and r = λ/g² in V = λ (H†H)². -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.UVBounds

def gauge (N : ℕ) : ℝ := (109-8*(N:ℝ))/6

def reducedQuartic (N : ℕ) (r sumX sumXsq : ℝ) : ℝ :=
  36*r^2 + (2*gauge N - 144/5 + 12*sumX)*r + 99/25 - 6*sumXsq

def upEquation (N : ℕ) (x sumX : ℝ) : ℝ := x*(3*x+3*sumX+gauge N-108/5)

/-- Roots of the one-loop ratio equation have a common value on the nonzero up spectrum. -/
theorem active_equal {N : ℕ} {x y s : ℝ} (hx : x ≠ 0) (hy : y ≠ 0)
    (ex : upEquation N x s = 0) (ey : upEquation N y s = 0) : x=y := by
  have h1 := (mul_eq_zero.mp ex).resolve_left hx
  have h2 := (mul_eq_zero.mp ey).resolve_left hy
  linarith

private theorem crosses {f : ℝ → ℝ} (hc : Continuous f) {b : ℝ} (hb : 0 < b)
    (h0 : f 0 < 0) (h1 : 0 < f b) : ∃ r : ℝ, 0 < r ∧ r < b ∧ f r=0 := by
  obtain ⟨r,hr,he⟩ := intermediate_value_Icc hb.le hc.continuousOn (show 0 ∈ Set.Icc (f 0) (f b) from ⟨h0.le,h1.le⟩)
  refine ⟨r,lt_of_le_of_ne hr.1 ?_,lt_of_le_of_ne hr.2 ?_,he⟩
  · rintro rfl
    exact h0.ne he
  · rintro rfl
    exact h1.ne' he

/-- The one-loop zero-Yukawa slice has an asymptotically free gauge coupling
and a positive fixed ratio for the quartic precisely for 12 or 13 generations. -/
theorem zero_yukawa_window (N : ℕ) :
    (0 < gauge N ∧ ∃ r : ℝ, 0 < r ∧ reducedQuartic N r 0 0=0) ↔ N=12 ∨ N=13 := by
  constructor
  · rintro ⟨hg,r,hr,eq⟩
    have h13 : N ≤ 13 := by
      unfold gauge at hg
      by_contra! h
      have hc : (14:ℝ) ≤ N := by exact_mod_cast h
      linarith
    have h12 : 12 ≤ N := by
      by_contra! h
      have hc : (N:ℝ) ≤ 11 := by exact_mod_cast (show N≤11 by omega)
      unfold reducedQuartic gauge at eq
      nlinarith only [eq,sq_nonneg (r-109/360),mul_nonneg (sub_nonneg.mpr hc) hr.le]
    omega
  · intro h
    have aux (N : ℕ) (h : N=12 ∨ N=13) : ∃ r : ℝ, 0 < r ∧ reducedQuartic N r 0 0 = 0 := by
      obtain ⟨r,hr,_,he⟩ := crosses (f:=fun r => -reducedQuartic N r 0 0)
        (by unfold reducedQuartic; fun_prop) (by norm_num : (0:ℝ)<1/3)
        (by rcases h with rfl|rfl <;> norm_num [reducedQuartic,gauge])
        (by rcases h with rfl|rfl <;> norm_num [reducedQuartic,gauge])
      exact ⟨r,hr,neg_eq_zero.mp he⟩
    exact ⟨by rcases h with rfl|rfl <;> norm_num [gauge],aux N h⟩

def activeRatio (k : ℕ) : ℝ := 223/(90*((k:ℝ)+1))

/-- In three generations each rank 1, 2 and 3 gives a positive quartic
ratio and a complete fixed ray for this up-only one-loop system. -/
theorem three_generation_rays (k : ℕ) (lo : 1 ≤ k) (hi : k ≤ 3) :
    let x := activeRatio k
    0 < gauge 3 ∧ 0 < x ∧ upEquation 3 x (k*x) = 0 ∧
    upEquation 3 0 (k*x) = 0 ∧
    ∃ r : ℝ, 0 < r ∧ r < 1 ∧ reducedQuartic 3 r (k*x) (k*x^2) = 0 := by
  dsimp only
  refine ⟨by norm_num [gauge], by unfold activeRatio; positivity, ?_,by simp [upEquation],?_⟩
  · interval_cases k <;> norm_num [upEquation,activeRatio,gauge]
  · apply crosses (by unfold reducedQuartic; fun_prop) zero_lt_one
    · interval_cases k <;> norm_num [reducedQuartic,activeRatio,gauge]
    · interval_cases k <;> norm_num [reducedQuartic,activeRatio,gauge]

def rankOne (N : ℕ) : ℝ := (108/5-gauge N)/6

/-- Linearized down Yukawa coefficients in the empty and occupied ten slots. -/
def emptyDown (N : ℕ) := gauge N - 18 + 3*rankOne N
def occupiedDown (N : ℕ) := emptyDown N - (9/2)*rankOne N

theorem down_damping (N : ℕ) :
    emptyDown N < 0 ↔ 3 ≤ N := by
  unfold emptyDown rankOne gauge
  constructor
  · intro h
    by_contra! hn
    have hc : (N:ℝ) ≤ 2 := by exact_mod_cast (show N≤2 by omega)
    linarith
  · intro h
    have hc : (3:ℝ) ≤ N := by exact_mod_cast h
    linarith

theorem rank_one_rays (N : ℕ) (lo : 2 ≤ N) (hi : N ≤ 13) :
    let x := rankOne N
    0 < gauge N ∧ 0 < x ∧ upEquation N x x=0 ∧
    ∃ r : ℝ, 0 < r ∧ r < 4 ∧ reducedQuartic N r x (x^2) = 0 := by
  dsimp only
  refine ⟨?_,?_,?_,?_⟩
  · unfold gauge; have hc : (N:ℝ) ≤ 13 := by exact_mod_cast hi
    linarith
  · unfold rankOne gauge
    linarith only [Nat.cast_nonneg (α:=ℝ) N]
  · unfold upEquation rankOne; ring
  · apply crosses (by unfold reducedQuartic; fun_prop) (by norm_num : (0:ℝ)<4)
    · interval_cases N <;> norm_num [reducedQuartic,rankOne,gauge]
    · interval_cases N <;> norm_num [reducedQuartic,rankOne,gauge]

theorem three_damping : rankOne 3 = 223/180 ∧ emptyDown 3 = -7/60 ∧
    occupiedDown 3 = -683/120 := by
  norm_num [emptyDown,occupiedDown,rankOne,gauge]

/-- Occupied up projector and one full-rank down tangent in real flavor coordinates. -/
def occupiedProjector : Matrix (Fin 3) (Fin 3) ℝ := fun i j => if i=0 ∧ j=0 then 1 else 0
def downTangent : Matrix (Fin 3) (Fin 3) ℝ := fun i j => if i=j ∨ (i=0 ∧ j=1) then 1 else 0

theorem mixing_tangent : downTangent.det = 1 ∧
    (occupiedProjector * (downTangent.transpose * downTangent) -
      (downTangent.transpose * downTangent) * occupiedProjector) 0 1 = 1 := by
  have h01 : (0:Fin 3) ≠ 1 := by decide
  have h02 : (0:Fin 3) ≠ 2 := by decide
  have h12 : (1:Fin 3) ≠ 2 := by decide
  constructor
  · rw [Matrix.det_fin_three]
    norm_num [downTangent,h01,h02,h12,Ne.symm h01,Ne.symm h02,Ne.symm h12]
  · simp only [Matrix.sub_apply,Matrix.mul_apply,Fin.sum_univ_three,Matrix.transpose_apply]
    norm_num [downTangent,occupiedProjector,h01,h02,h12,Ne.symm h01,Ne.symm h02,Ne.symm h12]

end ChiralMass.UVBounds
#print axioms ChiralMass.UVBounds.active_equal
#print axioms ChiralMass.UVBounds.zero_yukawa_window
#print axioms ChiralMass.UVBounds.three_generation_rays

#print axioms ChiralMass.UVBounds.rank_one_rays
#print axioms ChiralMass.UVBounds.down_damping
#print axioms ChiralMass.UVBounds.three_damping
#print axioms ChiralMass.UVBounds.mixing_tangent
