import ChiralMass.GenerationBaseline
set_option autoImplicit false
set_option maxHeartbeats 700000
noncomputable section
namespace ChiralMass.GenerationRegulator
open NormedSpace YM YM.CF YM.CF.Fock YM.CF.SU YM.CF.Lat YM.CF.Cube YM.CF.Tenant YM.CF.Phase
  YM.CF.Mir YM.CF.Mir.Trip YM.CF.RP YM.CF.Reflect YM.Lattice MeasureTheory Finset Filter
open ChiralMass.GenerationLift ChiralMass.GenerationTransport ChiralMass.GenerationReference ChiralMass.GenerationBaseline
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator InnerProductSpace BigOperators Topology BoundedContinuousFunction ComplexOrder
attribute [local instance] opCStarAlgebra

abbrev MindN (n : ℕ) (m B : Side) := Tx (CSide m B) (Slots n)

def Hn (n : ℕ) (m B : Side) (l : Foot m B) (U : Skin m B) : Op (MindN n m B) :=
  (frame (generationMatter n) (links U) l).H

lemma Hn_cont (n : ℕ) (m B : Side) (l : Foot m B) : Continuous (Hn n m B l) :=
  (H_cont (generationMatter n) l (generationMatter_cont n)).comp links_cont

def amplitudeN (n : ℕ) [NeZero n] {m B : Side} {c : Part m B}
    (W : Scroll m B c) (l : Foot m B) (β τ a : ℝ) (x : Pack m B) : ℂ :=
  (net m B β x : ℂ) * Complex.exp (-(a:ℂ) * ((n:ℂ)/3) * cabin W x) *
    inner ℂ (referenceBra n (CSide m B))
      (acts (quant (n:=MindN n m B) (grow (Hn n m B l x.1) τ))
        (pairWave (pairN n m B x.1 x.2)))

def rawN (n : ℕ) [NeZero n] {m B : Side} {c : Part m B}
    (W : Scroll m B c) (e β τ a : ℝ) (l : Foot m B) : ℂ :=
  ∫ x, (TallyR m B e β).indicator (amplitudeN n W l β τ a) x ∂wheel m B

def amplitudeOpN (n : ℕ) [NeZero n] {m B : Side} {c : Part m B}
    (W : Scroll m B c) (l : Foot m B) (β τ a : ℝ)
    (f : Pack m B → FC (MindN n m B)) (x : Pack m B) : ℂ :=
  (net m B β x : ℂ) * Complex.exp (-(a:ℂ) * ((n:ℂ)/3) * cabin W x) *
    inner ℂ (referenceBra n (CSide m B))
      (acts (f x * quant (n:=MindN n m B) (grow (Hn n m B l x.1) τ))
        (pairWave (pairN n m B x.1 x.2)))

def ratioOpN (n : ℕ) [NeZero n] {m B : Side} {c : Part m B}
    (W : Scroll m B c) (e β τ a : ℝ) (l : Foot m B)
    (f : Pack m B → FC (MindN n m B)) : Pack m B → ℂ :=
  (TallyR m B e β).indicator (amplitudeOpN n W l β τ a f)

section
variable (n : ℕ) [NeZero n] {m B : Side} {c : Part m B} {A D d e : ℝ}
    (β : ℝ) {W : Scroll m B c} (H : ScaleK A D W) (g : Budget B e d)
include H g

omit H g in
lemma rawN_zero (l : Foot m B) : rawN n W e β 0 0 l = baseline n m B e β := by
  unfold rawN baseline
  rw [integral_indicator (tally_meas m B e β)]
  apply integral_congr_ae
  filter_upwards with x
  unfold amplitudeN
  rw [grow]
  simp only [Complex.ofReal_zero,neg_zero,zero_mul,Complex.exp_zero,mul_one,zero_smul,
    exp_zero,quant_one,act_one]

lemma rawN_zero_ne (l : Foot m B) (he : 0 < e) : rawN n W e β 0 0 l ≠ 0 := by
  rw [rawN_zero n β l]
  exact baseline_nonzero n β H g l he

