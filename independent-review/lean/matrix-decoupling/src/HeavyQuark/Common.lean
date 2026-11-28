import HeavyQuark.SmearBound
import HeavyQuark.Envelope

set_option autoImplicit false
set_option maxHeartbeats 500000

noncomputable section
namespace HeavyQuark
open YangMills MeasureTheory Filter
open scoped Topology BigOperators Distributions

private theorem budget {H count K L : ℝ} {n N : ℕ}
    (hH : 1 ≤ H) (hc : 1 ≤ count) (hK:0≤K) (hL:0≤L) (hn:n≤N) :
    count^n * (L * (4 * (1 / (((N:ℝ)+2)*(H*count)^N)) * (H^n*K))) ≤
      (4*L*K)/((N:ℝ)+2) := by
  have hbase : 1 ≤ H*count := one_le_mul_of_one_le_of_one_le hH hc
  have hden : 0 < (H*count)^N := pow_pos (zero_lt_one.trans_le hbase) _
  have hp := pow_le_pow_right₀ hbase hn
  have hr := (div_le_one hden).2 hp
  calc
    _ = ((4*L*K)/((N:ℝ)+2)) * ((H*count)^n/(H*count)^N) := by
      rw [mul_pow H count n]
      have hN : ((N:ℝ)+2) ≠ 0 := by positivity
      have hP : (H*count)^N ≠ 0 := ne_of_gt hden
      field_simp
    _ ≤ _ := mul_le_of_le_one_right (by positivity) hr

private theorem source_product_bound {g:GaugeGroup} (A:YM.Family g.core)
    {N p n : ℕ} (v:Fin n → A.book.Token) (x:Fin n → YM.Lattice.Site (A.side N p))
    {H:ℝ} (_hH:0≤H) (hdeg:∀ i, (v i).1 ≤ N)
    (bounds:∀ d:ℕ, d≤N → ∀ (c : A.label d) o U,
      ‖A.O N p c o U‖ ≤ H * coordSize A d c) (U:YM.Wilson.Config g.core (A.side N p)) :
    ‖∏ i, (wilsonFamily A).insertion N p (v i) (x i) U‖ ≤
      H^n * ∏ i, coordSize A (v i).1 (v i).2 := by
  rw [norm_prod]
  calc
    _ ≤ ∏ i, (H * coordSize A (v i).1 (v i).2) :=
      Finset.prod_le_prod (fun i _ => norm_nonneg _)
        (fun i _ => bounds (v i).1 (hdeg i) (v i).2 (x i) U)
    _ = _ := by simp [Finset.prod_mul_distrib]

