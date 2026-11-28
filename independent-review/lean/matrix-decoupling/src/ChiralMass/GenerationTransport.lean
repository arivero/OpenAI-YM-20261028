import ChiralMass.GenerationBlocks
import YM.CF.Phase.Global
import YM.CF.Dial.Snow
set_option autoImplicit false
set_option maxRecDepth 12000
noncomputable section
namespace ChiralMass.GenerationTransport
open YM YM.CF YM.CF.SU YM.CF.Lat YM.CF.Cube YM.CF.Phase YM.CF.Fock YM.CF.Dial YM.Lattice Matrix
open ChiralMass.GenerationLift ChiralMass.GenerationBlocks
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator Topology Kronecker BigOperators
attribute [local instance] opCStarAlgebra

/-- A single increment along the actual three-copy geometric path scales
exactly to n copies, including the original chosen logarithmic branch. -/
theorem actual_rad_scale (n : ℕ) [NeZero n] {m B : Side} (c : Part m B)
    {e : ℝ} (b : Room B e) {U : Skin m B} (h : Guard U e)
    {s : ArrayF m} {r : Zone} (V : Verified m B margin U s r)
    {x y : Sq} (hx : x ∈ zone r) (hy : y ∈ zone r)
    (j : ℕ) (hj : j < way B) :
    (3 : ℂ) * spark (GenerationLift.occ n c (links U))
      (pairingField n (grain m B U s (increment B j x y)))
      (pairingField n (grain m B U s (increment B (j+1) x y))) =
      (n : ℂ) * rad m B c U s x y j := by
  have hj0 := inc_in hx hy B (show j ≤ way B by omega)
  have hj1 := inc_in hx hy B (show j+1 ≤ way B by omega)
  have hc := plaq_lens b h
  have hunit := (bow_ok c b h V hj0).2
  have hshort := short c b h V hj0 hj1 (inc_gap hx hy B j)
  let P := projector (frame singleMatter (links U) c).H
  let A := singlePairField (grain m B U s (increment B j x y))
  let D := singlePairField (grain m B U s (increment B (j+1) x y))
  have hc3 : PlaqBound (generationMatter 3) (links U) (1/60) := by
    rw [matter_three]
    exact hc
  have hc1 := (plaquette_bound_equiv 3 _ _ _).mp hc3
  have hocc := occupied_block 3 (CSide m B) (links U) c hc1 hc3
  have hp0 := pairingField_block 3 (CSide m B) (grain m B U s (increment B j x y))
  have hp1 := pairingField_block 3 (CSide m B) (grain m B U s (increment B (j+1) x y))
  have hP3 : lens m B c U = blockMap 3 (CSide m B) P := by
    change projector (frame matter (links U) c).H = _
    rw [← matter_three]
    exact hocc
  have hA3 : bow m B U s (increment B j x y) = blockMap 3 (CSide m B) A := by
    change Cfield (grain m B U s (increment B j x y)) = _
    rw [← pairingField_three]
    exact hp0
  have hD3 : bow m B U s (increment B (j+1) x y) = blockMap 3 (CSide m B) D := by
    change Cfield (grain m B U s (increment B (j+1) x y)) = _
    rw [← pairingField_three]
    exact hp1
  rw [hP3,hA3] at hunit
  rw [hP3,hA3,hD3] at hshort
  obtain ⟨hu,hs⟩ := reflect_transport _ _ _ _ hunit hshort
  have hrel := actual_spark_three_relation n (CSide m B) (links U) c
    (grain m B U s (increment B j x y)) (grain m B U s (increment B (j+1) x y)) hc hu hs
  simpa only [rad, lens, bow, pairingField_three, GenerationLift.occ, occP, matter_three] using hrel


def lensN (n : ℕ) (m B : Side) (c : Part m B) (U : Skin m B) :=
  GenerationLift.occ n c (links U)

