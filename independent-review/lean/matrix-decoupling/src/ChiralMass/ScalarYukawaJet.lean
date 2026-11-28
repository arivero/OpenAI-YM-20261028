import ChiralMass.FamilyReadout
import ChiralMass.RGTilt
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-! The two-leg CAR vacuum probe of the complete normal-ordered source.
This is a probe before internal fermion contractions. It is not a reading
in the occupied chiral vacuum. The infinite/continuum flow is not used. -/
set_option autoImplicit false
set_option maxHeartbeats 550000
noncomputable section
namespace ChiralMass.ScalarYukawaJet
open YM YM.Lattice YM.CF YM.CF.SU YM.CF.Fock ChiralMass.FamilyYukawa
open scoped Matrix BigOperators Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

variable {ι : Type*} [LinearOrder ι] [Fintype ι]

/-- The unoccupied Fock-vacuum diagonal after the two CAR legs are extracted. -/
def probe (i j : ι) : FC ι →ₗ[ℂ] ℂ where
  toFun A := extract i j A ∅ ∅
  map_add' A B := by
    have he : extract i j (A+B) = extract i j A + extract i j B := by
      dsimp only [extract]; noncomm_ring
    rw [he]; rfl
  map_smul' c A := by
    have he : extract i j (c • A) = c • extract i j A := by
      dsimp only [extract]
      simp only [mul_sub,sub_mul,Algebra.mul_smul_comm,Algebra.smul_mul_assoc,smul_sub,smul_add]
    rw [he]; rfl

private theorem take_vac (i : ι) : acts (takeF i) (vacuum ι) = 0 := by simp [vacuum,take_act]

theorem probe_vacuum (i j : ι) (A : FC ι) :
    probe i j A = (acts (takeF j) (acts (takeF i) (acts A (vacuum ι)))).ofLp ∅ := by
  change extract i j A ∅ ∅ = _
  rw [← basis_act (extract i j A)]
  change (acts (extract i j A) (vacuum ι)).ofLp ∅ = _
  simp only [extract,act_add,act_mul,take_vac,map_zero,add_zero]
  rw [act_sub,act_mul,act_mul,take_vac,map_zero,sub_zero]

private theorem removal_vac (Q : Op ι) : acts (star (coupl Q)) (vacuum ι) = 0 := by
  apply PiLp.ext
  intro s
  have h : (coupl Q) ∅ s = 0 := by
    have hD := (basis_degree s).couplD Q
    simpa only [basis_act] using hD ∅ (by simp)
  change (acts (star (coupl Q)) (basisKet ∅)).ofLp s = 0
  rw [basis_act,Matrix.star_eq_conjTranspose,Matrix.conjTranspose_apply,h,star_zero]

private theorem exp_removal_vac (Q : Op ι) (w : ℂ) :
    acts (PhysicalYukawa.finiteExp w (star (coupl Q))) (vacuum ι) = vacuum ι := by
  unfold PhysicalYukawa.finiteExp
  rw [act_sum,Finset.sum_eq_single 0]
  · simp
  · intro k _ hk
    obtain ⟨j,rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk
    rw [act_smul,pow_succ (star (coupl Q)) j,act_mul,removal_vac,map_zero,smul_zero]
  · simp

private theorem probe_other_degree (i j : ι) (K : Op ι) {k : ℕ} (hk : k ≠ 1) :
    probe i j ((coupl K)^k) = 0 := by
  rw [probe_vacuum]
  simp only [take_row,Finset.notMem_empty,if_false,Finset.insert_empty]
  by_cases hij : i=j
  · subst j; simp
  · have card : (insert i {j} : Finset ι).card=2 := by simp [hij]
    have hD := pow_degree K k (insert i {j}) (by rw [card]; omega)
    simp only [Finset.mem_singleton,hij,if_false,hD,mul_zero]

