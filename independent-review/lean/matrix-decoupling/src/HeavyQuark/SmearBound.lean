import HeavyQuark.Hierarchy
import HeavyQuark.Diagonal

set_option autoImplicit false
noncomputable section
namespace HeavyQuark
open YangMills Filter MeasureTheory
open scoped Topology BigOperators Distributions

variable {g : GaugeGroup} (C : WilsonFamily g)

private lemma mesh_le_one (N : ℕ) : ‖(C.mesh N : ℂ)‖ ≤ 1 := by
  rw [Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (by unfold WilsonFamily.mesh; positivity)]
  apply inv_le_one_of_one_le₀
  exact_mod_cast (C.denominator N).pos

/-- A uniform error on all lattice positions controls the smeared field.
The bound permits every continuous test with the given supremum bound. -/
theorem smear_bound {nf n : ℕ} (N p : ℕ) (u : Fin nf → ℝ) (v : Fin n → C.Token)
    (t : WilsonFamily.SeparatedTest n) {E K : ℝ} (hK:0≤K)
    (ht : ∀ x, ‖t x‖ ≤ K)
    (h : ∀ x, ‖heavyMoment C u N p v x - C.finiteMoment N p v x‖ ≤ E) :
    ‖heavySmear C u N p v t-C.smear N p v t‖ ≤
      (Fintype.card (Site (C.period p*C.denominator N)) : ℝ)^n * (K*E) := by
  classical
  let S := Site (C.period p*C.denominator N)
  let f (x : Fin n → S) := t (WithLp.toLp 2 fun i => C.place N p (x i))
  have hs (x : Fin n → S) :
      ‖f x * heavyMoment C u N p v x - f x * C.finiteMoment N p v x‖ ≤ K*E := by
    rw [← mul_sub, norm_mul]
    exact mul_le_mul (ht _) (h x) (norm_nonneg _) hK
  change ‖(C.mesh N : ℂ)^(4*n) * (∑ x, f x * heavyMoment C u N p v x)
    - (C.mesh N : ℂ)^(4*n) * (∑ x, f x * C.finiteMoment N p v x)‖ ≤ _
  rw [←mul_sub,←Finset.sum_sub_distrib,norm_mul,norm_pow]
  have hp : ‖(C.mesh N : ℂ)‖^(4*n) ≤ 1 :=
    pow_le_one₀ (norm_nonneg _) (mesh_le_one C N)
  calc
    _ ≤ 1 * ‖∑ x : Fin n → S, (f x * heavyMoment C u N p v x -
         f x * C.finiteMoment N p v x)‖ :=
       mul_le_mul_of_nonneg_right hp (norm_nonneg _)
    _ ≤ ∑ _x : Fin n → S, K*E := by
       rw [one_mul]
       exact (norm_sum_le _ _).trans (Finset.sum_le_sum fun x _ => hs x)
    _ = _ := by simp [S]

theorem moment_bound (reg : WilsonRegularity C) {nf n : ℕ} (N p : ℕ)
    (u : Fin nf → ℝ) (hu : ∀ i, u i ≠ 0) (v : Fin n → C.Token)
    (x : Fin n → Site (C.period p*C.denominator N)) {δ K : ℝ}
    (hδ : 0 ≤ δ) (hsmall : δ ≤ 1/2) (hK : 0 ≤ K)
    (hweight : ∀ U : Configuration g (C.period p*C.denominator N),
      ‖weight wilsonDirac (fun j => (u j:ℂ)⁻¹) U - 1‖ ≤ δ)
    (hword : ∀ U, ‖∏ i, C.insertion N p (v i) (x i) U‖ ≤ K) :
    ‖heavyMoment C u N p v x - C.finiteMoment N p v x‖ ≤ 4*δ*K := by
  letI : CompactSpace g.image := inferInstanceAs (CompactSpace g.core.El)
  letI : SecondCountableTopology g.image := inferInstanceAs (SecondCountableTopology g.core.El)
  let l := C.period p*C.denominator N
  let μ := wilsonLaw g l (C.beta N p) C.haar
  letI : IsProbabilityMeasure μ := wilson_probability C l _
  have hw : Continuous (weight (@wilsonDirac g l) (fun j => (u j:ℂ)⁻¹)) :=
    (weight_continuous _ (wilsonDirac_continuous g l)).comp
       (continuous_const.prodMk continuous_id)
  have ho := continuous_finsetProd Finset.univ
    (fun i _ => reg.continuous N p (v i) (x i))
  unfold heavyMoment
  rw [seaExpectation_eq _ _ _ hu]
  exact (normalized_reweight_bound μ _ _ hw ho δ K hδ hsmall hK hweight hword).2

end HeavyQuark
