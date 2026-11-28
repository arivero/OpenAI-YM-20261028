import ChiralMass.GenerationTransport
set_option autoImplicit false
noncomputable section
namespace ChiralMass.GenerationGlobal
open YM YM.CF YM.CF.SU YM.CF.Lat YM.CF.Cube YM.CF.Phase YM.CF.Fock YM.Lattice
open ChiralMass.GenerationLift ChiralMass.GenerationBlocks ChiralMass.GenerationTransport
open scoped Matrix Matrix.Norms.L2Operator MatrixOrder InnerProductSpace Topology
attribute [local instance] opCStarAlgebra

/-- Gauge-only n-copy phase: the genuine released three-copy additive
logarithm is scaled, never a root of its exponential. -/
def unscaledN (n : ℕ) [NeZero n] (m B : Side) (c : Part m B) (U : Skin m B) (x : Cue m) :
    Wave (Tx (CSide m B) (Slots n)) :=
  Complex.exp (-((n:ℂ)/3) * accord m B c U x) • filled (lensN n m B c U) (pairN n m B U x)

def soundN (n : ℕ) [NeZero n] (m B : Side) (c : Part m B) (U : Skin m B) :=
  sized (unscaledN n m B c U (cue_from U).choose)

section
variable (n : ℕ) [NeZero n] {m B : Side} (c : Part m B) {e : ℝ}
    (b : Room B e) {U : Skin m B} (g : Guard U e) {x y : Cue m}
    (hx : ZeroF m B U x) (hy : ZeroF m B U y)
include b g hx

lemma chain_fullN : filled (lensN n m B c U) (pairN n m B U x) ≠ 0 := by
  exact fullN n c b g (show Verified _ _ margin _ _ {0} from hx) (stick 0)
    (stick_in _ (Finset.mem_singleton_self 0))

lemma chainP_N : unscaledN n m B c U x ≠ 0 :=
  smul_ne_zero (Complex.exp_ne_zero _) (chain_fullN n c b g hx)

include hy
lemma chain_wN : unscaledN n m B c U x = unscaledN n m B c U y := by
  unfold unscaledN
  rw [← log_fillN n c b g x y hx hy,smul_smul,←Complex.exp_add,
    ← transpose_mean c b U g x y hx hy]
  congr 2
  ring

omit hy
lemma sonicN : soundN n m B c U = sized (unscaledN n m B c U x) := by
  rw [soundN,chain_wN n c b g (cue_from U).choose_spec hx]


omit hx in
lemma lensN_projection : IsStarProjection (lensN n m B c U) := by
  have hc := plaq_lens b g
  have hc3 : PlaqBound (generationMatter 3) (links U) (1/60) := by rw [matter_three]; exact hc
  have hc1 := (plaquette_bound_equiv 3 _ _ _).mp hc3
  have hcn := (plaquette_bound_equiv n _ _ _).mpr hc1
  exact (band (generationMatter n) (links U) c hcn).projection

omit hx in
lemma lensN_g (t : Site (Domain m B) → E) :
    lensN n m B c (gauge t U) = twist (conjG (generationMatter n) (t ∘ node)) (lensN n m B c U) := by
  unfold lensN GenerationLift.occ
  rw [links_g,twist_projection]
  have hc := plaq_lens b g
  have hc3 : PlaqBound (generationMatter 3) (links U) (1/60) := by rw [matter_three]; exact hc
  exact (plaquette_bound_equiv n _ _ _).mpr ((plaquette_bound_equiv 3 _ _ _).mp hc3)

omit b g hx in
lemma bowN_g (t : Site (Domain m B) → E) (s : ArrayF m) (q : Sq) :
    bowN n m B (gauge t U) (onF t s) q =
      congrC (conjG (generationMatter n) (t ∘ node)) (bowN n m B U s q) := by
  unfold bowN grain
  rw [paint_g]
  exact pairingField_gauge n _ _

