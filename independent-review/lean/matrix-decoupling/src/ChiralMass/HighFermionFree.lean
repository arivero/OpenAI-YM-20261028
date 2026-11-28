import YM.CF.Hove.Script
import YM.CF.Rush.Knoll
import YM.CF.Support.Toll

/-! The actual flat, antiperiodic chiral compression and its zero-momentum
open-end continuation. The cutoff history is indexed by the odd `M`. -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.HighFermionFree

open YM YM.CF YM.Lattice YM.CF.Fir YM.CF.Rush YM.CF.Lat YM.CF.Hove
open YM.Next.Free YM.Laurent YM.Bloch YM.CF.Fock Filter Finset
open scoped Topology Matrix Matrix.Norms.L2Operator BigOperators
attribute [local instance] opCStarAlgebra

/-- In either chirality, the continued zero-momentum arm has only the
principal alias. Its spin projection is the complement of the corresponding
fixed-spin chart, and its coefficient is the square root of the block ratio. -/
theorem openArmAtOrigin (u : Bool) (L M : Side) (hL : Odd L.val) (hM : Odd M.val) :
    arm u 4 L M 0 0 = (Real.sqrt (L.val : ℝ) : ℂ) • (1 - angle u) ∧
    ∀ l : Site L, l ≠ 0 → arm u 4 L M l 0 = 0 := by
  simpa only [binV] using arm_u u 4 (by decide) L M hL hM

/-- Side `n+1` has a nonzero lowest antiperiodic frequency on each axis. -/
def antiperiodicLowest (n : ℕ) : Momentum := mel (0 : Site ⟨n + 1, Nat.succ_pos n⟩)

