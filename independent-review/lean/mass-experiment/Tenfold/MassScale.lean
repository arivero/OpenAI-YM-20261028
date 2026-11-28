import Tenfold.Main
import Tenfold.Running
import Tenfold.Thresholds

set_option autoImplicit false
noncomputable section
namespace Tenfold
open Filter YM.Massive YM.QCD.Acre.Stratum.MarchQ.Suburb.Melt.Calendar.JuneP
open scoped Topology

/-- The coupling-independent amplitude and exponent precede the reference
coupling quantifier. Both completed theories use the same mass center. -/
theorem common_mass_family (ε : ℝ) (hε : 0 < ε) (k : ℝ) (hk : 1 ≤ k) :
    ∃ A θ : ℝ, 0 < A ∧ ∀ᶠ β : ℝ in atTop, ∃ τ : ℝ,
      0 < τ ∧ 128*τ ≤ A*kernelMassShape θ β ∧
      ∃ small wide : Signals, TheoryAtFor β ε small ∧ TheoryAtFor β ε wide ∧
        Centered (A*kernelMassShape θ β) (τ/k^2) small ∧
        Centered (A*kernelMassShape θ β) τ wide := by
  obtain ⟨A,θ,hA,h⟩ := tenfold_family ε hε k hk
  refine ⟨A,θ,hA,?_⟩
  filter_upwards [h] with β hβ
  obtain ⟨τ,hτ,hc,smallReady,wideReady⟩ := hβ
  obtain ⟨small,bs,ts⟩ := ready_theory smallReady
  obtain ⟨wide,bw,tw⟩ := ready_theory wideReady
  exact ⟨τ,hτ,hc,small,wide,ts,tw,bs,bw⟩

/-- A conservative per-flavor consequence of the certified mean and
pairwise bands. Its purpose is a uniform positive fraction of the center. -/
private theorem centered_interval {center τ : ℝ} {s : Signals}
    (hτ : 0 < τ) (h : Centered center τ s) (i : Fin 6) :
    center - 101*τ ≤ s.bMass i ∧ s.bMass i ≤ center + 101*τ := by
  have mono : Monotone s.bMass := by
    intro a b hab
    rcases lt_or_eq_of_le hab with hab | heq
    · have hd : 0 < (b.val:ℝ) - a.val := sub_pos.mpr (by exact_mod_cast hab)
      have hz : 0 < 2*τ*((b.val:ℝ)-a.val) := by positivity
      have hgap := (h.1 a b hab).1
      linarith
    · exact heq ▸ le_rfl
  have low (j : Fin 6) := mono (Fin.zero_le j)
  have high (j : Fin 6) : s.bMass j ≤ s.bMass 5 := by
    apply mono
    change j.val ≤ 5
    omega
  have hlow : s.bMass 0 ≤ mean6 s.bMass := by
    unfold mean6
    linarith only [low 1,low 2,low 3,low 4,low 5]
  have hhigh : mean6 s.bMass ≤ s.bMass 5 := by
    unfold mean6
    linarith only [high 0,high 1,high 2,high 3,high 4]
  have hend := (h.1 0 5 (by decide)).2
  norm_num at hend
  obtain ⟨ml,mh⟩ := abs_le.mp h.2
  constructor <;> linarith only [hlow,hhigh,ml,mh,hend,low i,high i]

theorem centered_mass_bounds {center τ : ℝ} {s : Signals}
    (hτ : 0 < τ) (hc : 128*τ ≤ center) (h : Centered center τ s) (i : Fin 6) :
    center/8 ≤ s.bMass i ∧ s.bMass i ≤ 2*center := by
  obtain ⟨lo,hi⟩ := centered_interval hτ h i
  constructor <;> linarith only [lo,hi,hc,hτ]

/-- A literal ten-to-one ratio of masses within either selected witness
is already excluded by the common-center bounds. This is a different
comparison from a tenfold change in *differences* between two witnesses. -/
theorem centered_mass_ratio_lt_ten {center τ : ℝ} {s : Signals}
    (hτ : 0 < τ) (hc : 128*τ ≤ center) (h : Centered center τ s) (i j : Fin 6) :
    s.bMass j < 10*s.bMass i := by
  have lo := (centered_interval hτ h i).1
  have hi := (centered_interval hτ h j).2
  linarith only [lo,hi,hτ,hc]

/-- Finite-reference interval for the fitted mean divided by an explicitly
defined one-loop scale in reference units. -/
theorem calibrated_mean_proxy_interval (ε : ℝ) (hε : 0 < ε) (B : ℝ) (_hB : 0 < B) :
    ∃ A θ : ℝ, 0 < A ∧ ∀ᶠ β : ℝ in atTop, ∃ s : Signals,
      TheoryAtFor β ε s ∧
      let Λ₁ := Real.exp (-β/B)
      (127/128:ℝ)*(A*kernelMassShape θ β / Λ₁) ≤ mean6 s.bMass / Λ₁ ∧
      mean6 s.bMass / Λ₁ ≤ (129/128:ℝ)*(A*kernelMassShape θ β / Λ₁) := by
  obtain ⟨A,θ,hA,h⟩ := common_mass_family ε hε 10 (by norm_num)
  refine ⟨A,θ,hA,?_⟩
  filter_upwards [h] with β hβ
  obtain ⟨τ,_,hc,_,s,_,hs,_,hb⟩ := hβ
  refine ⟨s,hs,?_⟩
  obtain ⟨hl,hu⟩ := abs_le.mp hb.2
  let c := A*kernelMassShape θ β
  have low : (127/128)*c ≤ mean6 s.bMass := by dsimp [c]; linarith
  have high : mean6 s.bMass ≤ (129/128)*c := by dsimp [c]; linarith
  have hd := (Real.exp_pos (-β/B)).le
  constructor
  · simpa only [c, mul_div_assoc] using div_le_div_of_nonneg_right low hd
  · simpa only [c, mul_div_assoc] using div_le_div_of_nonneg_right high hd

