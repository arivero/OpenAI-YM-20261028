import ChiralMass.Deformations
import YM.CF.Lattice.Covariant
import HeavyQuark.Flavor

/-! Vectorlike spectator copies of the actual exterior-square plus conjugate
fundamental representation, on SU(5) links before symmetry breaking. The
light numerator and partition can include a complex chiral phase. -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.Mirrors
open YM YM.CF YM.CF.SU YM.CF.Lat YM.Lattice MeasureTheory Filter
open scoped Topology BigOperators Matrix.Norms.L2Operator Kronecker
attribute [local instance] YM.CF.opCStarAlgebra

def oneFamily : SU.E →* UNI SU.Sheet where
  toFun u := ⟨SU.each (SU.fund u), SU.each_mem u⟩
  map_one' := Subtype.ext SU.each_one
  map_mul' u v := Subtype.ext (SU.each_mul (SU.fund u) (SU.fund v))

variable {l : Side}
abbrev GaugeLinks (l : Side) := RLink l SU.E
abbrev Row (l : Side) := Tx l SU.Sheet
local instance rowDecidable (l : Side) : DecidableEq (Row l) :=
  inferInstanceAs (DecidableEq (Site l × SpinIdx × SU.Sheet))

/-- Add back the offset −1 of the overlap regulator to get the ordinary
massless vectorlike Wilson operator. Positive Dirac masses are added later. -/
def massless (cut : Site l) (U : GaugeLinks l) : Op (Row l) :=
  1 + (frame oneFamily U cut).H0

theorem massless_cont (cut : Site l) : Continuous (massless cut) := by
  have h := H_cont oneFamily cut (SU.each_cont.comp SU.fund_cont)
  have e (U : GaugeLinks l) : massless cut U =
      1 + spin l SU.Sheet grading * (frame oneFamily U cut).H := by
    unfold massless WilsonFrame.H
    rw [← Matrix.mul_assoc]
    change _ = 1 + (spin l SU.Sheet grading * spin l SU.Sheet grading) * _
    rw [spin_mul,gradingOne,spin_one,Matrix.one_mul]
  simp_rw [funext e]
  exact continuous_const.add (continuous_const.mul h)