/-- One scalar bare mass schedule for all degrees, field vectors, lattice
positions and test functions. The positive relative flavor masses are fixed. -/
theorem common_schedule {g:GaugeGroup} (A:YM.Family g.core)
    (reg : WilsonRegularity (wilsonFamily A)) {nf : ℕ}
    (r : Fin nf → ℝ) (hr : ∀ i, 0 < r i) :
    ∃ t : ℕ → ℕ → ℝ, (∀ (N p : ℕ), (N:ℝ)+1 ≤ t N p) ∧
      ∀ n (v : Fin n → (wilsonFamily A).Token) (f : WilsonFamily.SeparatedTest n) (p : ℕ),
        Tendsto (fun N => heavySmear (wilsonFamily A) (fun i => t N p * r i) N p v f -
          (wilsonFamily A).smear N p v f) atTop (𝓝 0) := by
  classical
  let C := wilsonFamily A
  choose H hH hbound using finite_degree_envelope A
  let L (k:ℕ×ℕ) := A.side k.1 k.2
  let X (k:ℕ×ℕ) := Configuration g (L k)
  let Row' (k:ℕ×ℕ) := Row g (L k)
  let count (k:ℕ×ℕ) : ℝ := Fintype.card (Site (L k))
  have hcount (k:ℕ×ℕ) : 1 ≤ count k := by
    have hpos := Fintype.card_pos (α := Site (L k))
    dsimp [count]
    exact_mod_cast Nat.succ_le_iff.mpr hpos
  let B (k:ℕ×ℕ) := (H k.1 k.2 * count k)^k.1
  have hB (k:ℕ×ℕ) : 1 ≤ B k := one_le_pow₀ (one_le_mul_of_one_le_of_one_le (hH ..) (hcount k))
  letI : CompactSpace g.image := inferInstanceAs (CompactSpace g.core.El)
  letI (k:ℕ×ℕ) : TopologicalSpace (X k) := inferInstanceAs (TopologicalSpace (Configuration g (L k)))
  letI (k:ℕ×ℕ) : CompactSpace (X k) := inferInstanceAs (CompactSpace (Configuration g (L k)))
  letI (k:ℕ×ℕ) : Fintype (Row' k) := inferInstanceAs (Fintype (Row g (L k)))
  letI (k:ℕ×ℕ) : DecidableEq (Row' k) := inferInstanceAs (DecidableEq (Row g (L k)))
  obtain ⟨η,hη⟩ := common_inverse_mass (X:=X) (ι:=Row')
    (fun k:ℕ×ℕ => (@wilsonDirac g (L k)))
    (fun k => wilsonDirac_continuous g (L k)) B hB Prod.fst (fun i => (r i)⁻¹)
  let t (N p:ℕ) := (η (N,p))⁻¹
  have ht (N p:ℕ) : (N:ℝ)+1 ≤ t N p := by
    apply (le_inv_comm₀ (by positivity) (hη (N,p)).1).2
    simpa [one_div] using (hη (N,p)).2.1
  refine ⟨t,ht,?_⟩
  intro n v f p
  obtain ⟨Ltest, htest⟩ := f.continuous.bounded_above_of_compact_support f.hasCompactSupport
  have htestPos : 0≤Ltest := (norm_nonneg (f 0)).trans (htest 0)
  let K := ∏ i, coordSize A (v i).1 (v i).2
  have hK : 0 ≤ K := Finset.prod_nonneg fun i _ => Finset.sum_nonneg fun _ _ => norm_nonneg _
  have hdeg : ∀ᶠ N:ℕ in atTop, ∀ i, (v i).1 ≤ N :=
    Filter.eventually_all.mpr fun i => eventually_ge_atTop _
  have hz : Tendsto (fun N:ℕ => (4*Ltest*K)/((N:ℝ)+2)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop ((tendsto_atTop_add_const_right _ _ tendsto_natCast_atTop_atTop))
  apply tendsto_zero_iff_norm_tendsto_zero.mpr
  apply squeeze_zero' (Filter.Eventually.of_forall fun N => norm_nonneg _) _ hz
  filter_upwards [hdeg,eventually_ge_atTop n] with N hd hn
  let δ := 1/(((N:ℝ)+2)*B (N,p))
  have hδpos : 0 < δ := div_pos one_pos (mul_pos (by positivity) (zero_lt_one.trans_le (hB _)))
  have hsmall : δ ≤ 1/2 := by
    unfold δ
    apply one_div_le_one_div_of_le (by norm_num)
    have h := mul_le_mul_of_nonneg_left (hB (N,p)) (by positivity : 0 ≤ (N:ℝ)+2)
    linarith
  let mass (i : Fin nf) := t N p * r i
  have hm (i) : mass i ≠ 0 := mul_ne_zero (inv_ne_zero (hη (N,p)).1.ne') (hr i).ne'
  have hw (U : Configuration g (L (N,p))) :
      ‖weight wilsonDirac (fun j => (mass j : ℂ)⁻¹) U - 1‖ ≤ δ := by
    have h := (hη (N,p)).2.2 U
    simpa [δ,mass,t,mul_inv_rev,mul_comm] using h
  have hw' : ∀ U : Configuration g (C.period p * C.denominator N),
      ‖weight wilsonDirac (fun j => (mass j : ℂ)⁻¹) U - 1‖ ≤ δ := by
    change ∀ U : Configuration g (A.side N p), _
    exact hw
  have hword (x : Fin n → Site (C.period p * C.denominator N))
      (U : Configuration g (C.period p * C.denominator N)) :
      ‖∏ i, C.insertion N p (v i) (x i) U‖ ≤ H N p ^ n * K := by
    change ‖∏ i, (wilsonFamily A).insertion N p (v i) (x i) U‖ ≤ _
    exact source_product_bound A v x (zero_le_one.trans (hH N p)) hd (hbound N p) U
  have hb (x : Fin n → Site (C.period p * C.denominator N)) :
      ‖heavyMoment C mass N p v x - C.finiteMoment N p v x‖ ≤ 4 * δ * (H N p ^ n * K) :=
    moment_bound C reg N p mass hm v x (δ := δ) (K := H N p ^ n * K) hδpos.le hsmall
      (mul_nonneg (pow_nonneg (zero_le_one.trans (hH _ _)) _) hK) hw' (hword x)
  exact (smear_bound C N p mass v f htestPos htest hb).trans
    (budget (hH N p) (hcount (N,p)) hK htestPos hn)

def Joint {g : GaugeGroup} (C : WilsonFamily g) {nf : ℕ} (r : Fin nf → ℝ)
    (t : ℕ → ℕ → ℝ) (order : ℕ → ℕ) (T : Hierarchy C) : Prop :=
  ∀ n (v : Fin n → C.Token) (f : WilsonFamily.SeparatedTest n),
    (∀ᶠ k : ℕ in atTop, C.suitable (order k) f) ∧ ∃ row : ℕ → ℂ,
    (∀ p, C.suitable p f → Tendsto (fun N =>
      heavySmear C (fun j => t N p*r j) N p v f) atTop (𝓝 (row p))) ∧
    Tendsto (fun k => row (order k)) atTop (𝓝 (∫ x, f x * T.correlation none (T.project ∘ v) x))

theorem every_su_joint (m nf : ℕ) (r : Fin nf → ℝ) (hr : ∀ j, 0<r j) :
    ∃ (C : WilsonFamily (ReviewSUN.suN m)) (t : ℕ → ℕ → ℝ),
      WilsonRegularity C ∧ (∀ (N p : ℕ), (N:ℝ)+1 ≤ t N p) ∧
      ∀ p : ℕ → ℕ, StrictMono p → ∃ q : ℕ → ℕ, StrictMono q ∧
        ∃ T : Hierarchy C, T.Properties (p ∘ q) ∧ Joint C r t (p ∘ q) T := by
  let g := ReviewSUN.suN m
  obtain ⟨A,_,_,reg,orders⟩ := YangMills.constructed.{0,0} g (ReviewSUN.suN_simple m) 1 zero_lt_one
  obtain ⟨t,ht,close⟩ := common_schedule A reg r hr
  refine ⟨wilsonFamily A,t,reg,ht,?_⟩
  intro p hp
  let a : YM.Extraction.Order := ⟨.full,⟨p,hp⟩⟩
  obtain ⟨q,S,F,L,Q,M,X,props,_⟩ := orders a
  refine ⟨q.per,q.per.monotone,YangMills.hierarchy F Q,props,?_⟩
  intro n v f
  obtain ⟨suit,row,mesh,vol⟩ := props.wilson n v f
  refine ⟨suit,row,fun p' hp' => ?_,vol⟩
  have h := (close n v f p').add (mesh p' hp')
  simpa only [Pi.add_apply,sub_add_cancel,zero_add] using h

end HeavyQuark
#print axioms HeavyQuark.every_su_joint