omit b g hx in
lemma pairN_g (t : Site (Domain m B) → E) (x : Cue m) :
    pairN n m B (gauge t U) (partner m B t x) =
      congrC (conjG (generationMatter n) (t ∘ node)) (pairN n m B U x) := by
  unfold pairN
  have hslot : slot m (partner m B t x) = onF t (slot m x) := by
    funext ⟨i,j⟩
    rfl
  rw [hslot,bowN_g]

omit hx
lemma unitN : Sea (lensN n m B c U) (soundN n m B c U) := by
  obtain ⟨x,hx⟩ := cue_from U
  have he := chainP_N n c b g hx
  rw [sonicN n c b g hx]
  constructor
  · unfold sized unscaledN
    rw [map_smul,map_smul]
    congr 2
    unfold filled
    rw [←act_mul,show lineOp (lensN n m B c U)*_=_ from (line_proj (lensN_projection n c b g)).isIdempotentElem]
  unfold sized
  rw [norm_smul]
  simp [he]

omit hx
lemma gaugeN (t : Site (Domain m B) → E) :
    soundN n m B c (gauge t U) =
      acts (quantU (n:=Tx (CSide m B) (Slots n)) (conjG (generationMatter n) (t ∘ node))).val
        (soundN n m B c U) := by
  obtain ⟨x,hx⟩ := cue_from U
  rw [sonicN n c b (g.cov t) ((twist_0 U x t).mpr hx), sonicN n c b g hx]
  unfold unscaledN
  rw [lensN_g n c b g,pairN_g,filled_twist,accord_g c b t x g hx]
  rw [sized,sized,map_smul,map_smul,norm_smul,norm_smul,act_unit_norm]


omit g hx in
lemma lensN_cont : ContinuousOn (fun U : Skin m B => lensN n m B c U) {U | Guard U e} := by
  apply (projector_cont (generationMatter n) c (generationMatter_cont n)).comp
    (links_cont (N:=CSide m B)).continuousOn
  intro U g
  have hc := plaq_lens b g
  have hc3 : PlaqBound (generationMatter 3) (links U) (1/60) := by rw [matter_three]; exact hc
  exact (plaquette_bound_equiv n _ _ _).mpr ((plaquette_bound_equiv 3 _ _ _).mp hc3)

omit g hx [NeZero n] in
lemma pairN_cont : ContinuousOn (fun a : Skin m B × Cue m => pairN n m B a.1 a.2) (payer m B e) := by
  let f := fun t : Skin m B × Cue m => (t.1,slot m t.2,stick (0:Row))
  intro t ht
  apply ContinuousAt.continuousWithinAt
  let F := fun u : Skin m B × ArrayF m × Sq => bowN n m B u.1 u.2.1 u.2.2
  change ContinuousAt (F ∘ f) _
  have he : ContinuousAt F (f t) := bowN_at n b ht.1
    (show Verified _ _ margin _ _ {0} from ht.2) (stick 0) (stick_in 0 (Finset.mem_singleton_self 0))
  have H : Continuous f := continuous_fst.prodMk (((slot_cont m).comp continuous_snd).prodMk continuous_const)
  exact he.comp H.continuousAt

omit g hx in
lemma unscaledN_cont : ContinuousOn (fun u : Skin m B × Cue m => unscaledN n m B c u.1 u.2)
    (payer m B e) := by
  have he := accord_cont c b
  have H := pairN_cont n (m:=m) b
  have ht : ContinuousOn (fun u : Skin m B × Cue m => lensN n m B c u.1) (payer m B e) :=
    (lensN_cont n c b).comp continuous_fst.continuousOn (fun _ g => g.1)
  let F := fun t : Skin m B × Cue m => (lensN n m B c t.1,pairN n m B t.1 t.2)
  let K := fun t : Skin m B × Cue m => Complex.exp (-((n:ℂ)/3) * accord m B c t.1 t.2)
  let T := fun t : Op (Tx (CSide m B) (Slots n)) × Op (Tx (CSide m B) (Slots n)) => filled t.1 t.2
  have hK : ContinuousOn K _ := Complex.continuous_exp.comp_continuousOn (continuousOn_const.mul he)
  have hT : Continuous T := filled_cont
  change ContinuousOn (K • (T ∘ F)) _
  exact hK.smul (hT.comp_continuousOn (show ContinuousOn F _ from ht.prodMk H))