/-- Independent annihilation amplitude `w` may be arbitrarily large.
Only one creation contributes to the degree-two vacuum sector. -/
theorem full_source_probe [Nonempty ι] (i j : ι) (P Q : Op ι) (z w : ℂ) :
    probe i j (PhysicalYukawa.finiteExp z (coupl P) * PhysicalYukawa.finiteExp w (star (coupl Q))) =
      z * probe i j (coupl P) := by
  have first : probe i j (PhysicalYukawa.finiteExp z (coupl P) * PhysicalYukawa.finiteExp w (star (coupl Q))) =
      probe i j (PhysicalYukawa.finiteExp z (coupl P)) := by
    rw [probe_vacuum,act_mul,exp_removal_vac,←probe_vacuum]
  rw [first,PhysicalYukawa.finiteExp,map_sum,Finset.sum_eq_single 1]
  · simp
  · intro k _ hk; rw [map_smul,probe_other_degree _ _ _ hk,smul_zero]
  · intro h
    have hp : 0 < Fintype.card ι := Fintype.card_pos
    exact False.elim (h (by simpa using hp))

variable {n : ℕ} [NeZero n] {l : Side}

/-- Literal all-orders, pointwise matrix-entry readings of arbitrary up/down
textures. The color label `4` is the fifth fundamental scalar component. -/
theorem pointwise (Yu Yd : Op (Fin n)) (hy : Yuᵀ=Yu) (H : Site l → Pair.V)
    (x : Site l) (i j : Fin n) (z w : ℂ) :
    let U := upLegs x i j
    let D := downLegs x i j
    let S := bivariateSource Yu Yd H z w
    probe U.1 U.2 S = z * star (Yu i j * H x 4) ∧
    probe D.1 D.2 S = -(z * star (Yd i j * star (H x 4))) := by
  dsimp only
  obtain ⟨hu,hd⟩ := field_readouts Yu Yd hy H x i j
  rw [extract_physical] at hu hd
  have get (legs : ModelN n l × ModelN n l) :
      probe legs.1 legs.2 (bivariateSource Yu Yd H z w) = z * probe legs.1 legs.2 (createInsertion Yu Yd H) :=
    full_source_probe _ _ _ _ _ _
  have eu := congrArg (fun M : FC (ModelN n l) => M ∅ ∅) hu
  have ed := congrArg (fun M : FC (ModelN n l) => M ∅ ∅) hd
  rw [get,get]
  change z*(extract _ _ _ ∅ ∅) = _ ∧ z*(extract _ _ _ ∅ ∅) = _
  simp only [Matrix.smul_apply,Matrix.one_apply_eq,smul_eq_mul,mul_one] at eu ed
  rw [eu,ed,mul_neg]; exact ⟨rfl,rfl⟩

open MeasureTheory
variable {Ω : Type*} [MeasurableSpace Ω]

/-- The normalized scalar law may include a nonperturbative quartic and
arbitrary fixed links. The tests read the mean, before fermion integration. -/
theorem scalar_mean (μ : Measure Ω) [IsProbabilityMeasure μ] (Yu Yd : Op (Fin n)) (hy : Yuᵀ=Yu)
    (H : Ω → Site l → Pair.V) (x : Site l) (i j : Fin n) (z w : ℂ)
    (hS : Integrable (fun ω => bivariateSource Yu Yd (H ω) z w) μ)
    (hh : Integrable (fun ω => H ω x 4) μ) :
    let S := ∫ ω, bivariateSource Yu Yd (H ω) z w ∂μ
    let h := ∫ ω, H ω x 4 ∂μ
    probe (upLegs x i j).1 (upLegs x i j).2 S = z * star (Yu i j * h) ∧
    probe (downLegs x i j).1 (downLegs x i j).2 S = -(z * star (Yd i j * star h)) := by
  intro S h
  have interchange (legs : ModelN n l × ModelN n l) : probe legs.1 legs.2 S =
      ∫ ω, probe legs.1 legs.2 (bivariateSource Yu Yd (H ω) z w) ∂μ := by
    let L : FC (ModelN n l) →L[ℂ] ℂ := LinearMap.toContinuousLinearMap (probe legs.1 legs.2)
    exact (L.integral_comp_comm hS).symm
  have con (f : Ω → ℂ) : (∫ ω,star (f ω) ∂μ) = star (∫ ω,f ω ∂μ) := integral_conj
  constructor
  · rw [interchange]
    simp_rw [(pointwise Yu Yd hy _ x i j z w).1]
    rw [integral_const_mul,con,integral_const_mul_of_integrable hh]
  · rw [interchange]
    simp_rw [(pointwise Yu Yd hy _ x i j z w).2]
    rw [integral_neg,integral_const_mul,con,integral_const_mul,con]