def bowN (n : ℕ) (m B : Side) (U : Skin m B) (s : ArrayF m) (q : Sq) :=
  pairingField n (grain m B U s q)

section
variable (n : ℕ) [NeZero n] {m B : Side} (c : Part m B)
    {e : ℝ} (b : Room B e) {U : Skin m B} (h : Guard U e)
    {s : ArrayF m} {r : Zone} (V : Verified m B margin U s r)
include b h V

lemma transport_blocks (q t : Sq) (hq : q ∈ zone r) (ht : t ∈ zone r)
    (hnear : ‖t-q‖ ≤ 2/(way B:ℝ)) :
    let P := projector (frame singleMatter (links U) c).H
    let A := singlePairField (grain m B U s q)
    let D := singlePairField (grain m B U s t)
    IsUnit (stage P A) ∧ ‖relay P A D - 1‖ < 1 := by
  let P := projector (frame singleMatter (links U) c).H
  let A := singlePairField (grain m B U s q)
  let D := singlePairField (grain m B U s t)
  have hc := plaq_lens b h
  have hc3 : PlaqBound (generationMatter 3) (links U) (1/60) := by rw [matter_three]; exact hc
  have hc1 := (plaquette_bound_equiv 3 _ _ _).mp hc3
  have hocc := occupied_block 3 (CSide m B) (links U) c hc1 hc3
  have hp0 := pairingField_block 3 (CSide m B) (grain m B U s q)
  have hp1 := pairingField_block 3 (CSide m B) (grain m B U s t)
  have hP3 : lens m B c U = blockMap 3 (CSide m B) P := by
    change projector (frame matter (links U) c).H = _
    rw [← matter_three]
    exact hocc
  have hA3 : bow m B U s q = blockMap 3 (CSide m B) A := by
    change Cfield (grain m B U s q) = _
    rw [← pairingField_three]
    exact hp0
  have hD3 : bow m B U s t = blockMap 3 (CSide m B) D := by
    change Cfield (grain m B U s t) = _
    rw [← pairingField_three]
    exact hp1
  have hu := (bow_ok c b h V hq).2
  have hs := short c b h V hq ht hnear
  rw [hP3,hA3] at hu
  rw [hP3,hA3,hD3] at hs
  exact reflect_transport _ _ _ _ hu hs

lemma stageN (q : Sq) (hq : q ∈ zone r) :
    IsUnit (stage (lensN n m B c U) (bowN n m B U s q)) := by
  have hs := (bow_ok c b h V hq).2
  let P := projector (frame singleMatter (links U) c).H
  let A := singlePairField (grain m B U s q)
  have hc := plaq_lens b h
  have hc3 : PlaqBound (generationMatter 3) (links U) (1/60) := by rw [matter_three]; exact hc
  have hc1 := (plaquette_bound_equiv 3 _ _ _).mp hc3
  have hcn := (plaquette_bound_equiv n _ _ _).mpr hc1
  have hP3 : lens m B c U = blockMap 3 (CSide m B) P := by
    change projector (frame matter (links U) c).H = _
    rw [← matter_three]
    exact occupied_block 3 _ _ _ hc1 hc3
  have hA3 : bow m B U s q = blockMap 3 (CSide m B) A := by
    change Cfield (grain m B U s q) = _
    rw [← pairingField_three]
    exact pairingField_block 3 _ _
  rw [hP3,hA3,blockMap_stage,blockMap_isUnit_iff] at hs
  change IsUnit (stage (GenerationLift.occ n c (links U)) (pairingField n (grain m B U s q)))
  unfold GenerationLift.occ
  rw [occupied_block n _ _ _ hc1 hcn,pairingField_block n _ _,blockMap_stage,blockMap_isUnit_iff]
  exact hs