omit g hx in
lemma melodyN : ContinuousOn (soundN n m B c) {U | Guard U e} := by
  let Y := {U : Skin m B | Guard U e}
  intro U h
  obtain ⟨x,H⟩ := cue_from U
  have hg : ZeroF m B U x := H
  let f := fun t : Skin m B => (t,x)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have he : payer m B e ∈ Filter.map f (nhdsWithin U Y) := by
    rw [Filter.mem_map]
    filter_upwards [self_mem_nhdsWithin,
      show {t | f t ∈ {t : Skin m B × Cue m | ZeroF m B t.1 t.2}} ∈ nhdsWithin U Y from
        nhdsWithin_le_nhds ((IsOpen.mem_nhds ((open0 m B).preimage hf)) hg)] with t ht hy
    exact ⟨ht,hy⟩
  let L := fun t : Skin m B => unscaledN n m B c t x
  have hL : ContinuousWithinAt L Y U := by
    let K := fun t : Skin m B × Cue m => unscaledN n m B c t.1 t.2
    change Filter.Tendsto (K ∘ f) _ (𝓝 (K (f U)))
    have Hf : ContinuousWithinAt K (payer _ _ e) (f U) :=
      unscaledN_cont n c b (f U) (show _ from ⟨h,H⟩)
    exact Filter.Tendsto.comp Hf (tendsto_nhdsWithin_iff.mpr
      ⟨hf.continuousAt.continuousWithinAt,Filter.mem_map.mp he⟩)
  have hp := chainP_N n c b (show Guard U e from h) H
  have hz : ContinuousWithinAt (fun t => sized (L t)) Y U := by
    let J := fun t : Skin m B => (↑‖L t‖ : ℂ)
    have hJ : ContinuousWithinAt J Y U := Complex.continuous_ofReal.continuousAt.comp_continuousWithinAt hL.norm
    have hk : J U ≠ 0 := by simpa [J,L] using hp
    change ContinuousWithinAt (J⁻¹ • L) Y U
    exact (hJ.inv₀ hk).smul hL
  exact hz.congr_of_eventuallyEq
    ((show ∀ᶠ t in nhdsWithin U Y, f t ∈ payer m B e from Filter.mem_map.mp he).mono
      (fun t h => sonicN n c b h.1 h.2)) (sonicN n c b h H)
end

/-- A single gauge-only admissibility threshold works for all positive
numbers of generations. This is a finite-lattice line construction. -/
theorem orbit_all : ∃ o : ℕ, ∀ B : Side, o ≤ B.val → ∃ e > 0,
    ∀ (n : ℕ) [NeZero n] (m : Side) (c : Part m B),
      ContinuousOn (soundN n m B c) {U | Guard U e} ∧
      ∀ U : Skin m B, Guard U e →
        IsStarProjection (lensN n m B c U) ∧ Sea (lensN n m B c U) (soundN n m B c U) ∧
        ∀ t, soundN n m B c (gauge t U) =
          acts (quantU (n:=Tx (CSide m B) (Slots n)) (conjG (generationMatter n) (t ∘ node))).val
            (soundN n m B c U) := by
  obtain ⟨o,H⟩ := all_room
  refine ⟨o,fun B h => ?_⟩
  obtain ⟨e,p,k⟩ := H B h
  have he := k e p.le le_rfl
  exact ⟨e,p,fun n _ m c => ⟨melodyN n c he,fun U g =>
    ⟨lensN_projection n c he g,unitN n c he g,gaugeN n c he g⟩⟩⟩

#print axioms orbit_all
#print axioms gaugeN
#print axioms unitN
#print axioms chain_wN
#print axioms sonicN
end ChiralMass.GenerationGlobal
