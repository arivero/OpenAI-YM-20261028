import HeavyQuark.Weight
import WilsonBridge
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.MeasureTheory.Measure.Haar.Unique

set_option autoImplicit false
noncomputable section
namespace HeavyQuark
open YangMills Filter MeasureTheory
open scoped Matrix Kronecker BigOperators Topology

abbrev Spin := Fin 2 × Fin 2
abbrev Pauli := Matrix (Fin 2) (Fin 2) ℂ
abbrev SpinMat := Matrix Spin Spin ℂ
def pauliX : Pauli := !![0,1;1,0]
def pauliY : Pauli := !![0,-Complex.I;Complex.I,0]
def pauliZ : Pauli := !![1,0;0,-1]
def gamma : Axis → SpinMat :=
  ![pauliX ⊗ₖ (1:Pauli), pauliY ⊗ₖ pauliX, pauliY ⊗ₖ pauliY, pauliY ⊗ₖ pauliZ]
def minusProj (a : Axis) : SpinMat := (2:ℂ)⁻¹ • (1-gamma a)
def plusProj (a : Axis) : SpinMat := (2:ℂ)⁻¹ • (1+gamma a)

abbrev Row (g : GaugeGroup) (l : ℕ+) := Site l × Spin × Fin (g.n+1)
def seam {l : ℕ+} (x : Site l) (a : Axis) : ℂ := if x a + 1 = 0 then -1 else 1

/-- Four-dimensional Wilson stencil with parameter one, no bare mass, and
one antiperiodic seam per direction; the color indices use the given
fundamental matrix representation. -/
def wilsonDirac {g : GaugeGroup} {l : ℕ+} (U : Configuration g l) :
    Matrix (Row g l) (Row g l) ℂ := fun i j =>
  (if i=j then 4 else 0) - ∑ a : Axis,
    ((if i.1 + Pi.single a 1 = j.1 then
       minusProj a i.2.1 j.2.1 * seam i.1 a * (U (i.1,a)).1.1 i.2.2 j.2.2
      else 0) +
     (if j.1 + Pi.single a 1 = i.1 then
       plusProj a i.2.1 j.2.1 * seam j.1 a *
         star ((U (j.1,a)).1.1 j.2.2 i.2.2)
      else 0))

theorem wilsonDirac_continuous (g : GaugeGroup) (l : ℕ+) :
    Continuous (@wilsonDirac g l) := by
  have entry (x : Site l) (a : Axis) (i j : Fin (g.n+1)) :
      Continuous (fun U : Configuration g l => (U (x,a)).1.1 i j) :=
    (continuous_apply j).comp ((continuous_apply i).comp
      (g.core.continuous_mat.comp (continuous_apply (x,a))))
  apply continuous_pi
  intro i
  apply continuous_pi
  intro j
  unfold wilsonDirac
  apply continuous_const.sub
  apply continuous_finsetSum
  intro a _
  apply Continuous.add
  · split
    · exact continuous_const.mul (entry _ _ _ _)
    · exact continuous_const
  · split
    · exact continuous_const.mul (entry _ _ _ _).star
    · exact continuous_const

section Determinants
variable {X I F : Type*} [Fintype I] [DecidableEq I] [Fintype F]

def seaDet (A : X → Matrix I I ℂ) (u : F → ℝ) (x : X) : ℂ :=
  ∏ f, Matrix.det (((u f : ℂ) • (1 : Matrix I I ℂ)) + A x)

theorem seaDet_factor (A : X → Matrix I I ℂ) (u : F → ℝ)
    (hu : ∀ f, u f ≠ 0) (x : X) :
    seaDet A u x =
      (∏ f, (u f : ℂ) ^ Fintype.card I) * weight A (fun f => (u f : ℂ)⁻¹) x := by
  unfold seaDet weight
  rw [← Finset.prod_mul_distrib]
  apply Finset.prod_congr rfl
  intro f _
  have h : (u f : ℂ) ≠ 0 := by exact_mod_cast hu f
  have eq : (u f:ℂ) • (1:Matrix I I ℂ) + A x =
      (u f:ℂ) • (1+(u f:ℂ)⁻¹ • A x) := by
    rw [smul_add, smul_smul, mul_inv_cancel₀ h, one_smul]
  rw [eq, Matrix.det_smul]

variable [MeasurableSpace X]

/-- Exact normalized gauge expectation after Grassmann integration. -/
def seaExpectation (μ : Measure X) (A : X → Matrix I I ℂ)
    (u : F → ℝ) (f : X → ℂ) : ℂ :=
  (∫ x, seaDet A u x * f x ∂μ) / (∫ x, seaDet A u x ∂μ)