inductive Channel | up | down

def legs (c : Channel) (x : Site l) (i j : Fin n) : ModelN n l × ModelN n l :=
  match c with | .up => upLegs x i j | .down => downLegs x i j

def amplitude (c : Channel) (Yu Yd : Op (Fin n)) (i j : Fin n) (z : ℂ) : ℂ :=
  match c with | .up => z*star (Yu i j) | .down => -(z*star (Yd i j))

/-- Dividing either nonzero coefficient out leaves the real scalar probe.
Real spatial weights may select the normalized flat block mode. -/
theorem smeared_probe (c : Channel) (Yu Yd : Op (Fin n)) (hy : Yuᵀ=Yu) (H : Site l → Pair.V)
    (i j : Fin n) (z w : ℂ) (hz : amplitude c Yu Yd i j z ≠ 0) (q : Site l → ℝ) :
    (∑ x : Site l, q x * ((probe (legs c x i j).1 (legs c x i j).2 (bivariateSource Yu Yd H z w)) /
      amplitude c Yu Yd i j z).re) = ∑ x : Site l,q x*(H x 4).re := by
  apply Finset.sum_congr rfl; intro x hx
  cases c with
  | up =>
    dsimp only [legs,amplitude] at hz ⊢
    rw [(pointwise Yu Yd hy H x i j z w).1,star_mul']
    have he : z*(star (Yu i j)*star (H x 4))/(z*star (Yu i j)) = star (H x 4) :=
      (div_eq_iff hz).2 (by ring)
    rw [he]; rfl
  | down =>
    dsimp only [legs,amplitude] at hz ⊢
    rw [(pointwise Yu Yd hy H x i j z w).2,star_mul',star_star]
    have he : -(z*(star (Yd i j)*H x 4))/(-(z*star (Yd i j))) = H x 4 :=
      (div_eq_iff hz).2 (by ring)
    rw [he]

open ProbabilityTheory

/-- Susceptibility of the full finite normal-ordered Yukawa reading under
the normalized scalar tilt, assuming exponential moments near the origin. -/
theorem smeared_tilt (μ : Measure Ω) [IsProbabilityMeasure μ] (c : Channel) (Yu Yd : Op (Fin n)) (hy : Yuᵀ=Yu)
    (H : Ω → Site l → Pair.V) (i j : Fin n) (z w : ℂ) (hz : amplitude c Yu Yd i j z ≠ 0)
    (q : Site l → ℝ) (κ : ℝ) :
    let X (ω : Ω) := ∑ x : Site l,q x*(H ω x 4).re
    let R (ω : Ω) := ∑ x : Site l, q x * ((probe (legs c x i j).1 (legs c x i j).2
      (bivariateSource Yu Yd (H ω) z w)) / amplitude c Yu Yd i j z).re
    (0:ℝ) ∈ interior (integrableExpSet X μ) → AEStronglyMeasurable X μ →
    HasDerivAt (fun t : ℝ => (∫ ω,R ω * Real.exp (2*κ*t*X ω) ∂μ) /
      (∫ ω,Real.exp (2*κ*t*X ω) ∂μ)) (2*κ*Var[X; μ]) 0 := by
  intro X R h0 hX
  have hR : R = X := funext fun ω => smeared_probe c Yu Yd hy (H ω) i j z w hz q
  rw [hR]
  exact RGTilt.tilted_mean_derivative μ X κ h0 hX

end ChiralMass.ScalarYukawaJet
#print axioms ChiralMass.ScalarYukawaJet.probe_vacuum
#print axioms ChiralMass.ScalarYukawaJet.full_source_probe
#print axioms ChiralMass.ScalarYukawaJet.pointwise
#print axioms ChiralMass.ScalarYukawaJet.scalar_mean
#print axioms ChiralMass.ScalarYukawaJet.smeared_tilt