lemma shortN (q t : Sq) (hq : q ∈ zone r) (ht : t ∈ zone r)
    (hnear : ‖t-q‖ ≤ 2/(way B:ℝ)) :
    ‖relay (lensN n m B c U) (bowN n m B U s q) (bowN n m B U s t) - 1‖ < 1 := by
  obtain ⟨hu,hs⟩ := transport_blocks c b h V q t hq ht hnear
  have hc := plaq_lens b h
  have hc3 : PlaqBound (generationMatter 3) (links U) (1/60) := by rw [matter_three]; exact hc
  have hc1 := (plaquette_bound_equiv 3 _ _ _).mp hc3
  have hcn := (plaquette_bound_equiv n _ _ _).mpr hc1
  unfold lensN bowN GenerationLift.occ
  rw [occupied_block n _ _ _ hc1 hcn,pairingField_block n _ _,pairingField_block n _ _,
    blockMap_relay n _ _ _ _ hu, ← blockMap_one n _, ← blockMap_sub,blockMap_norm]
  exact hs

lemma fullN (q : Sq) (hq : q ∈ zone r) :
    filled (lensN n m B c U) (bowN n m B U s q) ≠ 0 := by
  have hc := plaq_lens b h
  have hc3 : PlaqBound (generationMatter 3) (links U) (1/60) := by rw [matter_three]; exact hc
  have hc1 := (plaquette_bound_equiv 3 _ _ _).mp hc3
  have hcn := (plaquette_bound_equiv n _ _ _).mpr hc1
  apply YM.CF.Dial.signs_nz (band (generationMatter n) (links U) c hcn).projection
  · exact pairingField_skew n _ (grain_unit b h V hq)
  · exact stageN n c b h V q hq

omit V in
lemma lensN_projection : IsStarProjection (lensN n m B c U) := by
  have hc := plaq_lens b h
  have hc3 : PlaqBound (generationMatter 3) (links U) (1/60) := by rw [matter_three]; exact hc
  have hc1 := (plaquette_bound_equiv 3 _ _ _).mp hc3
  have hcn := (plaquette_bound_equiv n _ _ _).mpr hc1
  exact (band (generationMatter n) (links U) c hcn).projection

omit [NeZero n] in
lemma bowN_skew (q : Sq) (hq : q ∈ zone r) : (bowN n m B U s q)ᵀ = -bowN n m B U s q :=
  pairingField_skew n _ (grain_unit b h V hq)

omit [NeZero n] in
lemma bowN_at (q : Sq) (hq : q ∈ zone r) :
    ContinuousAt (fun t : Skin m B × ArrayF m × Sq => bowN n m B t.1 t.2.1 t.2.2) (U,s,q) := by
  let f := fun t : Skin m B × ArrayF m × Sq => grain m B t.1 t.2.1 t.2.2
  have hf := paintV_at hq.1 b.1 h V hq.2 b.2.2
  have ht : ContinuousAt f (U,s,q) := continuousAt_pi.mpr fun i => continuousAt_pi.mp hf (node i)
  change ContinuousAt (pairingField n ∘ f) _
  exact (pairingField_cont n).continuousAt.comp ht

def radN (x y : Sq) (j : ℕ) :=
  spark (lensN n m B c U) (bowN n m B U s (increment B j x y))
    (bowN n m B U s (increment B (j+1) x y))

def rayN (x y : Sq) := ∑ j∈Finset.range (way B), radN n c (U:=U) (s:=s) x y j

