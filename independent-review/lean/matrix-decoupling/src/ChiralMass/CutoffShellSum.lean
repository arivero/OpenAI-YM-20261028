import Mathlib
import ChiralMass.JointShell

/-! A cutoff-depth criterion for the remainder after extracting a cubic
shell correction. The sequence is measured in physical-scale coordinates. -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.CutoffShellSum
open Filter
open scoped Topology BigOperators

theorem summable_relative_tail {E : Type*} [NormedAddCommGroup E] [CompleteSpace E]
    (r : ℕ → E) (K : ℝ)
    (price : ∀ n, ‖r n‖ ≤ K * (((n:ℝ)+1) ^ 2)⁻¹) : Summable r := by
  have base : Summable (fun n : ℕ => ((n:ℝ)^2)⁻¹) :=
    Real.summable_nat_pow_inv.mpr (by decide)
  have shift := (summable_nat_add_iff 1).mpr base
  apply Summable.of_norm_bounded (g:=fun n : ℕ => K * (((n:ℝ)+1)^2)⁻¹) _ price
  simpa only [Nat.cast_add,Nat.cast_one] using shift.mul_left K

theorem physical_limit {E : Type*} [NormedAddCommGroup E] [CompleteSpace E]
    (x r : ℕ → E) (K : ℝ) (step : ∀ n, x (n+1)=x n+r n)
    (price : ∀ n, ‖r n‖ ≤ K * (((n:ℝ)+1)^2)⁻¹) :
    Tendsto x atTop (𝓝 (x 0 + ∑' n, r n)) := by
  have eq (n : ℕ) : x n = x 0 + ∑ j ∈ Finset.range n, r j := by
    induction n with
    | zero => simp
    | succ n ih => rw [step,ih,Finset.sum_range_succ,add_assoc]
  exact ((summable_relative_tail r K price).hasSum.tendsto_sum_nat.const_add (x 0)).congr (fun n => (eq n).symm)

/-- A fixed observing-scale correction can depend on the UV cutoff in every
row. Extend each row by zero beyond its cutoff. Uniform summability and
rowwise convergence give convergence of the actual finite sums. -/
theorem observing_scale_limit {E : Type*} [NormedAddCommGroup E] [CompleteSpace E]
    (r : ℕ → ℕ → E) (limit : ℕ → E) (K : ℝ) (hK : 0 ≤ K)
    (coeff : ∀ j, Tendsto (fun n => r n j) atTop (𝓝 (limit j)))
    (price : ∀ n j, j<n → ‖r n j‖ ≤ K * (((j:ℝ)+1)^2)⁻¹) :
    Tendsto (fun n => ∑ j ∈ Finset.range n, r n j) atTop (𝓝 (∑' j, limit j)) := by
  let f (n j : ℕ) := if j<n then r n j else 0
  have hs : Summable (fun j : ℕ => K * (((j:ℝ)+1)^2)⁻¹) := by
    have base : Summable (fun j : ℕ => ((j:ℝ)^2)⁻¹) := Real.summable_nat_pow_inv.mpr (by decide)
    simpa only [Nat.cast_add,Nat.cast_one] using ((summable_nat_add_iff 1).mpr base).mul_left K
  have pt (j : ℕ) : Tendsto (fun n => f n j) atTop (𝓝 (limit j)) :=
    (coeff j).congr' ((eventually_gt_atTop j).mono fun n h => by simp [f,h])
  have bd (n j : ℕ) : ‖f n j‖ ≤ K * (((j:ℝ)+1)^2)⁻¹ := by
    by_cases h : j<n
    · simpa [f,h] using price n j h
    · simp [f,h]; positivity
  have h := tendsto_tsum_of_dominated_convergence hs pt (Eventually.of_forall bd)
  apply h.congr
  intro n
  exact tsum_eq_sum (s:=Finset.range n) (fun j hj => by simp [f,Finset.mem_range.mpr.mt hj]) |>.trans
    (Finset.sum_congr rfl fun j hj => by simp [f,Finset.mem_range.mp hj])

open YM.CF
open scoped Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

/-- Sum the normalized higher-order Schur errors along a weak-coupling
schedule. The cubic term is explicitly retained in the running coordinate. -/
theorem schur_tail {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
    (A R : ℕ → Op I) (g : ℕ → ℝ) (a b d : ℝ) (ha : 0≤a)
    (hg : ∀ n, 0<g n) (hA : ∀ n, ‖A n‖ ≤ a*g n)
    (hR : ∀ n, ‖R n‖ ≤ b*(g n)^2) (hb : 0≤b)
    (gap : ∀ n, ‖R n‖ ≤ 1/2) (run : ∀ n, (g n)^2 ≤ d/((n:ℝ)+1)) :
    Summable (fun n => (g n)⁻¹ •
      (A n*(1+R n)⁻¹ - (A n-A n*R n))) := by
  apply summable_relative_tail _ (2*a*(b*d)^2)
  intro n
  let k : ℝ := (n:ℝ)+1
  have hk : 0<k := by dsimp [k]; positivity
  have hr : ‖R n‖ ≤ b*d/k := (hR n).trans (by
    rw [mul_div_assoc]; exact mul_le_mul_of_nonneg_left (run n) hb)
  have hr2 := pow_le_pow_left₀ (norm_nonneg (R n)) hr 2
  have hlt : ‖R n‖ < 1 := lt_of_le_of_lt (gap n) (by norm_num)
  have he := JointShell.cubic_error (A n) (R n) hlt
  have he2 : ‖A n*(1+R n)⁻¹ - (A n-A n*R n)‖ ≤ 2*(‖A n‖*‖R n‖^2) := by
    apply he.trans
    rw [div_le_iff₀ (sub_pos.mpr hlt)]
    nlinarith only [mul_nonneg (mul_nonneg (norm_nonneg (A n)) (sq_nonneg ‖R n‖))
      (sub_nonneg.mpr (gap n))]
  rw [norm_smul,Real.norm_of_nonneg (inv_nonneg.mpr (hg n).le),inv_mul_le_iff₀ (hg n)]
  calc
    _ ≤ 2*(‖A n‖*‖R n‖^2) := he2
    _ ≤ 2*((a*g n)*(b*d/k)^2) := mul_le_mul_of_nonneg_left
      (mul_le_mul (hA n) hr2 (sq_nonneg _) (mul_nonneg ha (hg n).le)) (by norm_num)
    _ = _ := by rw [div_pow]; dsimp only [k]; ring

/-- At fixed links the round trip scales quadratically along a real Higgs
ray. A nonzero round trip excludes a global small-norm estimate on that ray. -/
theorem unbounded_higgs_ray {I J : Type*} [Fintype I] [DecidableEq I]
    [Fintype J] [DecidableEq J] (T : Matrix I J ℂ) (A : Op I) (B : Op J)
    (live : JointShell.roundTrip T B A ≠ 0) (bound : ℝ) :
    ∃ t : ℝ, 0<t ∧ bound < ‖JointShell.roundTrip T (t • B) (t • A)‖ := by
  let c := ‖JointShell.roundTrip T B A‖
  have hc : 0<c := norm_pos_iff.mpr live
  let t := 1+|bound|/c
  have ht : 1≤t := by dsimp [t]; linarith only [div_nonneg (abs_nonneg bound) hc.le]
  have he : JointShell.roundTrip T (t • B) (t • A) =
      (t*t) • JointShell.roundTrip T B A := by
    simp only [JointShell.roundTrip, Matrix.mul_smul, Matrix.smul_mul, smul_smul]
  refine ⟨t,zero_lt_one.trans_le ht,?_⟩
  rw [he,norm_smul,Real.norm_of_nonneg (mul_nonneg (zero_le_one.trans ht) (zero_le_one.trans ht))]
  change bound < (t*t)*c
  have e : t*c = c+|bound| := by dsimp [t]; field_simp
  have h2 := mul_le_mul_of_nonneg_right ht (mul_nonneg (zero_le_one.trans ht) hc.le)
  nlinarith only [h2,e,hc,le_abs_self bound]

end ChiralMass.CutoffShellSum
#print axioms ChiralMass.CutoffShellSum.physical_limit

#print axioms ChiralMass.CutoffShellSum.schur_tail
#print axioms ChiralMass.CutoffShellSum.observing_scale_limit

#print axioms ChiralMass.CutoffShellSum.unbounded_higgs_ray
