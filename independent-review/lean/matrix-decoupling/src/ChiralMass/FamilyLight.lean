import ChiralMass.GenerationRegulator
import ChiralMass.WeylReading
import ChiralMass.HiggsFunctional

/-! Nonzero finite-transfer rows for arbitrary copy counts, with the
same gauge geometry and phase prescription as the three-copy construction. -/
set_option autoImplicit false
set_option maxHeartbeats 600000
noncomputable section
namespace ChiralMass.FamilyLight
open YM YM.CF YM.CF.Fock YM.CF.SU YM.CF.Lat YM.CF.Cube YM.CF.Tenant YM.CF.Phase
  YM.CF.Mir YM.CF.Mir.Trip YM.CF.RP YM.CF.Reflect YM.Lattice MeasureTheory Filter Set
open ChiralMass.GenerationLift ChiralMass.GenerationRegulator ChiralMass.GenerationTransport
  ChiralMass.GenerationReference ChiralMass.WeylReading ChiralMass.HiggsFunctional
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator InnerProductSpace BigOperators Topology ComplexOrder
attribute [local instance] YM.CF.opCStarAlgebra

structure GeometryRow where
  size : Side
  subdivision : Side
  anchor : Part size subdivision
  scroll : Scroll size subdivision anchor
  beta : ℝ
  e : ℝ
  e_pos : 0<e
  rate : ℝ
  bound : ℝ
  slack : ℝ
  scale : ScaleK rate bound scroll
  budget : Budget subdivision e slack

abbrev Modes (n : ℕ) (G : GeometryRow) := MindN n G.size G.subdivision
abbrev Background (G : GeometryRow) := Pack G.size G.subdivision
abbrev TestN (n : ℕ) (G : GeometryRow) [NeZero n] := Background G → FC (Modes n G)

def raw (n : ℕ) [NeZero n] (G : GeometryRow) (τ a : ℝ) :=
  rawN n G.scroll G.e G.beta τ a G.anchor

def linear (n : ℕ) [NeZero n] (G : GeometryRow) (τ a : ℝ) (f : TestN n G)
    (x : Background G) : FC (Modes n G) →ₗ[ℂ] ℂ := by
  classical
  exact if x ∈ TallyR G.size G.subdivision G.e G.beta then
    atPoint ((net G.size G.subdivision G.beta x:ℂ) * Complex.exp (-(a:ℂ)*((n:ℂ)/3)*cabin G.scroll x))
      (referenceBra n (CSide G.size G.subdivision)) (pairWave (pairN n G.size G.subdivision x.1 x.2))
      (f x) (quant (n:=Modes n G) (grow (Hn n G.size G.subdivision G.anchor x.1) τ)) else 0

theorem test_eval (n : ℕ) [NeZero n] (G : GeometryRow) (τ a : ℝ) (f : TestN n G)
    (x : Background G) (M : FC (Modes n G)) :
    linear n G τ a f x M = ratioOpN n G.scroll G.e G.beta τ a G.anchor (fun y => f y*M) x := by
  classical
  by_cases h : x∈TallyR G.size G.subdivision G.e G.beta
  · simp only [linear,if_pos h,atPoint,LinearMap.coe_mk,AddHom.coe_mk,
      ratioOpN,Set.indicator_of_mem h,amplitudeOpN]
  · simp [linear,ratioOpN,h]

theorem test_integrable (n : ℕ) [NeZero n] (G : GeometryRow) (τ a : ℝ) (f : TestN n G)
    (hf : Continuous f) : wellRead (wheel G.size G.subdivision) (linear n G τ a f) := by
  intro i j
  simp only [test_eval]
  exact sojournN n G.beta G.scale G.budget G.anchor τ a _ (hf.mul continuous_const)

theorem unit (n : ℕ) [NeZero n] (G : GeometryRow) (τ a : ℝ) :
    (∫ x, linear n G τ a (fun _ => 1) x 1 ∂wheel G.size G.subdivision) = raw n G τ a := by
  classical
  unfold raw rawN
  apply integral_congr_ae
  filter_upwards with x
  rw [test_eval]
  by_cases h : x∈TallyR G.size G.subdivision G.e G.beta
  · simp only [h,ratioOpN,Set.indicator_of_mem,amplitudeN,amplitudeOpN,Matrix.one_mul]
  · simp [ratioOpN,h]

