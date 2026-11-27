import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! A Gibbs mean-energy bound and its low-action-event corollary. The
probability measure can be product Haar; the Wilson lattice supplies the
event and the pointwise action bound on it. -/

open MeasureTheory

set_option autoImplicit false

noncomputable section
namespace WilsonReader.GibbsEnergy

variable {X : Type*} [MeasurableSpace X]

def weight (S : X → ℝ) (b : ℝ) (x : X) : ℝ :=
  Real.exp (-b * S x)

def partition (μ : Measure X) (S : X → ℝ) (b : ℝ) : ℝ :=
  ∫ x, weight S b x ∂μ

def meanEnergy (μ : Measure X) (S : X → ℝ) (b : ℝ) : ℝ :=
  (∫ x, S x * weight S b x ∂μ) / partition μ S b

/-- The normalized Gibbs mean is bounded by the negative log partition
function divided by inverse coupling. This does not need differentiation. -/
theorem gibbsEnergy_le (μ : Measure X) [IsProbabilityMeasure μ] (S : X → ℝ) (b : ℝ)
    (hw : Integrable (weight S b) μ)
    (hsw : Integrable (fun x => S x * weight S b x) μ)
    (hz : 0 < partition μ S b) :
    b * meanEnergy μ S b ≤ -Real.log (partition μ S b) := by
  let u := meanEnergy μ S b
  have centeredIntegrable : Integrable (fun x => S x * weight S b x - u * weight S b x) μ :=
    hsw.sub (hw.const_mul u)
  have centeredZero : (∫ x, S x * weight S b x - u * weight S b x ∂μ) = 0 := by
    rw [integral_sub hsw (hw.const_mul u), integral_const_mul]
    change (∫ x, S x * weight S b x ∂μ) - u * partition μ S b = 0
    rw [show u * partition μ S b = ∫ x, S x * weight S b x ∂μ by
      exact div_mul_cancel₀ _ (ne_of_gt hz)]
    exact sub_self _
  have pointwise (x : X) :
      weight S b x + b * (S x * weight S b x - u * weight S b x) ≤ Real.exp (-b * u) := by
    calc
      _ = (b * (S x - u) + 1) * weight S b x := by ring
      _ ≤ Real.exp (b * (S x - u)) * weight S b x :=
        mul_le_mul_of_nonneg_right (Real.add_one_le_exp _) (Real.exp_nonneg _)
      _ = _ := by
        rw [weight, ← Real.exp_add]
        congr 1
        ring
  have hintegral := integral_mono (hw.add (centeredIntegrable.const_mul b))
    (integrable_const (Real.exp (-b * u))) pointwise
  change (∫ x, weight S b x + b * (S x * weight S b x - u * weight S b x) ∂μ) ≤
    (∫ _ : X, Real.exp (-b * u) ∂μ) at hintegral
  rw [integral_add hw (centeredIntegrable.const_mul b), integral_const_mul,
    centeredZero, mul_zero, add_zero, integral_const] at hintegral
  have hzle : partition μ S b ≤ Real.exp (-b * u) := by
    simpa [partition, measureReal_def] using hintegral
  have hlog := Real.log_le_log hz hzle
  rw [Real.log_exp] at hlog
  change b * u ≤ -Real.log (partition μ S b)
  linarith

/-- A low-action event of positive probability gives an upper bound on the
mean Gibbs cost per plaquette. The action on the event is at most Np times c. -/
theorem energyPerPlaquette_le (μ : Measure X) [IsProbabilityMeasure μ]
    (S : X → ℝ) (b Np c : ℝ) (A : Set X) (hb : 0 < b) (hNp : 0 < Np)
    (hw : Integrable (weight S b) μ)
    (hsw : Integrable (fun x => S x * weight S b x) μ)
    (hAm : MeasurableSet A) (hApos : 0 < μ.real A)
    (hA : ∀ x ∈ A, S x ≤ Np * c) :
    meanEnergy μ S b / Np ≤ c - Real.log (μ.real A) / (b * Np) := by
  have hweight (x : X) (hx : x ∈ A) : Real.exp (-b * (Np * c)) ≤ weight S b x := by
    apply Real.exp_le_exp.mpr
    exact mul_le_mul_of_nonpos_left (hA x hx) (neg_nonpos.mpr hb.le)
  have h1 := setIntegral_mono_on
    (integrableOn_const (measure_ne_top μ A)) hw.integrableOn hAm hweight
  have h2 := setIntegral_le_integral hw
    (Filter.Eventually.of_forall (fun _ => Real.exp_nonneg _)) (s := A)
  have hlower : μ.real A * Real.exp (-b * (Np * c)) ≤ partition μ S b := by
    have hconstant : μ.real A * Real.exp (-b * (Np * c)) ≤
        ∫ x in A, weight S b x ∂μ := by
      simpa [setIntegral_const, smul_eq_mul] using h1
    exact hconstant.trans h2
  have hprod : 0 < μ.real A * Real.exp (-b * (Np * c)) :=
    mul_pos hApos (Real.exp_pos _)
  have hz : 0 < partition μ S b := hprod.trans_le hlower
  have hlog := Real.log_le_log hprod hlower
  rw [Real.log_mul (ne_of_gt hApos) (Real.exp_ne_zero _), Real.log_exp] at hlog
  have hu := gibbsEnergy_le μ S b hw hsw hz
  apply (div_le_iff₀ hNp).2
  apply le_of_mul_le_mul_left _ hb
  have hcancel : b * ((c - Real.log (μ.real A) / (b * Np)) * Np) =
      b * (Np * c) - Real.log (μ.real A) := by
    field_simp
  rw [hcancel]
  linarith

/-- A product-Haar ball event can supply the probability lower bound `v ^ Ne`. -/
theorem energyPerPlaquette_le_power (μ : Measure X) [IsProbabilityMeasure μ]
    (S : X → ℝ) (b Np c v : ℝ) (Ne : ℕ) (A : Set X)
    (hb : 0 < b) (hNp : 0 < Np) (hv : 0 < v)
    (hw : Integrable (weight S b) μ)
    (hsw : Integrable (fun x => S x * weight S b x) μ)
    (hAm : MeasurableSet A) (hprob : v ^ Ne ≤ μ.real A)
    (hA : ∀ x ∈ A, S x ≤ Np * c) :
    meanEnergy μ S b / Np ≤ c + ((Ne : ℝ) / Np) * (-Real.log v) / b := by
  have hpow : 0 < v ^ Ne := pow_pos hv _
  have hlog := Real.log_le_log hpow hprob
  rw [Real.log_pow] at hlog
  calc
    _ ≤ c - Real.log (μ.real A) / (b * Np) :=
      energyPerPlaquette_le μ S b Np c A hb hNp hw hsw hAm (hpow.trans_le hprob) hA
    _ ≤ c - ((Ne : ℝ) * Real.log v) / (b * Np) :=
      sub_le_sub_left ((div_le_div_iff_of_pos_right (mul_pos hb hNp)).2 hlog) c
    _ = _ := by
      field_simp
      ring

#print axioms gibbsEnergy_le
#print axioms energyPerPlaquette_le
#print axioms energyPerPlaquette_le_power

end WilsonReader.GibbsEnergy
