import ChiralMass.GenerationReference
import YM.CF.Reflect.Regular
set_option autoImplicit false
noncomputable section
namespace ChiralMass.GenerationBaseline
open NormedSpace YM YM.CF YM.CF.Fock YM.CF.SU YM.CF.Lat YM.CF.Cube YM.CF.Tenant YM.CF.Phase
  YM.CF.Mir YM.CF.Mir.Trip YM.CF.RP YM.CF.Reflect YM.Lattice MeasureTheory Finset
open ChiralMass.GenerationLift ChiralMass.GenerationTransport ChiralMass.GenerationReference
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator InnerProductSpace BigOperators Topology BoundedContinuousFunction ComplexOrder
attribute [local instance] opCStarAlgebra

/-- Bare finite auxiliary integral with the n-copy upper-spin reference
bra at zero regulator and zero knob. -/
def baseline (n : ℕ) [NeZero n] (m B : Side) (e β : ℝ) : ℂ :=
  ∫ x in TallyR m B e β,
    (net m B β x : ℂ) * inner ℂ (referenceBra n (CSide m B))
      (pairWave (pairN n m B x.1 x.2)) ∂wheel m B

/-- This n-copy baseline equals the actual released three-copy zero-knob
normalization, hence is nonzero on precisely the release hypotheses. -/
theorem baseline_eq_released (n : ℕ) [NeZero n] {m B : Side} {c : Part m B}
    {A D d e : ℝ} (β : ℝ) {W : Scroll m B c}
    (_H : ScaleK A D W) (g : Budget B e d) (l : Foot m B) :
    baseline n m B e β = rawE W e β 0 0 l (emptyF m B) := by
  have hp := tally_meas m B e β
  unfold rawE ratioR
  rw [integral_indicator hp]
  unfold baseline
  apply integral_congr_ae
  filter_upwards [ae_restrict_mem hp] with x hx
  have hm := tallyP (show x ∈ TallyR m B e β from hx)
  have hv : ∀ i, ‖grain m B x.1 (slot m x.2) (stick 0) i‖ = 1 :=
    grain_unit g.1 hm.1 (show Verified m B margin x.1 _ {0} from hm.2)
      (stick_in _ (mem_singleton_self 0))
  have hN : inner ℂ (referenceBra n (CSide m B)) (pairWave (pairN n m B x.1 x.2)) = 1 := by
    exact normalized_reference_overlap n _ hv
  have h3 : inner ℂ (linearB (CSide m B)) (pairWave (pair m B x.1 x.2)) = 1 := by
    rw [linearB,inner_smul_left,YM.CF.basis_inner]
    change star (unitV (CSide m B))*pf (pair m B x.1 x.2) (upperP (CSide m B))=1
    rw [show pf (pair m B x.1 x.2) (upperP (CSide m B)) = unitV _ from pf_free _ hv,
      scale_unit_self (unit_phase (CSide m B))]
  unfold amplitude
  change (net m B β x : ℂ) * _ = (net m B β x : ℂ) * Complex.exp _ *
    inner ℂ _ (acts (1 * quant _) (pairWave _))
  rw [grow]
  simp only [Complex.ofReal_zero,neg_zero,zero_mul,Complex.exp_zero,mul_one,zero_smul,
    exp_zero,quant_one,act_one,h3,hN]

theorem baseline_nonzero (n : ℕ) [NeZero n] {m B : Side} {c : Part m B}
    {A D d e : ℝ} (β : ℝ) {W : Scroll m B c}
    (H : ScaleK A D W) (g : Budget B e d) (l : Foot m B) (he : 0 < e) :
    baseline n m B e β ≠ 0 := by
  rw [baseline_eq_released n β H g l]
  exact empty_pos β H g l he

#print axioms baseline_eq_released
#print axioms baseline_nonzero
end ChiralMass.GenerationBaseline