/-- Scale comparison available in the model itself. This exponential is a
named one-loop proxy, without a matching assertion to physical Λ_QCD.
For any fixed comparison factor and any requested positive mass ceiling
in reference units, sufficiently weak reference coupling meets both. -/
theorem small_in_reference_heavy_to_proxy (ε : ℝ) (hε : 0 < ε)
    (B H upper : ℝ) (hB : 0 < B) (hH : 0 < H) (hu : 0 < upper) :
    ∀ᶠ β : ℝ in atTop, ∃ small wide : Signals,
      TheoryAtFor β ε small ∧ TheoryAtFor β ε wide ∧
      (∀ i j : Fin 6, i < j → 0 < small.bMass j-small.bMass i ∧
        10*(small.bMass j-small.bMass i) ≤ wide.bMass j-wide.bMass i) ∧
      ∀ i : Fin 6,
        (H*Real.exp (-β/B) < small.bMass i ∧ small.bMass i < upper) ∧
        (H*Real.exp (-β/B) < wide.bMass i ∧ wide.bMass i < upper) := by
  obtain ⟨A,θ,hA,h⟩ := common_mass_family ε hε 10 (by norm_num)
  have hlarge := kernelMassShape_dominates_proxy θ (A:=A/8) (by positivity) hB hH
  have hzero : Tendsto (fun β => (2*A)*kernelMassShape θ β) atTop (𝓝 0) := by
    simpa using (kernelMassShape_tendsto_zero θ).const_mul (2*A)
  filter_upwards [h,hlarge,hzero.eventually_lt_const hu] with β hb hL hU
  obtain ⟨τ,hτ,hc,sm,lg,ts,tl,bs,bl⟩ := hb
  refine ⟨sm,lg,ts,tl,?_,?_⟩
  · intro i j hij
    have hd : 0 < (j.val:ℝ) - i.val := sub_pos.mpr (by exact_mod_cast hij)
    have ls := bs.1 i j hij
    have lw := bl.1 i j hij
    have hp : 0 < 2*(τ/(10:ℝ)^2)*((j.val:ℝ)-i.val) := by positivity
    exact ⟨hp.trans_le ls.1, by linarith only [ls.2,lw.1]⟩
  · intro i
    have hs := centered_mass_bounds (show 0 < τ/(10:ℝ)^2 by positivity)
      (show 128*(τ/(10:ℝ)^2) ≤ A*kernelMassShape θ β by linarith) bs i
    have hw := centered_mass_bounds hτ hc bl i
    exact ⟨⟨by linarith only [hL,hs.1], by linarith only [hU,hs.2]⟩,
      ⟨by linarith only [hL,hw.1], by linarith only [hU,hw.2]⟩⟩

/-- One actual continuum witness and its unchanged mass readings allow all
seven relative positions of a trial log scale in the leading-slope test.
This statement does not use threshold matching. -/
theorem every_light_count_in_leading_test (ε : ℝ) (hε : 0 < ε) :
    ∀ᶠ β : ℝ in atTop, ∃ s : Signals, TheoryAtFor β ε s ∧
      ∃ C : Sequence, C.Path β ε ∧ s.Read C ∧
        ∀ k : ℕ, k ≤ 6 → ∃ ℓ : ℝ, 0 < ℓ ∧
          Thresholds.HasLightCount k s.bMass ℓ ∧
          Tendsto (fun i => (C.A i).β (C.N i) /
            Real.log (((C.S.spacing (C.N i))⁻¹) / ℓ)) atTop (𝓝 betaSlope) := by
  filter_upwards [scale_family ε hε 10 (by norm_num)] with β h
  obtain ⟨τ,hτ,_,s,_,hs,_,bw⟩ := h
  refine ⟨s,hs,?_⟩
  obtain ⟨C,P,F,m,B,T,S,V,_,_,path,_,read,_,_,_,_,masses,_⟩ := hs
  refine ⟨C,path,read,?_⟩
  have ordered : StrictMono s.bMass := by
    intro i j hij
    have hd : 0 < (j.val:ℝ) - i.val := sub_pos.mpr (by exact_mod_cast hij)
    have lower : 0 < 2*τ*((j.val:ℝ)-i.val) := by positivity
    exact sub_pos.mp (lower.trans_le (bw i j hij).1)
  intro k hk
  have logOrder : StrictMono (fun i => Real.log (s.bMass i)) :=
    fun i _ hij => Real.log_lt_log (masses.positive i) (ordered hij)
  obtain ⟨x,cut⟩ := Thresholds.exists_separating_cut hk _ logOrder
  refine ⟨Real.exp x,Real.exp_pos x,?_,
    path_running_any_lambda C β ε _ path (Real.exp_pos x)⟩
  intro i
  constructor
  · intro hi
    simpa only [Real.exp_log (masses.positive i)] using Real.exp_lt_exp.mpr ((cut i).1 hi)
  · intro hi
    simpa only [Real.exp_log (masses.positive i)] using Real.exp_lt_exp.mpr ((cut i).2 hi)

#print axioms common_mass_family
#print axioms centered_mass_ratio_lt_ten
#print axioms calibrated_mean_proxy_interval
#print axioms small_in_reference_heavy_to_proxy
#print axioms every_light_count_in_leading_test
end Tenfold