section Integral
variable {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (links : X → GaugeLinks l) (hl : Measurable links) (cut : Site l) {k : ℕ}
def weight (z : Fin k → ℂ) (x : X) := HeavyQuark.weight (massless cut) z (links x)

include hl in
theorem integral_limit (a : X → ℂ) (ha : Integrable a μ) (z : ℕ → Fin k → ℂ)
    (hz : Tendsto z atTop (𝓝 0)) :
    Tendsto (fun t => ∫ x, weight links cut (z t) x * a x ∂μ) atTop (𝓝 (∫ x, a x ∂μ)) := by
  have hc := HeavyQuark.weight_continuous (F:=Fin k) (massless cut) (massless_cont cut)
  have hm (t : ℕ) := ((hc.comp (continuous_const (y:=z t) |>.prodMk continuous_id)).measurable.comp hl).aestronglyMeasurable (μ:=μ)
  have hu := hz.eventually (HeavyQuark.weight_uniform (massless cut) (massless_cont cut) (by norm_num : (0:ℝ)<1))
  have hb : ∀ᶠ t in atTop, ∀ᵐ x ∂μ, ‖weight links cut (z t) x * a x‖ ≤ 2 * ‖a x‖ := by
    filter_upwards [hu] with t ht
    filter_upwards with x
    rw [norm_mul]
    apply mul_le_mul_of_nonneg_right _ (norm_nonneg _)
    have p := norm_add_le (weight links cut (z t) x - 1) (1:ℂ)
    rw [sub_add_cancel,norm_one] at p
    exact p.trans (by linarith only [show ‖weight links cut (z t) x-1‖<1 from ht (links x)])
  have hpoint : ∀ᵐ x ∂μ, Tendsto (fun t => weight links cut (z t) x * a x)
      atTop (𝓝 (a x)) := by
    filter_upwards with x
    have hc' := (hc.comp (continuous_id.prodMk (continuous_const (y:=links x)))).continuousAt.tendsto.comp hz
    simpa [weight,Function.comp_def,HeavyQuark.weight_zero] using hc'.mul_const (a x)
  exact tendsto_integral_filter_of_dominated_convergence (fun x => 2 * ‖a x‖)
    (Eventually.of_forall fun t => (hm t).mul ha.aestronglyMeasurable) hb (ha.norm.const_mul 2) hpoint

def raw (V : Op (Fin k)) (u : Fin k → ℝ) (a : X → ℂ) :=
  ∫ x, (HeavyQuark.Flavor.action (V * Matrix.diagonal (fun j => (u j:ℂ)) * star V)
    (massless cut (links x))).det * a x ∂μ

private theorem factor (V : Op (Fin k)) (hV : V ∈ Matrix.unitaryGroup (Fin k) ℂ)
    (u : Fin k → ℝ) (hu : ∀ i, u i ≠ 0) (a : X → ℂ) :
    raw μ links cut V u a = (∏ f, (u f:ℂ)^Fintype.card (Row l)) *
      ∫ x, weight links cut (fun f => (u f:ℂ)⁻¹) x * a x ∂μ := by
  have h (x : X) (f : Fin k) :
      (massless cut (links x) + (u f:ℂ) • 1).det =
      (u f:ℂ)^Fintype.card (Row l) *
        (1 + ((u f:ℂ)⁻¹) • massless cut (links x)).det := by
    have hn : (u f:ℂ) ≠ 0 := by exact_mod_cast hu f
    rw [← Matrix.det_smul,smul_add,smul_smul,mul_inv_cancel₀ hn,one_smul,add_comm]
  have eq (x : X) : (HeavyQuark.Flavor.action
      (V * Matrix.diagonal (fun j => (u j:ℂ)) * star V) (massless cut (links x))).det =
      (∏ f, (u f:ℂ)^Fintype.card (Row l)) * weight links cut (fun f => (u f:ℂ)⁻¹) x := by
    rw [HeavyQuark.Flavor.unitary_rotate_det (Matrix.diagonal fun j => (u j:ℂ)) V
        (massless cut (links x)) hV, HeavyQuark.Flavor.diagonal_det]
    unfold weight HeavyQuark.weight
    rw [← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun i _ => h x i
  unfold raw
  simp_rw [eq,mul_assoc]
  exact integral_const_mul _ _

include hl in
/-- Numerator and denominator are arbitrary integrable complex amplitudes
of a light theory. This includes measures on link and auxiliary variables.
The unitary generation basis may vary with the heavy masses. -/
theorem unbroken_mirror_limit (a b : X → ℂ) (ha : Integrable a μ) (hb : Integrable b μ)
    (hZ : (∫ x, b x ∂μ) ≠ 0) (u : ℕ → Fin k → ℝ) (hu : ∀ t i, u t i ≠ 0)
    (hGrow : ∀ i, Tendsto (fun t => u t i) atTop atTop)
    (V : ℕ → Op (Fin k)) (hV : ∀ t, V t ∈ Matrix.unitaryGroup (Fin k) ℂ) :
    (∀ᶠ t in atTop, raw μ links cut (V t) (u t) b ≠ 0) ∧
    Tendsto (fun t => raw μ links cut (V t) (u t) a / raw μ links cut (V t) (u t) b)
      atTop (𝓝 ((∫ x, a x ∂μ)/(∫ x, b x ∂μ))) := by
  let z (t : ℕ) (i : Fin k) : ℂ := (u t i : ℂ)⁻¹
  have hz : Tendsto z atTop (𝓝 0) := by
    apply tendsto_pi_nhds.mpr
    intro i
    have hr : Tendsto (fun t => (u t i)⁻¹) atTop (𝓝 0) := (hGrow i).inv_tendsto_atTop
    have hc : Tendsto (fun t => ((u t i)⁻¹ : ℝ) : ℕ → ℝ) atTop (𝓝 0) := hr
    simpa only [z,Function.comp_def,Complex.ofReal_inv,Complex.ofReal_zero,Pi.zero_apply]
      using (Complex.continuous_ofReal.continuousAt.tendsto.comp hc)
  have hn := integral_limit μ links hl cut a ha z hz
  have hd := integral_limit μ links hl cut b hb z hz
  have hp (t : ℕ) : (∏ f, (u t f:ℂ)^Fintype.card (Row l)) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun i _ => pow_ne_zero _ (by exact_mod_cast hu t i)
  constructor
  · filter_upwards [hd.eventually_ne hZ] with t ht
    rw [factor μ links cut (V t) (hV t) (u t) (hu t)]
    exact mul_ne_zero (hp t) ht
  · apply (hn.div hd hZ).congr'
    filter_upwards with t
    rw [factor μ links cut (V t) (hV t) (u t) (hu t),
      factor μ links cut (V t) (hV t) (u t) (hu t), mul_div_mul_left _ _ (hp t)]
    rfl
end Integral
end ChiralMass.Mirrors
#print axioms ChiralMass.Mirrors.massless_cont
#print axioms ChiralMass.Mirrors.unbroken_mirror_limit