theorem seaExpectation_eq (μ : Measure X) (A : X → Matrix I I ℂ)
    (u : F → ℝ) (hu : ∀ i, u i ≠ 0) (f : X → ℂ) :
    seaExpectation μ A u f =
      (∫ x, weight A (fun i => (u i : ℂ)⁻¹) x * f x ∂μ) /
        (∫ x, weight A (fun i => (u i : ℂ)⁻¹) x ∂μ) := by
  have hc : (∏ i, (u i : ℂ)^Fintype.card I) ≠ 0 :=
    Finset.prod_ne_zero_iff.mpr fun i _ => pow_ne_zero _ (by exact_mod_cast hu i)
  unfold seaExpectation
  simp_rw [seaDet_factor A u hu, mul_assoc]
  rw [integral_const_mul, integral_const_mul, mul_div_mul_left _ _ hc]

variable [TopologicalSpace X] [CompactSpace X] [OpensMeasurableSpace X]

theorem seaExpectation_heavy (μ : Measure X) [IsProbabilityMeasure μ]
    (A : X → Matrix I I ℂ) (hA : Continuous A) (f : X → ℂ) (hf : Continuous f)
    (u : ℕ → F → ℝ) (hu : ∀ j, Tendsto (fun k => u k j) atTop atTop) :
    Tendsto (fun k => seaExpectation μ A (u k) f) atTop (𝓝 (∫ x, f x ∂μ)) := by
  let z (k : ℕ) (j : F) : ℂ := (u k j : ℂ)⁻¹
  have hz : Tendsto z atTop (𝓝 0) := by
    apply tendsto_pi_nhds.mpr
    intro j
    have hr : Tendsto (fun k => (u k j)⁻¹) atTop (𝓝 0) := (hu j).inv_tendsto_atTop
    have hc : Tendsto (fun k => ((u k j)⁻¹ : ℝ) : ℕ → ℝ) atTop (𝓝 0) := hr
    simpa only [z, Function.comp_def, Complex.ofReal_inv, Complex.ofReal_zero, Pi.zero_apply]
      using (Complex.continuous_ofReal.continuousAt.tendsto.comp hc)
  have h := (normalized_integral_limit μ A hA f hf z hz).2
  have hn : ∀ᶠ k in atTop, ∀ j, u k j ≠ 0 := Filter.eventually_all.mpr
    fun j => ((hu j).eventually_gt_atTop 0).mono fun _ h' => ne_of_gt h'
  exact h.congr' (hn.mono fun k h' => (seaExpectation_eq μ A (u k) h' f).symm)
end Determinants

private theorem core_law_prob (G : YM.Gauge) (l : ℕ+) (β : ℝ) :
    IsProbabilityMeasure (YM.Wilson.law G l β) := inferInstance

theorem wilson_probability {g : GaugeGroup} (C : WilsonFamily g) (l : ℕ+) (β : ℝ) :
    IsProbabilityMeasure (wilsonLaw g l β C.haar) := by
  letI : CompactSpace g.image := inferInstanceAs (CompactSpace g.core.El)
  letI : IsProbabilityMeasure C.haar := C.probability
  letI : C.haar.IsHaarMeasure := C.invariantHaar
  letI : IsProbabilityMeasure (g.core.probHaar : Measure g.image) := g.core.probHaar_isProbability
  letI : (g.core.probHaar : Measure g.image).IsHaarMeasure := g.core.probHaar_isHaar
  have eq : C.haar = g.core.probHaar :=
    @Measure.isHaarMeasure_eq_of_isProbabilityMeasure g.image _ _ _ _ _ _
      C.haar (g.core.probHaar : Measure g.image) g.core.probHaar_isProbability
      C.probability g.core.probHaar_isHaar C.invariantHaar
  rw [eq, YangMills.law_eq]
  exact core_law_prob g.core l β

theorem finite_wilson_expectation {g : GaugeGroup} (C : WilsonFamily g)
    (l : ℕ+) (β : ℝ) {F : Type*} [Fintype F]
    (O : Configuration g l → ℂ) (hO : Continuous O)
    (u : ℕ → F → ℝ) (hu : ∀ j, Tendsto (fun k => u k j) atTop atTop) :
    Tendsto (fun k => seaExpectation (wilsonLaw g l β C.haar) wilsonDirac (u k) O)
      atTop (𝓝 (∫ U, O U ∂wilsonLaw g l β C.haar)) := by
  letI : CompactSpace g.image := inferInstanceAs (CompactSpace g.core.El)
  letI : SecondCountableTopology g.image := inferInstanceAs (SecondCountableTopology g.core.El)
  letI := wilson_probability C l β
  exact seaExpectation_heavy _ _ (wilsonDirac_continuous g l) O hO u hu

end HeavyQuark
#print axioms HeavyQuark.seaDet_factor
#print axioms HeavyQuark.finite_wilson_expectation
