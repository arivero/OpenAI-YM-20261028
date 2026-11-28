import ChiralMass.HiggsMajor

set_option autoImplicit false
set_option maxHeartbeats 350000
noncomputable section
namespace ChiralMass.HiggsIntegrals
open YM YM.CF YM.CF.SU YM.CF.Lat YM.Lattice MeasureTheory Complex Filter
open ChiralMass.HiggsField ChiralMass.HiggsLaplace
open scoped Topology BigOperators

variable {l : Side} {X : Type*} [MeasurableSpace X] (μ : Measure X)
    (u : X → Bkg l) (um : Measurable u)

private theorem potential_m (m lam : ℝ) : Measurable
    (fun p : X × Field l => potential m lam p.2) := by
  have hp : Continuous (potential (l:=l) m lam) :=
    ((continuous_const (y:=m)).mul (normSum_cont (l:=l))).add
      ((continuous_const (y:=lam)).mul (quartic_cont (l:=l)))
  exact hp.measurable.comp measurable_snd

include um in
private theorem kinetic_m (k : ℝ) : Measurable
    (fun p : X × Field l => k*kinetic (u p.1) p.2) := by
  have hm1 : Measurable (fun q : X × Field l => u q.1) := um.comp measurable_fst
  have hm2 : Measurable (fun q : X × Field l => q.2) := measurable_snd
  have hm : Measurable (fun p : X × Field l => (u p.1,p.2)) := Measurable.prodMk hm1 hm2
  have hc : Measurable (fun p : Bkg l × Field l => kinetic p.1 p.2) := (kinetic_cont (l:=l)).measurable
  have comp : Measurable (fun p : X × Field l => kinetic (u p.1) p.2) :=
    Measurable.comp (g:=fun p : Bkg l × Field l => kinetic p.1 p.2)
      (f:=fun p : X × Field l => (u p.1,p.2)) hc hm
  exact (measurable_const (a:=k)).mul comp

include um in
private theorem major_integrable (m lam k c R : ℝ) (hl : 0<lam) (hR : 0≤R)
    (g : X × Field l → ℂ) (gm : AEStronglyMeasurable g (μ.prod (gaussian l)))
    (A : X → ℝ) (hi : Integrable A μ) (hp : ∀ x,0≤A x)
    (hg : ∀ p, ‖g p‖ ≤ A p.1 * Real.exp (c*normSum p.2)) :
    Integrable (major (fun p : X × Field l => potential m lam p.2)
      (fun p => k*kinetic (u p.1) p.2) g R) (μ.prod (gaussian l)) := by
  let v (p : X × Field l) := potential m lam p.2
  let w (p : X × Field l) := k*kinetic (u p.1) p.2
  have vm : Measurable v := potential_m m lam
  have wm : Measurable w := kinetic_m u um k
  let C := Real.exp ((Fintype.card (Site l):ℝ)*((c +16*|k| *(1+R)-m)^2/(4*lam)))
  have hmain : Integrable (fun p : X × Field l => A p.1 * C) (μ.prod (gaussian l)) :=
    (hi.comp_fst (gaussian l)).mul_const C
  apply hmain.mono'
  · change AEStronglyMeasurable (fun x => ‖g x‖*(1+|w x|)*Real.exp (-v x+R*|w x|)) _
    exact (gm.norm.mul ((measurable_const.add wm.abs).aestronglyMeasurable)).mul
      (Real.measurable_exp.comp (vm.neg.add (measurable_const.mul wm.abs))).aestronglyMeasurable
  · filter_upwards with p
    change ‖major v w g R p‖ ≤ A p.1*C
    have nonneg : 0 ≤ major v w g R p :=
      mul_nonneg (mul_nonneg (norm_nonneg _) (by positivity)) (Real.exp_pos _).le
    rw [Real.norm_of_nonneg nonneg]
    exact major_bound u m lam k R c hl hR g A hp hg p

include um in
theorem joint_entire (m lam k c : ℝ) (hl : 0<lam)
    (g : X × Field l → ℂ) (gm : AEStronglyMeasurable g (μ.prod (gaussian l)))
    (A : X → ℝ) (hi : Integrable A μ) (hp : ∀ x,0≤A x)
    (hg : ∀ p, ‖g p‖ ≤ A p.1 * Real.exp (c*normSum p.2)) :
    Differentiable ℂ (jointTerm μ u m lam k g) :=
  HiggsLaplace.entire (μ.prod (gaussian l)) _ _ g (potential_m m lam)
    (kinetic_m u um k) gm (fun R hR => major_integrable μ u um m lam k c R hl hR g gm A hi hp hg)

include um in
theorem joint_integrable (m lam k c : ℝ) (hl : 0<lam)
    (g : X × Field l → ℂ) (gm : AEStronglyMeasurable g (μ.prod (gaussian l)))
    (A : X → ℝ) (hi : Integrable A μ) (hp : ∀ x,0≤A x)
    (hg : ∀ p, ‖g p‖ ≤ A p.1 * Real.exp (c*normSum p.2)) (z : ℂ) :
    Integrable (fun p : X × Field l => g p *
      factor (fun p : X × Field l => potential m lam p.2)
        (fun p => k*kinetic (u p.1) p.2) z p) (μ.prod (gaussian l)) :=
  HiggsLaplace.integrable_at _ _ _ g (potential_m m lam) (kinetic_m u um k) gm z
    (major_integrable μ u um m lam k c ‖z‖ hl (norm_nonneg _) g gm A hi hp hg)

end ChiralMass.HiggsIntegrals
#print axioms ChiralMass.HiggsIntegrals.joint_entire
