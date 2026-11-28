import ChiralMass.GenerationRegulator
import YM.CF.Reflect.Park
set_option autoImplicit false
set_option maxHeartbeats 700000
noncomputable section
namespace ChiralMass.GenerationGauge
open NormedSpace YM YM.CF YM.CF.Fock YM.CF.SU YM.CF.Lat YM.CF.Cube YM.CF.Tenant YM.CF.Phase
  YM.CF.Mir YM.CF.Mir.Trip YM.CF.RP YM.CF.Reflect YM.Lattice MeasureTheory Finset Filter
open ChiralMass.GenerationLift ChiralMass.GenerationTransport ChiralMass.GenerationReference
  ChiralMass.GenerationGlobal ChiralMass.GenerationRegulator
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator InnerProductSpace BigOperators Topology BoundedContinuousFunction ComplexOrder
attribute [local instance] opCStarAlgebra

lemma ref_frameN (n : ℕ) [NeZero n] {L : Side} (t : Site L → E) :
    acts (quantU (n:=Tx L (Slots n)) (conjG (generationMatter n) t)).val (referenceBra n L) = referenceBra n L := by
  unfold referenceBra
  rw [map_smul]
  congr 1
  apply PiLp.ext
  intro i
  rw [basis_act]
  let V := (conjG (generationMatter n) t).val
  change quant (n:=Tx L (Slots n)) V i (upperN n L) = _
  by_cases h : i = upperN n L
  · subst i
    simp [det_of_plusN n t,V]
  rw [col_unique (turn_plusN n t).symm _ (Ne.symm h),basis_apply,if_neg h]

variable {m B : Side} {c : Part m B} {A D d e β : ℝ} {W : Scroll m B c}

def colorWN (n : ℕ) [NeZero n] (v : Geometry (CSide m B)) : UNI (Finset (MindN n m B)) :=
  quantU (n:=MindN n m B) (conjG (generationMatter n) (v ∘ node))

def rideGN (n : ℕ) [NeZero n] (v : Geometry (CSide m B))
    (f : Pack m B → FC (MindN n m B)) (x : Pack m B) :=
  twist (star (colorWN n v)) (f (nextG v x))

lemma pointwise_covariance (n : ℕ) [NeZero n] (H : ScaleK A D W) (g : Budget B e d)
    (τ a : ℝ) (l : Foot m B) (v : Geometry (CSide m B))
    (f : Pack m B → FC (MindN n m B)) (x : Pack m B) :
    ratioOpN n W e β τ a l (rideGN n v f) x = ratioOpN n W e β τ a l f (nextG v x) := by
  unfold ratioOpN
  by_cases k : x ∈ TallyR m B e β
  · have hp := tallyP k
    let S := nextG v x
    let Y := v ∘ node (N:=CSide m B)
    let V := conjG (generationMatter n) Y
    let Q := quantU (n:=MindN n m B) V
    have hQ : acts Q.val (referenceBra n (CSide m B)) = referenceBra n (CSide m B) := ref_frameN n Y
    have he : pairWave (n:=MindN n m B) (pairN n m B S.1 S.2) =
        acts Q.val (pairWave (pairN n m B x.1 x.2)) := by
      have ht := pairN_g n (U:=x.1) v x.2
      rw [show pairN n m B S.1 S.2 = congrC V _ from ht,congrC, ← pair_cov]
      rfl
    let X := Hn n m B l S.1
    have hX : X = twist V (Hn n m B l x.1) := by
      unfold X Hn
      rw [show links S.1 = Lattice.gauge Y (links x.1) from links_g ..]
      exact twistH ..
    let F := rideGN n v f
    have hF : f S = twist Q (F x) := by
      have he := twist_inv (star Q) (f S)
      rw [star_star] at he
      exact he.symm
    rw [Set.indicator_of_mem k, Set.indicator_of_mem ((anew ..).mpr k)]
    unfold amplitudeOpN
    rw [net_price, show cabin W (nextG v x)=_ from cabin_g H g hp v]
    apply congrArg
    change _ = inner ℂ _ (acts (f S * quant (n:=MindN n m B) (grow X _)) (pairWave (pairN n m B S.1 S.2)))
    have hflow : twist Q (quant (grow (Hn n m B l x.1) τ)) =
        quant (grow (twist V (Hn n m B l x.1)) τ) := by
      rw [← quant_twist,grow,breeze_exp,map_smul]
      rfl
    rw [hF,hX,he,← hflow]
    change _ = inner ℂ _ (acts (twist Q _ * twist Q _) (acts Q.val _))
    rw [←map_mul]
    symm
    rw [← swivel]
    nth_rw 1 [← hQ]
    exact act_unit_inner ..
  simp only [Set.indicator_of_notMem k]
  rw [Set.indicator_of_notMem (fun z => k ((anew v x).mp z))]


theorem integrated_covariance (n : ℕ) [NeZero n] (H : ScaleK A D W) (g : Budget B e d)
    (τ a : ℝ) (l : Foot m B) (v : Geometry (CSide m B))
    (f : Pack m B → FC (MindN n m B)) :
    (∫ x, ratioOpN n W e β τ a l (rideGN n v f) x ∂wheel m B) =
      ∫ x, ratioOpN n W e β τ a l f x ∂wheel m B := by
  nth_rw 2 [← (inspect (m:=m) (B:=B) v).integral_comp (appoint v)]
  apply integral_congr_ae
  exact Filter.Eventually.of_forall (pointwise_covariance n H g τ a l v f)

theorem readN_gauge (n : ℕ) [NeZero n] (H : ScaleK A D W) (g : Budget B e d)
    (τ a : ℝ) (l : Foot m B) (v : Geometry (CSide m B))
    (O : FC (MindN n m B)) :
    readN n W e β τ a l (twist (star (colorWN n v)) O) = readN n W e β τ a l O := by
  have ht : rideGN n v (fun _ => O) = (fun _ => twist (star (colorWN n v)) O) := by
    funext x
    rfl
  have hh := integrated_covariance (β:=β) n H g τ a l v (fun _ => O)
  rw [ht] at hh
  exact congrArg (fun z : ℂ => z / rawN n W e β τ a l) hh

#print axioms readN_gauge
#print axioms integrated_covariance
#print axioms ref_frameN
#print axioms pointwise_covariance
end ChiralMass.GenerationGauge