lemma rayN_scale (x y : Sq) (hx : x ∈ zone r) (hy : y ∈ zone r) :
    rayN n c (U:=U) (s:=s) x y = ((n:ℂ)/3) * ray m B c U s x y := by
  have he : (3:ℂ) * rayN n c (U:=U) (s:=s) x y = (n:ℂ) * ray m B c U s x y := by
    unfold rayN ray
    rw [Finset.mul_sum,Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j hj
    exact actual_rad_scale n c b h V hx hy j (Finset.mem_range.mp hj)
  linear_combination (1/3 : ℂ) * he

lemma point_logN (o : UNI (Tx (CSide m B) (Slots n)))
    (S : Finset (Tx (CSide m B) (Slots n)))
    (e : lensN n m B c U = twist o (cutM S))
    (x y : Sq) (hx : x∈zone r) (hy : y∈zone r) :
    Complex.exp (rayN n c (U:=U) (s:=s) x y) * stratum o S (bowN n m B U s x) =
      stratum o S (bowN n m B U s y) := by
  let f y := rayN n c (U:=U) (s:=s) x y
  let C y := stratum o S (bowN n m B U s y)
  have hc y (hy : y∈zone r) : C y ≠ 0 := by
    have hg := fullN n c b h V y hy
    rw [e] at hg
    exact strata_gap _ _ _ hg
  have ht : ContinuousOn f (zone r) := by
    have hh := (continuousOn_const (c := ((n:ℂ)/3))).mul (ray_contzone c b h V hx)
    apply hh.congr
    intro y hy
    exact rayN_scale n c b h V x y hx hy
  have hf : ContinuousOn C (zone r) := by
    intro v hv
    apply ContinuousAt.continuousWithinAt
    unfold C stratum
    let A := fun y:Sq => (U,s,y)
    have ha : Continuous A := continuous_const.prodMk (continuous_const.prodMk continuous_id)
    let Y := fun i : Skin m B × ArrayF m × Sq => bowN n m B i.1 i.2.1 i.2.2
    have he : ContinuousAt (Y ∘ A) v := (show ContinuousAt Y (A v) from bowN_at n b h V v hv).comp ha.continuousAt
    have hk : ContinuousAt (pairWave (n:=Tx (CSide m B) (Slots n)) ∘ Y ∘ A) v :=
      pairWave_cont.continuousAt.comp he
    exact (continuousAt_const (y:=(wedge _ _))).inner hk
  let g' := fun y => Complex.exp (f y) * C x
  have hg' : ContinuousOn g' (zone r) := (Complex.continuous_exp.comp_continuousOn ht).mul continuousOn_const
  have hu : g' x = C x := by
    unfold g' f rayN radN
    simp_rw [inc_same,spark_equal (lensN_projection n c b h) (stageN n c b h V x hx)]
    simp
  apply stalk (cube_path r).isPreconnected hg' hf x hx _ hc hu y hy
  intro v hv
  let Z := increment B
  unfold g'
  rw [mul_pow]
  unfold f rayN
  suffices H : ∀ j ≤ way B,
      Complex.exp (∑ i∈Finset.range j, radN n c (U:=U) (s:=s) x v i)^2*C x^2 = C (Z j x v)^2 by
    have hi := H (way B) le_rfl
    simpa only [Z,inc_last] using hi
  intro j hj
  induction j with
  | zero => rw [Finset.range_zero,Finset.sum_empty,Complex.exp_zero,one_pow,one_mul, show Z 0 x v=x from inc_zero ..]
  | succ j ih =>
    have he := ih (by omega)
    have g1 := inc_in hx hv B (show j≤way B by omega)
    have g2 := inc_in hx hv B hj
    have hs1 := bowN_skew n b h V _ g1
    have hs2 := bowN_skew n b h V _ g2
    have hw := stageN n c b h V _ g1
    have hl := shortN n c b h V _ _ g1 g2 (inc_gap hx hv B j)
    rw [Finset.sum_range_succ,add_comm _ (radN _ _ _ _ _),Complex.exp_add,mul_pow,mul_assoc,he,radN,e]
    rw [e] at hw hl
    exact spark_sq _ _ hs1 hs2 hw hl


lemma rayN_filled (x y : Sq) (hx : x∈zone r) (hy : y∈zone r) :
    Complex.exp (((n:ℂ)/3) * ray m B c U s x y) • filled (lensN n m B c U) (bowN n m B U s x) =
      filled (lensN n m B c U) (bowN n m B U s y) := by
  obtain ⟨o,S,e⟩ := spot_projection _ (lensN_projection n c b h)
  rw [← rayN_scale n c b h V x y hx hy, e,placed,placed,smul_smul,
    point_logN n c b h V o S e x y hx hy]


end

def pairN (n : ℕ) (m B : Side) (U : Skin m B) (x : Cue m) :=
  bowN n m B U (slot m x) (stick 0)

lemma spot_pairN (n : ℕ) {m B : Side} {x : Cue m} (i : Row)
    (s : ArrayF m) (u : ∀ j : Index m, s (j,i)=x j) (U : Skin m B) :
    bowN n m B U s (stick i) = pairN n m B U x := by
  have h (i) (z) : paint m B U (slot m x) (stick i) z =
      ∑ a, weight m B z a • freight m B U z a (x a) := by
    rw [paint,Fintype.sum_prod_type]
    apply Finset.sum_congr rfl
    intro a _
    rw [Finset.sum_eq_single_of_mem _ (Finset.mem_univ i),stick,dirac_cash]
    rfl
    intro b _ hb
    rw [empty_cash (show stick i b=0 from by simp [stick, hb]),zero_smul]
  have H : paintV m B U (slot m x) (stick i) = paintV m B U (slot m x) (stick 0) := by
    funext y
    unfold paintV
    rw [h,h]
  unfold bowN pairN
  congr 1
  unfold grain
  have G : paintV m B U s (stick i) = paintV m B U (slot m x) (stick i) := by
    apply paintV_agree
    intro j hj
    have hj' : j.2=i := by
      by_contra hne
      apply hj
      simp [stick,hne]
    subst hj'
    exact u j.1
  rw [G]
  rw [H]


section Descent
variable (n : ℕ) [NeZero n] {m B : Side} (c : Part m B)
    {e : ℝ} (b : Room B e) {U : Skin m B} (g : Guard U e)
include b g

lemma bill_fillN (x y : Cue m) (E : EdgeP m B U x y) :
    Complex.exp (((n:ℂ)/3) * amount m B c U x y) •
      filled (lensN n m B c U) (pairN n m B U x) =
      filled (lensN n m B c U) (pairN n m B U y) := by
  have he := rayN_filled n c b g (show Verified _ _ _ _ _ _ from E)
    (stick 0) (stick 1)
    (stick_in 0 (show (0:Row) ∈ insert 1 {0} by simp))
    (stick_in 1 (show (1:Row) ∈ insert 1 {0} by simp))
  rw [spot_pairN n 0 (x:=x) _ (fun j => by simp [YM.CF.Phase.twin,capRow,slot]),
    spot_pairN n 1 (x:=y) _ (fun j => by simp [YM.CF.Phase.twin,capRow])] at he
  exact he

lemma log_fillN (x y : Cue m) (hx : ZeroF m B U x) (hy : ZeroF m B U y) :
    Complex.exp (((n:ℂ)/3) * logs m B c U x y) •
      filled (lensN n m B c U) (pairN n m B U x) =
      filled (lensN n m B c U) (pairN n m B U y) := by
  obtain ⟨z,G,H⟩ := arches hx hy
  rw [echoes c b g x y z ⟨G,H⟩,bill, mul_sub, Complex.exp_sub,div_eq_inv_mul, mul_smul,
    bill_fillN n c b g x z G, ← bill_fillN n c b g y z H, smul_smul,
    inv_mul_cancel₀ (Complex.exp_ne_zero _),one_smul]
end Descent

#print axioms log_fillN
#print axioms bill_fillN
#print axioms spot_pairN
#print axioms rayN_filled
#print axioms point_logN

#print axioms rayN_scale
#print axioms bowN_at
#print axioms fullN
#print axioms shortN
#print axioms actual_rad_scale
end ChiralMass.GenerationTransport