lemma sojournN (l : Foot m B) (τ a : ℝ) (f : Pack m B → FC (MindN n m B))
    (hf : Continuous f) : Integrable (ratioOpN n W e β τ a l f) (wheel m B) := by
  let p := payer m B e
  let I := MindN n m B
  let bra := referenceBra n (CSide m B)
  let F := fun x : Pack m B => f x * quant (n:=I) (grow (Hn n m B l x.1) τ)
  let P := fun x : Pack m B => pairWave (n:=I) (pairN n m B x.1 x.2)
  let X := cabin W
  let L x : ℂ := ↑(net m B β x)
  let E (Y : ℂ) := Complex.exp (-(a:ℂ)*((n:ℂ)/3)*Y)
  have he : Continuous L := Complex.continuous_ofReal.comp (net_cont m B β)
  have hactual : Continuous (fun x : Pack m B => quant (n:=I) (grow (Hn n m B l x.1) τ)) := by
    letI : NormedAlgebra ℚ (Op I) := NormedAlgebra.restrictScalars ℚ ℂ _
    exact quant_cont.comp (NormedSpace.exp_continuous.comp ((continuous_const (y:=τ)).smul
      ((Hn_cont n m B l).comp continuous_fst)))
  have hF : Continuous F := hf.mul hactual
  have hp : ContinuousOn P p := (pairWave_cont (n:=I)).comp_continuousOn
    (ChiralMass.GenerationGlobal.pairN_cont n (m:=m) g.1)
  have ht : ContinuousOn X p := cabin_cont H g
  have hx : Continuous E := Complex.continuous_exp.comp (continuous_const.mul continuous_id)
  obtain ⟨v,hv,hV⟩ := cabin_lim H g
  obtain ⟨k,hk,hK⟩ := roofC hF
  obtain ⟨m1,hm1,hM⟩ := roofC he
  obtain ⟨w,hw,hW⟩ := circular hx (isCompact_closedBall 0 v)
  obtain ⟨v1,hv1,hV1⟩ := circular (pairWave_cont (n:=I)) (isCompact_closedBall (0:Op I) 1)
  have hsize : ∀ x∈p, ‖amplitudeOpN n W l β τ a f x‖ ≤ (m1*w)*(‖bra‖*(k*v1)) := by
    intro x hxp
    let Y := pairN n m B x.1 x.2
    have hunit : Y ∈ unitary _ := pairingField_unitary n _
      (grain_unit g.1 hxp.1 (show Verified m B margin x.1 _ {0} from hxp.2)
        (stick_in _ (mem_singleton_self 0)))
    have hP : ‖P x‖ ≤ v1 := hV1 Y (by simpa using (CStarRing.norm_of_mem_unitary hunit).le)
    have hFbound : ‖acts (F x) (P x)‖ ≤ k*v1 :=
      (ContinuousLinearMap.le_opNorm ..).trans
        (mul_le_mul (show ‖acts (F x)‖ ≤ k by rw [acts, Matrix.l2_opNorm_toEuclideanCLM]; exact hK _)
          hP (norm_nonneg _) hk)
    change ‖L x * E (X x) * inner ℂ bra (acts (F x) (P x))‖ ≤ _
    rw [norm_mul,norm_mul]
    exact mul_le_mul (mul_le_mul (hM _) (hW (X x) (by simpa using hV _ hxp)) (norm_nonneg _) hm1)
      ((norm_inner_le_norm ..).trans (mul_le_mul_of_nonneg_left hFbound (norm_nonneg _)))
      (norm_nonneg _) (mul_nonneg hm1 hw)
  have hcont : ContinuousOn (amplitudeOpN n W l β τ a f) p := by
    change ContinuousOn (fun x => L x * E (X x) * inner ℂ bra (acts (F x) (P x))) _
    exact (he.continuousOn.mul (hx.comp_continuousOn ht)).mul
      (continuousOn_const.inner ((acts_cont.comp hF).continuousOn.clm_apply hp))
  unfold ratioOpN
  exact gift_integrate _ (fun i gi => tallyP gi) (tally_meas ..)
    (show 0 ≤ (m1*w)*(‖bra‖*(k*v1)) by positivity) hcont hsize

