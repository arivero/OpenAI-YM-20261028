import ChiralMass.Pressure

/-! Mean loss from the roots of an arbitrary finite complex polynomial.
The coefficient sizes and the phase of the original functional are unrestricted. -/
set_option autoImplicit false
set_option maxHeartbeats 500000
noncomputable section
namespace ChiralMass.Pressure
open MeasureTheory Filter Set Polynomial Complex
open scoped BigOperators Topology

def budget (B : ℝ) := volume.real (Ioc (-B) B) * Real.log 2 + 4*B

theorem penalty_nonneg {B : ℝ} (hB : 1≤B) (z : ℂ) (t : ℝ) : 0≤penalty B z t := by
  unfold penalty
  split
  · exact Real.log_nonneg (by norm_num)
  · exact cap_nonneg _ (by linarith) _

theorem penalty_meas (B : ℝ) (z : ℂ) : Measurable (penalty B z) := by
  unfold penalty
  split
  · exact measurable_const
  · have hc : Measurable (cap (2*B)) :=
      (measurable_const.sub Real.measurable_log).indicator measurableSet_Ioc
    exact hc.comp (measurable_id.sub_const z.re)

theorem penalty_mean {B : ℝ} (hB : 1≤B) (z : ℂ) :
    IntegrableOn (penalty B z) (Ioc (-B) B) volume ∧
      (∫ t in Ioc (-B) B, penalty B z t) ≤ budget B := by
  by_cases far : 2*B<‖z‖
  · have eq : penalty B z = fun _ => Real.log 2 := by funext t; simp [penalty,far]
    rw [eq]
    refine ⟨integrableOn_const (C:=Real.log 2) measure_Ioc_lt_top.ne,?_⟩
    rw [integral_const]
    have hv : (volume.restrict (Ioc (-B) B)).real univ = volume.real (Ioc (-B) B) := by
      simp [Measure.real]
    rw [hv,smul_eq_mul,budget]
    linarith
  · have eq : penalty B z = fun t => cap (2*B) (t-z.re) := by funext t; simp [penalty,far]
    rw [eq]
    have hR : 1≤2*B := by linarith
    have hi : Integrable (fun t : ℝ => cap (2*B) (t-z.re)) :=
      (measurePreserving_sub_right volume _).integrable_comp_of_integrable (cap_integrable _ hR)
    refine ⟨hi.integrableOn,?_⟩
    apply (setIntegral_le_integral hi (Eventually.of_forall fun t => cap_nonneg _ hR _)).trans
    rw [integral_sub_right_eq_self,cap_integral _ hR,budget]
    linarith only [mul_nonneg (measureReal_nonneg : 0 ≤ volume.real (Ioc (-B) B)) (Real.log_nonneg (by norm_num : (1:ℝ)≤2))]

def loss (B : ℝ) (s : Multiset ℂ) (t : ℝ) := (s.map (fun z => penalty B z t)).sum

theorem loss_nonneg {B : ℝ} (hB : 1≤B) (s : Multiset ℂ) (t : ℝ) : 0≤loss B s t := by
  induction s using Multiset.induction_on with
  | empty => simp [loss]
  | cons z s ih => simpa [loss] using add_nonneg (penalty_nonneg hB z t) ih

theorem loss_meas (B : ℝ) (s : Multiset ℂ) : Measurable (loss B s) := by
  induction s using Multiset.induction_on with
  | empty =>
    rw [show loss B 0 = fun _ => 0 by funext t; simp [loss]]
    exact measurable_const
  | cons z s ih =>
    rw [show loss B (z::ₘs) = fun t => penalty B z t + loss B s t by funext t; simp [loss]]
    exact (penalty_meas B z).add ih

theorem loss_mean {B : ℝ} (hB : 1≤B) (s : Multiset ℂ) :
    IntegrableOn (loss B s) (Ioc (-B) B) volume ∧
      (∫ t in Ioc (-B) B, loss B s t) ≤ (s.card:ℝ)*budget B := by
  induction s using Multiset.induction_on with
  | empty =>
    rw [show loss B 0 = fun _ => 0 by funext t; simp [loss]]
    simp
  | cons z s ih =>
    have he : loss B (z::ₘs) = fun t => penalty B z t+loss B s t := by funext t; simp [loss]
    obtain ⟨hi,hv⟩ := penalty_mean hB z
    rw [he,Multiset.card_cons,Nat.cast_add_one]
    refine ⟨hi.add ih.1,?_⟩
    rw [integral_add hi ih.1]
    linarith only [hv,ih.2]

theorem product_lower {B t : ℝ} (hB : 1≤B) (ht : |t|≤B) (s : Multiset ℂ)
    (avoid : ∀ z∈s, t≠z.re) :
    (s.map (fun z => ‖z‖)).prod * Real.exp (-loss B s t) ≤
      (s.map (fun z => ‖(t:ℂ)-z‖)).prod := by
  induction s using Multiset.induction_on with
  | empty => simp [loss]
  | cons z s ih =>
    have hl : loss B (z::ₘs) t = penalty B z t + loss B s t := by simp [loss]
    rw [hl,neg_add,Real.exp_add]
    simp only [Multiset.map_cons,Multiset.prod_cons]
    calc
      _ = (‖z‖ * Real.exp (-penalty B z t)) *
        ((s.map (fun z => ‖z‖)).prod * Real.exp (-loss B s t)) := by ring
      _ ≤ _ := mul_le_mul (root_bound B hB z t ht (avoid z (Multiset.mem_cons_self ..)))
        (ih (fun z h => avoid z (Multiset.mem_cons_of_mem h)))
        (mul_nonneg (Multiset.prod_nonneg (by simp)) (Real.exp_pos _).le) (norm_nonneg _)

theorem evaluation_lower {B t : ℝ} (hB : 1≤B) (ht : |t|≤B) (P : Polynomial ℂ)
    (avoid : ∀ z ∈ P.roots, t≠z.re) :
    ‖P.eval 0‖ * Real.exp (-loss B P.roots t) ≤ ‖P.eval (t:ℂ)‖ := by
  have norm_prod (s : Multiset ℂ) : ‖s.prod‖=(s.map (fun z => ‖z‖)).prod := by
    induction s using Multiset.induction_on with
    | empty => simp
    | cons z s ih => simp only [Multiset.prod_cons,norm_mul,ih,Multiset.map_cons]
  have h := product_lower hB ht P.roots avoid
  have split := IsAlgClosed.splits P
  rw [split.eval_eq_prod_roots 0,split.eval_eq_prod_roots (t:ℂ)]
  simp only [norm_mul,norm_prod,Multiset.map_map,Function.comp_def,zero_sub,norm_neg]
  rw [mul_assoc]
  exact mul_le_mul_of_nonneg_left h (norm_nonneg _)

end ChiralMass.Pressure
#print axioms ChiralMass.Pressure.loss_mean
#print axioms ChiralMass.Pressure.evaluation_lower