private theorem choose_affine {I : Type*} [Countable I] (f : I → ℝ → ℂ)
    (h : ∀ i, AnalyticOnNhd ℝ (f i) univ) (origin : ∀ i, f i 0 ≠ 0)
    (c δ : I → ℝ) (hδ : ∀ i, 0<δ i) :
    ∃ s : ℝ, 0<s ∧ s<1 ∧ ∀ i, f i (c i+δ i*s) ≠ 0 := by
  let F (i : I) (t : ℝ) := f i (c i + δ i*t)
  have ha (i : I) : AnalyticOnNhd ℝ (F i) univ := by
    intro t _
    have hf := h i (c i+δ i*t) (mem_univ _)
    have hg : AnalyticAt ℝ (fun t : ℝ => c i+δ i*t) t := analyticAt_const.add (analyticAt_const.mul analyticAt_id)
    exact hf.comp (f:=fun t : ℝ => c i+δ i*t) hg
  have point (i : I) : ∃ s, F i s ≠ 0 := by
    refine ⟨-c i/δ i,?_⟩
    have eq : c i+δ i*(-c i/δ i)=0 := by field_simp [(hδ i).ne']; ring
    simpa [F,eq] using origin i
  choose s hs using point
  have dense (i) : Dense {t : ℝ | F i t ≠ 0} := by
    rw [dense_iff_inter_open]
    intro T hT hn
    by_contra no
    obtain ⟨t,ht⟩ := hn
    have eq : F i =ᶠ[𝓝 t] 0 := by
      filter_upwards [hT.mem_nhds ht] with u hu
      change F i u = 0
      exact not_ne_iff.mp (fun non => no ⟨u,hu,non⟩)
    exact hs i (congrFun ((ha i).eq_of_eventuallyEq (g:=fun _=>0) analyticOnNhd_const eq) _)
  have op (i) : IsOpen {t : ℝ | F i t ≠ 0} :=
    isOpen_ne_fun (continuousOn_univ.mp (ha i).continuousOn) continuous_const
  obtain ⟨t,ht,hts⟩ := (dense_iInter_of_isOpen op dense).inter_open_nonempty (Ioo 0 1) isOpen_Ioo (nonempty_Ioo.mpr zero_lt_one)
  exact ⟨t,ht.1,ht.2,mem_iInter.mp hts⟩

/-- A common pair of small real adjustments works for countably many
different generation counts and arbitrarily prescribed transfer times. -/
theorem common_light {I : Type*} [Countable I] (n : I → ℕ) [∀ i, NeZero (n i)]
    (G : I → GeometryRow) (τ a δ : I → ℝ) (hδ : ∀ i, 0<δ i) :
    ∃ s t : ℝ, 0<s ∧ s<1 ∧ 0<t ∧ t<1 ∧ ∀ i, raw (n i) (G i) (τ i+δ i*t) (a i+δ i*s) ≠ 0 := by
  have an i := analyticN (n i) (G i).beta (G i).scale (G i).budget (G i).anchor
  have hz i := rawN_zero_ne (n i) (G i).beta (G i).scale (G i).budget (G i).anchor (G i).e_pos
  obtain ⟨s,hs0,hs1,ss⟩ := choose_affine (fun i a => raw (n i) (G i) 0 a)
    (fun i => (an i).1 0) hz a δ hδ
  obtain ⟨t,ht0,ht1,h⟩ := choose_affine (fun i t => raw (n i) (G i) t (a i+δ i*s))
    (fun i => (an i).2 _) ss τ δ hδ
  exact ⟨s,t,hs0,hs1,ht0,ht1,h⟩

theorem geometry_exists (m : Side) (width : ℕ) (β : ℝ) :
    ∃ G : GeometryRow, G.size=m ∧ width≤G.subdivision.val ∧ G.beta=β := by
  obtain ⟨u,v,_,_,N,hs⟩ := RP.regulated 1 1 one_pos one_pos
  let B : Side := ⟨N+width+1,by omega⟩
  obtain ⟨e,he,h⟩ := hs B (by dsimp [B]; omega)
  obtain ⟨R,_,_,runs,_⟩ := h e he le_rfl β 1 one_pos
  exact ⟨⟨m,B,R.c m,R.W m,β,e,he,u,v,quantile u B,(runs m).scaleK,(runs m).budget⟩,
    rfl,by dsimp [B]; omega,rfl⟩

end ChiralMass.FamilyLight
#print axioms ChiralMass.FamilyLight.common_light
#print axioms ChiralMass.FamilyLight.test_integrable
#print axioms ChiralMass.FamilyLight.geometry_exists