lemma carrier_formN (l : Foot m B) :
    let X := TallyR m B e β
    let I := MindN n m B
    ∃ (F : CBox X I →L[ℝ] ℂ) (P Q : CBox X I), ∀ τ a : ℝ,
      rawN n W e β τ a l = F (exp (a • P) * exp (τ • Q)) := by
  intro X I
  let Z := wheel m B
  let μ := Z.comap ((↑) : X → Pack m B)
  have hc := tally_meas m B e β
  let coeff : ℂ := (n:ℂ)/3
  let F (x : X) : FC I := (-coeff * cabin W x.val) • (1 : FC I)
  let p (x : X) := net m B β x.val
  let q (x : X) := pairWave (n:=I) (pairN n m B x.val.1 x.val.2)
  have hf : Continuous F := by
    exact ((continuous_const (y := -coeff)).mul ((cabin_cont H g).comp_continuous continuous_subtype_val
      (fun x:X => tallyP x.property))).smul (continuous_const (y:=(1:FC I)))
  have hp : Continuous p := (net_cont m B β).comp continuous_subtype_val
  have hq : Continuous q := (pairWave_cont (n:=I)).comp
    ((ChiralMass.GenerationGlobal.pairN_cont n (m:=m) g.1).comp_continuous continuous_subtype_val
      (fun i => tallyP i.property))
  obtain ⟨u,hu,hU⟩ := cabin_lim H g
  have ht (x : X) : ‖F x‖ ≤ ‖coeff‖*u := by
    unfold F
    rw [norm_smul,norm_mul,norm_neg,norm_one,mul_one]
    exact mul_le_mul_of_nonneg_left (hU _ (tallyP x.property)) (norm_nonneg _)
  obtain ⟨w,hW,hpBound⟩ := roofC (net_cont m B β)
  obtain ⟨s,hs,hS⟩ := circular (pairWave_cont (n:=I)) (isCompact_closedBall (0:Op I) 1)
  have hv (x : X) : ‖q x‖ ≤ s := by
    have hm := tallyP (show x.val∈TallyR m B e β from x.property)
    apply hS
    apply Metric.mem_closedBall.mpr
    rw [dist_zero_right]
    have hu' : pairingField n (grain m B x.val.1 (slot m x.val.2) (stick 0)) ∈ unitary _ :=
      pairingField_unitary n _ (grain_unit g.1 hm.1 (show Verified m B margin x.val.1 _ {0} from hm.2)
        (stick_in _ (mem_singleton_self 0)))
    exact (CStarRing.norm_of_mem_unitary hu').le
  obtain ⟨J,hJval⟩ := val_rate (referenceBra n (CSide m B)) q p (μ:=μ) hq hp s hv w (fun i => hpBound i.val) hs hW
  let P : CBox X I := BoundedContinuousFunction.ofNormedAddCommGroup F hf (‖coeff‖*u) ht
  let Q : CBox X I := voiced ((↑):X → Pack m B) continuous_subtype_val
    (fun x : Pack m B => dg (n:=I) (Hn n m B l x.1))
    ((dg_cont (n:=I)).comp ((Hn_cont n m B l).comp continuous_fst))
  refine ⟨J,P,Q,?_⟩
  intro τ a
  rw [rawN,hJval]
  rw [integral_indicator hc, ← integral_subtype_comap hc]
  apply integral_congr_ae
  apply Filter.Eventually.of_forall
  intro x
  let M := Hn n m B l x.val.1
  have he : exp (τ • Q) x = quant (n:=I) (grow M τ) := by
    rw [eval_exp]
    exact (ferment (n:=I) (WilsonFrame.selfadjoint _) τ).symm
  have hP : exp (a • P) x = Complex.exp (-(a:ℂ)*coeff*cabin W x.val) • (1:FC I) := by
    rw [eval_exp]
    change exp (a • ((-coeff * cabin W x.val) • (1:FC I))) = _
    rw [← smul_assoc, show a • (-coeff * cabin W x.val) = -(a:ℂ)*coeff*cabin W x.val by simp [Complex.real_smul]; ring, expC]
  unfold amplitudeN
  dsimp only
  rw [BoundedContinuousFunction.mul_apply,he,hP]
  rw [Algebra.smul_mul_assoc,one_mul,act_smul,inner_smul_right,mul_assoc]

lemma analyticN (l : Foot m B) :
    (∀ τ, AnalyticOnNhd ℝ (fun a => rawN n W e β τ a l) Set.univ) ∧
      ∀ a, AnalyticOnNhd ℝ (fun τ => rawN n W e β τ a l) Set.univ := by
  obtain ⟨F,P,Q,hT⟩ := carrier_formN n β H g l
  simp_rw [hT]
  constructor <;> intro t x _
  · apply (F.analyticAt _).comp
    apply AnalyticAt.mul _ analyticAt_const
    exact (exp_analytic _).comp ((analyticAt_id (𝕜:=ℝ)).smul analyticAt_const)
  apply (F.analyticAt _).comp
  apply AnalyticAt.mul analyticAt_const
  exact (exp_analytic _).comp ((analyticAt_id (𝕜:=ℝ)).smul analyticAt_const)

omit H g in
lemma ratioOpN_one (l : Foot m B) (τ a : ℝ) :
    ratioOpN n W e β τ a l (fun _ => 1) =
      (TallyR m B e β).indicator (amplitudeN n W l β τ a) := by
  funext x
  by_cases hx : x ∈ TallyR m B e β
  · simp only [ratioOpN, Set.indicator_of_mem hx, amplitudeOpN, amplitudeN, one_mul]
  · simp only [ratioOpN, Set.indicator_of_notMem hx]

lemma one_integrable (l : Foot m B) (τ a : ℝ) :
    Integrable ((TallyR m B e β).indicator (amplitudeN n W l β τ a)) (wheel m B) := by
  rw [← ratioOpN_one n β l τ a]
  exact sojournN n β H g l τ a (fun _ => 1) continuous_const
end

/-- Two successive Baire selections choose the same nonzero finite regulator
parameters for any countable list, in arbitrary prescribed open intervals. -/
theorem simultaneous_parameter_selection {I : Type*} [Countable I]
    (f : I → ℝ → ℝ → ℂ)
    (ha : ∀ i t, AnalyticOnNhd ℝ (fun a => f i t a) Set.univ)
    (ht : ∀ i a, AnalyticOnNhd ℝ (fun t => f i t a) Set.univ)
    (h0 : ∀ i, f i 0 0 ≠ 0)
    (alo ahi tlo thi : ℝ) (haI : alo < ahi) (htI : tlo < thi) :
    ∃ a t, alo < a ∧ a < ahi ∧ tlo < t ∧ t < thi ∧ ∀ i, f i t a ≠ 0 := by
  obtain ⟨a,ha0,ha1,haN⟩ := choose_price (fun i a => f i 0 a)
    (fun i => ha i 0) h0 alo ahi haI
  obtain ⟨t,ht0,ht1,htN⟩ := choose_price (fun i t => f i t a)
    (fun i => ht i a) haN tlo thi htI
  exact ⟨a,t,ha0,ha1,ht0,ht1,htN⟩


/-- Nonzero actual n-copy normalization can be selected in arbitrary
open target intervals for both the cabin knob and physical τ. -/
theorem select_actual_parameters (n : ℕ) [NeZero n] {m B : Side} {c : Part m B}
    {A D d e : ℝ} (β : ℝ) {W : Scroll m B c} (H : ScaleK A D W)
    (g : Budget B e d) (l : Foot m B) (he : 0 < e)
    (alo ahi tlo thi : ℝ) (haI : alo < ahi) (htI : tlo < thi) :
    ∃ a τ, alo < a ∧ a < ahi ∧ tlo < τ ∧ τ < thi ∧ rawN n W e β τ a l ≠ 0 := by
  obtain ⟨a,τ,ha0,ha1,ht0,ht1,hn⟩ :=
    simultaneous_parameter_selection (I:=Unit) (fun _ τ a => rawN n W e β τ a l)
      (fun _ => (analyticN n β H g l).1) (fun _ => (analyticN n β H g l).2)
      (fun _ => rawN_zero_ne n β H g l he) alo ahi tlo thi haI htI
  exact ⟨a,τ,ha0,ha1,ht0,ht1,hn ()⟩


/-- A countable generation index preserves the original arbitrary-N
quantifier while choosing one common finite regulator parameter pair. -/
def rawPositive (i : {n : ℕ // 0 < n}) {m B : Side} {c : Part m B}
    (W : Scroll m B c) (e β τ a : ℝ) (l : Foot m B) : ℂ := by
  letI : NeZero i.val := ⟨Nat.ne_of_gt i.property⟩
  exact rawN i.val W e β τ a l

theorem select_all_generations {m B : Side} {c : Part m B}
    {A D d e : ℝ} (β : ℝ) {W : Scroll m B c} (H : ScaleK A D W)
    (g : Budget B e d) (l : Foot m B) (he : 0 < e)
    (alo ahi tlo thi : ℝ) (haI : alo < ahi) (htI : tlo < thi) :
    ∃ a τ, alo < a ∧ a < ahi ∧ tlo < τ ∧ τ < thi ∧
      ∀ i : {n : ℕ // 0 < n}, rawPositive i W e β τ a l ≠ 0 := by
  apply simultaneous_parameter_selection (I := {n : ℕ // 0 < n})
    (fun i τ a => rawPositive i W e β τ a l) _ _ _ alo ahi tlo thi haI htI
  · intro i
    letI : NeZero i.val := ⟨Nat.ne_of_gt i.property⟩
    exact (analyticN i.val β H g l).1
  · intro i
    letI : NeZero i.val := ⟨Nat.ne_of_gt i.property⟩
    exact (analyticN i.val β H g l).2
  · intro i
    letI : NeZero i.val := ⟨Nat.ne_of_gt i.property⟩
    exact rawN_zero_ne i.val β H g l he



/-- A finite regulator instance can vary freely over a countable schedule. -/
structure RegulatorDatum where
  m : Side
  B : Side
  c : Part m B
  A : ℝ
  D : ℝ
  d : ℝ
  e : ℝ
  β : ℝ
  W : Scroll m B c
  H : ScaleK A D W
  g : Budget B e d
  l : Foot m B
  he : 0 < e

def datumRaw (r : RegulatorDatum) (i : {n : ℕ // 0 < n}) (τ a : ℝ) : ℂ :=
  rawPositive i r.W r.e r.β τ a r.l

theorem select_countable_regulators {I : Type*} [Countable I] (spec : I → RegulatorDatum)
    (alo ahi tlo thi : ℝ) (haI : alo < ahi) (htI : tlo < thi) :
    ∃ a τ, alo < a ∧ a < ahi ∧ tlo < τ ∧ τ < thi ∧
      ∀ i : I, ∀ n : {n : ℕ // 0 < n}, datumRaw (spec i) n τ a ≠ 0 := by
  have hA : ∀ p : I × {n : ℕ // 0 < n}, ∀ τ,
      AnalyticOnNhd ℝ (fun a => datumRaw (spec p.1) p.2 τ a) Set.univ := by
    rintro ⟨i,n⟩
    letI : NeZero n.val := ⟨Nat.ne_of_gt n.property⟩
    exact (analyticN n.val (spec i).β (spec i).H (spec i).g (spec i).l).1
  have hT : ∀ p : I × {n : ℕ // 0 < n}, ∀ a,
      AnalyticOnNhd ℝ (fun τ => datumRaw (spec p.1) p.2 τ a) Set.univ := by
    rintro ⟨i,n⟩
    letI : NeZero n.val := ⟨Nat.ne_of_gt n.property⟩
    exact (analyticN n.val (spec i).β (spec i).H (spec i).g (spec i).l).2
  have hZ : ∀ p : I × {n : ℕ // 0 < n}, datumRaw (spec p.1) p.2 0 0 ≠ 0 := by
    rintro ⟨i,n⟩
    letI : NeZero n.val := ⟨Nat.ne_of_gt n.property⟩
    exact rawN_zero_ne n.val (spec i).β (spec i).H (spec i).g (spec i).l (spec i).he
  obtain ⟨a,τ,ha0,ha1,ht0,ht1,hn⟩ :=
    simultaneous_parameter_selection (I:=I × {n : ℕ // 0 < n})
      (fun p τ a => datumRaw (spec p.1) p.2 τ a) hA hT hZ alo ahi tlo thi haI htI
  exact ⟨a,τ,ha0,ha1,ht0,ht1,fun i n => hn (i,n)⟩

/-- The finite normalized operator reading on a fixed Fock-matrix test. -/
def readN (n : ℕ) [NeZero n] {m B : Side} {c : Part m B}
    (W : Scroll m B c) (e β τ a : ℝ) (l : Foot m B)
    (O : FC (MindN n m B)) : ℂ :=
  (∫ x, ratioOpN n W e β τ a l (fun _ => O) x ∂wheel m B) /
    rawN n W e β τ a l

theorem readN_one (n : ℕ) [NeZero n] {m B : Side} {c : Part m B}
    {e : ℝ} (β : ℝ) {W : Scroll m B c} (l : Foot m B) (τ a : ℝ)
    (hZ : rawN n W e β τ a l ≠ 0) : readN n W e β τ a l 1 = 1 := by
  unfold readN
  rw [ratioOpN_one n β l τ a]
  change rawN n W e β τ a l / rawN n W e β τ a l = 1
  exact div_self hZ

end ChiralMass.GenerationRegulator
#print axioms ChiralMass.GenerationRegulator.select_countable_regulators
#print axioms ChiralMass.GenerationRegulator.readN_one
#print axioms ChiralMass.GenerationRegulator.select_all_generations
#print axioms ChiralMass.GenerationRegulator.select_actual_parameters
#print axioms ChiralMass.GenerationRegulator.one_integrable
#print axioms ChiralMass.GenerationRegulator.simultaneous_parameter_selection
#print axioms ChiralMass.GenerationRegulator.sojournN
#print axioms ChiralMass.GenerationRegulator.analyticN
#print axioms ChiralMass.GenerationRegulator.rawN_zero_ne