private theorem antiperiodicLowest_apply (n : ℕ) (i : Axis) :
    antiperiodicLowest n i = ((Real.pi / ((n+1 : ℕ) : ℝ) : ℝ) : ℂ) := by
  have hp : (1 : ℝ) ≤ ((n+1 : ℕ) : ℝ) := by exact_mod_cast Nat.succ_pos n
  have hr : 1 / ((n+1 : ℕ) : ℝ) * Real.pi ≤ Real.pi := by
    exact mul_le_of_le_one_left Real.pi_pos.le (div_le_one (by linarith) |>.mpr hp)
  have hr' : Real.pi * ((n:ℝ)+1)⁻¹ ≤ Real.pi := by
    simpa [div_eq_mul_inv,mul_comm] using hr
  simp [antiperiodicLowest, mel, tmap, pm, YM.CF.Lat.principal, YM.CF.Lat.winding,
    hr', div_eq_mul_inv, mul_comm]

theorem antiperiodicLowest_nonzero (n : ℕ) : antiperiodicLowest n ≠ 0 :=
  mel_away _

theorem antiperiodicLowest_tendsto : Tendsto antiperiodicLowest atTop (𝓝 0) := by
  refine tendsto_pi_nhds.mpr fun i => ?_
  have hN : Tendsto (fun n : ℕ => ((n+1 : ℕ) : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat 1)
  have hR : Tendsto (fun n : ℕ => Real.pi / ((n+1 : ℕ) : ℝ)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop hN
  have hc := Complex.continuous_ofReal.continuousAt.tendsto.comp hR
  have heq : (fun n => antiperiodicLowest n i) =
      (fun n : ℕ => ((Real.pi / ((n+1 : ℕ) : ℝ) : ℝ) : ℂ)) := by
    funext n
    exact antiperiodicLowest_apply n i
  rw [heq]
  convert hc using 1
  · funext n
    rfl
  · rfl

/-- The physical graph arm on the actual nonzero antiperiodic momenta
converges entrywise to the analytically continued band arm of `arm_u`. -/
theorem openArmAntiperiodicLimit (u : Bool) (L M : Side) (hL : Odd L.val)
    (hM : Odd M.val) (l : Site L) (a b : SpinIdx) :
    Tendsto (fun n => (money 4 L l (antiperiodicLowest n) •
      ray u 4 L M (antiperiodicLowest n) l) a b) atTop
      (𝓝 (if l = 0 then ((Real.sqrt (L.val : ℝ) : ℂ) • (1 - angle u)) a b else 0)) := by
  have hr (n : ℕ) : antiperiodicLowest n ∈ realCube zone :=
    base_subset_realCube zone_pos (mel_h _)
  have heq : (fun n => (money 4 L l (antiperiodicLowest n) •
      ray u 4 L M (antiperiodicLowest n) l) a b) =
      (fun n => arm u 4 L M l (antiperiodicLowest n) a b) := by
    funext n
    rw [rider u 4 L M l (hr n) (antiperiodicLowest_nonzero n)]
  rw [heq]
  obtain ⟨η, C, hη, _, h⟩ := (armPay u 4 (by decide) (fun _ : Unit => L)
    (fun _ => M) (fun _ => hL) (fun _ => hM) (fun _ => l)).tap a b
  have hcont := ((h ()).hol 0 (cube_zero _ hη)).continuousAt
  have ht := hcont.tendsto.comp antiperiodicLowest_tendsto
  change Tendsto (fun n => arm u 4 L M l (antiperiodicLowest n) a b) atTop
    (𝓝 (arm u 4 L M l 0 a b)) at ht
  have horigin := openArmAtOrigin u L M hL hM
  by_cases hl : l = 0
  · subst l
    simpa only [if_pos rfl, if_true, horigin.1] using ht
  · simpa only [if_neg hl, horigin.2 l hl, Matrix.zero_apply] using ht

section FlatCompression

variable {N F : Side} (G : Ratio N F)

private abbrev inverseCompression (u : Bool) (j : ℕ) (M : Side) :=
  cart N (tub (boards u j G.count M))

private abbrev transfer (u : Bool) (j : ℕ) :=
  let B := cart N (tub (brix j G.count))
  let S := plates N (fun _ => sA u G.count)
  B⁻¹ * S + star B * (1 - S)

/-- On an antiperiodic torus, the actual fine occupied projection, lifted
coarse occupied projection and spin-preserving transfer give two inverse
identities. The final identity is for the actual retained open column. -/
theorem flatCompressionInverse (u : Bool) (j : ℕ) (M : Side)
    (hj : 1 ≤ j) (hJ : Even j) (hL : Odd G.count.val) (hM : Odd M.val) :
    let P := solo G (cart F (tub (bent u j M)))
    let H := plates N (vine u j G.count M)
    let W := transfer G u j
    let K := inverseCompression G u j M
    H * W * P * K = H ∧ K * (H * W * P) = P ∧ P * K = K ∧ K * H = K ∧
      K * plates N (fun _ => peb G.count) =
        plates N (fun p => trident G.count p * tower u j G.count M p) :=
  sock G j M u hj hJ hM hL

private theorem payUniformOpNorm {I : Type*} [Fintype I] [DecidableEq I] {ι : Type*}
    {f : ι → Momentum → Op I} (hf : Pay (fun _ => 1) f) :
    ∃ C : ℝ, 0 < C ∧ ∀ i p, p ∈ baseCube → ‖f i p‖ ≤ C := by
  obtain ⟨η, C, hη, hC, h⟩ := hf.stapleMat
  let k : ℝ := Fintype.card I
  refine ⟨(k+1)*C, by dsimp [k]; positivity, ?_⟩
  intro i p hp
  apply Branch.schur (fun _ _ => C) _ _ (by dsimp [k]; positivity)
  · intro a b
    simpa only [mul_one] using (h (i,a,b)).bound p (mem_cube_real (base_subset_realCube hη hp) hη)
  all_goals
    intro _
    simp only [Finset.sum_const, card_univ, nsmul_eq_mul]
    change k*C ≤ (k+1)*C
    exact mul_le_mul_of_nonneg_right (le_add_of_nonneg_right zero_le_one) hC.le

private theorem platesBound {I : Type*} [Fintype I] [DecidableEq I]
    (f : Momentum → Op I) {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ p, p ∈ baseCube → ‖f p‖ ≤ c) : ‖plates N f‖ ≤ c := by
  rw [plates, twist_norm, mark]
  exact jump_bound _ _ hc (fun x => h _ (mel_h x))

/-- The actual compressed inverse and both normalized ordered two-leg
contractions are bounded uniformly in the history and both torus sizes at a
fixed blocking ratio. The bound uses the holomorphic price of `clockK`
and the actual Fourier identity of `sock`. -/
theorem flatTransitionBound (u : Bool) (j : ℕ) (L : Side)
    (hj : 1 ≤ j) (hJ : Even j) (hL : Odd L.val) :
    ∃ C : ℝ, 0 < C ∧ ∀ {Nc Nf : Side} (g : Ratio Nc Nf), g.count = L →
      ∀ M : Side, Odd M.val →
      let K := inverseCompression g u j M
      let W := transfer g u j
      ‖K‖ ≤ C ∧ ‖K * W‖ ≤ C ∧ ‖1 - K * W‖ ≤ C := by
  let M (m : {m : Side // Odd m.val}) : Side := m.val
  have hM (m : {m : Side // Odd m.val}) : Odd (M m).val := m.property
  have hB : Pay (fun _ => 1) (fun m p => boards u j L (M m) p) := by
    simpa only [boards,one_mul] using ((trimP L).reindex (fun _ : {m : Side // Odd m.val} => ())).times
      (ticket u j L M hL hM hJ hj)
  have hW : Pay (fun _ : Unit => 1) (fun _ p => wood u j L p) := wood_quote j L hL hJ u
  obtain ⟨B,hBp,hBnorm⟩ := payUniformOpNorm hB
  obtain ⟨D,hDp,hWnorm⟩ := payUniformOpNorm hW
  let C := B + (1 + B * D)
  refine ⟨C, by dsimp [C]; positivity, ?_⟩
  intro Nc Nf g hEq M₀ hM₀ K W
  subst L
  have hL' : Odd g.count.val := hL
  have h1 : ‖K‖ ≤ B := by
    rw [show K = cart Nc (tub (boards u j g.count M₀)) by rfl,
      cart_traded (cBoards j g.count M₀ u hj hJ hM₀ hL) Nc]
    exact platesBound _ hBp.le (hBnorm ⟨M₀,hM₀⟩)
  have h2 : ‖W‖ ≤ D := by
    rw [show W = plates Nc (fun p => wood u j g.count p * star (trident g.count p)) by
      simpa only [W, transfer] using piles_conj g j u hJ hL']
    apply platesBound _ hDp.le
    intro p hp
    have hreal := base_subset_realCube zone_pos hp
    have hu : trident g.count p ∈ unitary (Op (St g.count)) :=
      ⟨(pointed g.count p hreal.1).1, (pointed g.count p hreal.1).2⟩
    calc
      _ ≤ ‖wood u j g.count p‖ * ‖star (trident g.count p)‖ := norm_mul_le _ _
      _ = ‖wood u j g.count p‖ := by rw [norm_star,CStarRing.norm_of_mem_unitary hu,mul_one]
      _ ≤ D := hWnorm () p hp
  have h3 := (norm_mul_le K W).trans (mul_le_mul h1 h2 (norm_nonneg _) hBp.le)
  have h4 : ‖(1 : Op (Site Nc × St g.count)) - K * W‖ ≤ 1 + B * D := by
    exact (norm_sub_le _ _).trans (by rw [norm_one]; exact add_le_add_right h3 1)
  unfold C
  constructor
  · exact h1.trans (le_add_of_nonneg_right (by positivity))
  exact ⟨h3.trans (by linarith), h4.trans (le_add_of_nonneg_left hBp.le)⟩

end FlatCompression
end ChiralMass.HighFermionFree

#print axioms ChiralMass.HighFermionFree.openArmAntiperiodicLimit
#print axioms ChiralMass.HighFermionFree.flatCompressionInverse
#print axioms ChiralMass.HighFermionFree.flatTransitionBound
