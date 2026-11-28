import Mathlib.Probability.Moments.MGFAnalytic
import Mathlib.Tactic
open MeasureTheory ProbabilityTheory Filter
open scoped Topology ProbabilityTheory
noncomputable section
namespace ChiralMass.RGTilt

/-- An exponential-moment neighborhood permits differentiating the actual
normalized probability tilt. No Brascamp--Lieb or integration-by-parts
estimate is assumed or proved here. -/
theorem tilted_mean_derivative {Ω : Type*} [MeasurableSpace Ω]
    (μ : Measure Ω) [IsProbabilityMeasure μ] (X : Ω → ℝ) (κ : ℝ)
    (h0 : (0 : ℝ) ∈ interior (integrableExpSet X μ))
    (hX : AEStronglyMeasurable X μ) :
    HasDerivAt (fun t : ℝ =>
      (∫ ω, X ω * Real.exp (2*κ*t*X ω) ∂μ) /
        (∫ ω, Real.exp (2*κ*t*X ω) ∂μ))
      (2*κ*Var[X; μ]) 0 := by
  have hNum : HasDerivAt (fun t : ℝ => ∫ ω, X ω * Real.exp (t*X ω) ∂μ)
      (∫ ω, (X ω)^2 ∂μ) 0 := by
    simpa using (hasDerivAt_integral_pow_mul_exp_real (X:=X) (μ:=μ) h0 1)
  have hDen : HasDerivAt (mgf X μ) (∫ ω, X ω ∂μ) 0 := by
    simpa using (hasDerivAt_mgf (X:=X) (μ:=μ) h0)
  have hbase : HasDerivAt ((fun t : ℝ => ∫ ω, X ω * Real.exp (t*X ω) ∂μ) / mgf X μ)
      (((∫ ω, (X ω)^2 ∂μ) * mgf X μ 0 -
        (∫ ω, X ω * Real.exp (0*X ω) ∂μ) * (∫ ω, X ω ∂μ)) / (mgf X μ 0)^2) 0 :=
    hNum.div hDen (by simp)
  have hI : Integrable (fun ω => (X ω)^2) μ := by
    simpa using (integrable_pow_mul_exp_of_mem_interior_integrableExpSet (X:=X) (μ:=μ) h0 2)
  have hLp : MemLp X 2 μ := (memLp_two_iff_integrable_sq hX).2 hI
  have he : HasDerivAt ((fun t : ℝ =>
      ∫ ω, X ω * Real.exp (t*X ω) ∂μ) / mgf X μ) (Var[X; μ]) 0 := by
    have hval : (((∫ ω, (X ω)^2 ∂μ) * mgf X μ 0 -
        (∫ ω, X ω * Real.exp (0*X ω) ∂μ) * (∫ ω, X ω ∂μ)) / (mgf X μ 0)^2) = Var[X; μ] := by
      simp [variance_eq_sub hLp, Pi.pow_apply, pow_two]
    rw [← hval]
    exact hbase
  have ht : HasDerivAt (fun t : ℝ => (2*κ)*t) (2*κ) 0 := by
    simpa using (hasDerivAt_id (0:ℝ)).const_mul (2*κ)
  have he' : HasDerivAt ((fun t : ℝ => ∫ ω, X ω * Real.exp (t*X ω) ∂μ) / mgf X μ)
      (Var[X; μ]) ((fun t : ℝ => (2*κ)*t) 0) := by simpa using he
  have hh := he'.comp 0 ht
  have heq : (fun t : ℝ => (∫ ω, X ω * Real.exp (2*κ*t*X ω) ∂μ) /
      (∫ ω, Real.exp (2*κ*t*X ω) ∂μ)) =
      (((fun t : ℝ => ∫ ω, X ω * Real.exp (t*X ω) ∂μ) / mgf X μ) ∘
        (fun t : ℝ => (2*κ)*t)) := by
    funext t
    rfl
  rw [heq, show 2*κ*Var[X; μ] = Var[X; μ]*(2*κ) by ring]
  exact hh

#print axioms tilted_mean_derivative
end ChiralMass.RGTilt
