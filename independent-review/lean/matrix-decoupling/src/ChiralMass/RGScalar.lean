import YM.Tree.Cut
import ChiralMass.HiggsGauge
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.InnerProductSpace.Basic

/-! A Higgs shell on the actual finite blocking forests. The estimates are on
the scalar quadratic form in lattice units and do not require flat links. -/
set_option autoImplicit false
set_option maxHeartbeats 350000
noncomputable section
namespace ChiralMass.RGScalar
open YM YM.Lattice YM.Tree Finset
open scoped BigOperators RealInnerProductSpace

variable {c f : Side} {R : Ratio c f} (A : Forest R)
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Fine sites with an outgoing tree edge on the path to this block's root. -/
def route (x : Site f) : Finset (Site f) :=
  if h : leaf R x then insert x (route (x+(A.up x).vec)) else ∅
termination_by A.height x
decreasing_by exact A.rise x h

private theorem route_props (x : Site f) :
    ∀ s ∈ route A x, A.height s ≤ A.height x ∧ R.parent s = R.parent x := by
  induction x using Forest.hike.induct A with
  | case1 x hx ih =>
    rw [route, dif_pos hx]
    intro s hs
    rcases mem_insert.mp hs with rfl|hs
    · exact ⟨le_rfl,rfl⟩
    · exact ⟨(ih s hs).1.trans (A.rise x hx).le,(ih s hs).2.trans (A.stays x hx)⟩
  | case2 x hx => rw [route,dif_neg hx]; simp

private theorem route_fresh (x : Site f) (h : leaf R x) :
    x ∉ route A (x+(A.up x).vec) := by
  intro hx
  exact (A.rise x h).not_ge (route_props A _ x hx).1

private theorem route_card (x : Site f) : (route A x).card ≤ A.height x := by
  induction x using Forest.hike.induct A with
  | case1 x hx ih =>
    rw [route,dif_pos hx,card_insert_of_notMem (route_fresh A x hx)]
    exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (A.rise x hx))
  | case2 x hx => rw [route,dif_neg hx]; simp

def edgeNorm (v : Site f → V) (x : Site f) : ℝ :=
  if leaf R x then ‖v x-v (x+(A.up x).vec)‖ else 0

omit [InnerProductSpace ℝ V] in
private theorem route_norm (v : Site f → V) (x : Site f) :
    ‖v x - v (R.embed (R.parent x))‖ ≤ ∑ j ∈ route A x, edgeNorm A v j := by
  induction x using Forest.hike.induct A with
  | case1 x hx ih =>
    rw [route,dif_pos hx,sum_insert (route_fresh A x hx)]
    rw [A.stays x hx] at ih
    calc
      _ ≤ ‖v x-v (x+(A.up x).vec)‖ + ‖v (x+(A.up x).vec)-v (R.embed (R.parent x))‖ :=
        norm_sub_le_norm_sub_add_norm_sub _ _ _
      _ ≤ _ := by simpa [edgeNorm,hx] using add_le_add_left ih ‖v x-v (x+(A.up x).vec)‖
  | case2 x hx =>
    have e : x=R.embed (R.parent x) := Classical.not_not.mp hx
    rw [route,dif_neg hx,← e,sub_self,norm_zero,sum_empty]

def cell (r : Site c) : Finset (Site f) := univ.filter (fun x => R.parent x = r)
def energy (v : Site f → V) (r : Site c) : ℝ := ∑ x ∈ cell (R:=R) r, edgeNorm A v x ^ 2

omit [InnerProductSpace ℝ V] in
theorem root_bound (v : Site f → V) (x : Site f) :
    ‖v x-v (R.embed (R.parent x))‖^2 ≤ (4*(R.count.val:ℝ))*energy A v (R.parent x) := by
  have hcard : ((route A x).card:ℝ) ≤ 4*(R.count.val:ℝ) := by
    exact_mod_cast (route_card A x).trans (A.bound x)
  have hs : route A x ⊆ cell (R:=R) (R.parent x) := by
    intro j hj
    exact mem_filter.mpr ⟨mem_univ _,(route_props A x j hj).2⟩
  have hc := sq_sum_le_card_mul_sum_sq (s:=route A x) (f:=edgeNorm A v)
  calc
    _ ≤ (∑ j ∈ route A x,edgeNorm A v j)^2 :=
      pow_le_pow_left₀ (norm_nonneg _) (route_norm A v x) 2
    _ ≤ _ := hc
    _ ≤ _ := mul_le_mul hcard
      (Finset.sum_le_sum_of_subset_of_nonneg hs (fun j _ _ => sq_nonneg _))
      (Finset.sum_nonneg (fun _ _ => sq_nonneg _)) (by positivity)

def mean {I : Type*} [Fintype I] (v : I → V) : V :=
  (Fintype.card I:ℝ)⁻¹ • ∑ i, v i

private theorem variance_bound {I : Type*} [Fintype I] [Nonempty I] (w : I → V) (z : V) :
    ∑ i, ‖w i‖^2 ≤ ∑ i, ‖w i-z‖^2 + (Fintype.card I:ℝ)*‖mean w‖^2 := by
  have hn : (Fintype.card I:ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hmean : (Fintype.card I:ℝ) • mean w = ∑ i, w i := by
    rw [mean,smul_smul,mul_inv_cancel₀ hn,one_smul]
  have hinner : (∑ i, (inner ℝ (w i) z)) = (Fintype.card I:ℝ)*(inner ℝ (mean w) z) := by
    rw [← sum_inner, ← hmean,real_inner_smul_left]
  simp_rw [norm_sub_sq_real (w _) z]
  rw [sum_add_distrib,sum_sub_distrib,← mul_sum,hinner,sum_const,card_univ,nsmul_eq_mul]
  have h := mul_nonneg (Nat.cast_nonneg (α:=ℝ) (Fintype.card I)) (sq_nonneg ‖mean w-z‖)
  rw [norm_sub_sq_real] at h
  linarith

/-- Block Poincare inequality in the tree frame, with constant depending
on L and dimension, uniformly in the number of blocks and in the links. -/
theorem block_poincare (v : Site f → V) (r : Site c) :
    ∑ y : Site R.count, ‖v (R.assemble (r,y))‖^2 ≤
      (R.count.val:ℝ)^4 * (4*(R.count.val:ℝ)) * energy A v r +
      (R.count.val:ℝ)^4 * ‖mean (fun y : Site R.count => v (R.assemble (r,y)))‖^2 := by
  let w (y : Site R.count) := v (R.assemble (r,y))
  have h := variance_bound w (v (R.embed r))
  rw [site_card,Nat.cast_pow] at h
  have hs (y : Site R.count) : ‖w y-v (R.embed r)‖^2 ≤ (4*(R.count.val:ℝ))*energy A v r := by
    simpa [w] using root_bound A v (R.assemble (r,y))
  have hb := Finset.sum_le_sum (s:=univ) (fun i _ => hs i)
  simp only [Finset.sum_const,Finset.card_univ,site_card,nsmul_eq_mul,Nat.cast_pow] at hb
  exact h.trans (by simpa only [mul_assoc] using add_le_add_left hb ((R.count.val:ℝ)^4*‖mean w‖^2))

/-- Transport the Higgs into the actual rooted frame. Here ρ may be any
unitary/orthogonal representation on the underlying real Hilbert space. -/
def dressed {G : YM.Gauge} (ρ : G.El →* (V ≃ₗᵢ[ℝ] V)) (U : YM.Wilson.Config G f)
    (v : Site f → V) (x : Site f) : V := ρ (A.foldAt U x) (v x)

theorem dressed_norm {G : YM.Gauge} (ρ : G.El →* (V ≃ₗᵢ[ℝ] V)) (U : YM.Wilson.Config G f)
    (v : Site f → V) (x : Site f) : ‖dressed A ρ U v x‖ = ‖v x‖ := (ρ _).norm_map _

/-- A fine gauge change acts on each transported Higgs by the gauge
transformation at the coarse root, including both endpoint factors. -/
theorem dressed_covariant {G : YM.Gauge} (ρ : G.El →* (V ≃ₗᵢ[ℝ] V))
    (t : Site f → G.El) (U : YM.Wilson.Config G f) (v : Site f → V) (x : Site f) :
    dressed A ρ (Lattice.gauge t U) (fun y => ρ (t y) (v y)) x =
      ρ (t (R.embed (R.parent x))) (dressed A ρ U v x) := by
  have hf : A.foldAt (Lattice.gauge t U) x * t x = t (R.embed (R.parent x)) * A.foldAt U x := by
    simp [Forest.foldAt,travel_gauge,A.hike_root,mul_assoc]
  change ((ρ (A.foldAt (Lattice.gauge t U) x)) * (ρ (t x))) (v x) =
    ((ρ (t (R.embed (R.parent x)))) * (ρ (A.foldAt U x))) (v x)
  rw [← map_mul, ← map_mul,hf]

theorem block_mean_covariant {G : YM.Gauge} (ρ : G.El →* (V ≃ₗᵢ[ℝ] V))
    (t : Site f → G.El) (U : YM.Wilson.Config G f) (v : Site f → V) (r : Site c) :
    mean (fun y : Site R.count => dressed A ρ (Lattice.gauge t U)
      (fun x => ρ (t x) (v x)) (R.assemble (r,y))) =
    ρ (t (R.embed r)) (mean (fun y : Site R.count => dressed A ρ U v (R.assemble (r,y)))) := by
  simp [mean,dressed_covariant,map_smul,map_sum]

theorem dressed_tree_edge {G : YM.Gauge} (ρ : G.El →* (V ≃ₗᵢ[ℝ] V)) (U : YM.Wilson.Config G f)
    (v : Site f → V) (x : Site f) (hx : leaf R x) :
    edgeNorm A (dressed A ρ U v) x =
      ‖v x - ρ ((A.up x).read U x) (v (x+(A.up x).vec))‖ := by
  rw [edgeNorm,if_pos hx]
  unfold dressed
  rw [← A.fold_step U hx,map_mul]
  change ‖(ρ (A.foldAt U x)) (v x) - (ρ (A.foldAt U x)) ((ρ ((A.up x).read U x)) _)‖ = _
  rw [← map_sub,LinearIsometryEquiv.norm_map]

theorem covariant_poincare {G : YM.Gauge} (ρ : G.El →* (V ≃ₗᵢ[ℝ] V))
    (U : YM.Wilson.Config G f) (v : Site f → V) (r : Site c) :
    ∑ y : Site R.count, ‖v (R.assemble (r,y))‖^2 ≤
      (R.count.val:ℝ)^4 * (4*(R.count.val:ℝ)) * energy A (dressed A ρ U v) r +
      (R.count.val:ℝ)^4 * ‖mean (fun y : Site R.count => dressed A ρ U v (R.assemble (r,y)))‖^2 := by
  simpa only [dressed_norm] using block_poincare A (dressed A ρ U v) r

/-- A real scalar mass counterterm `u` may have either sign. Positivity of
`u + min ...` gives a positive high-field quadratic form even near `u = 0`. -/
theorem shell_coercive {G : YM.Gauge} (ρ : G.El →* (V ≃ₗᵢ[ℝ] V))
    (U : YM.Wilson.Config G f) (v : Site f → V) (r : Site c)
    (u κ : ℝ) (hκ : 0 ≤ κ) :
    let n := (R.count.val:ℝ)^4
    let K := n * (4*(R.count.val:ℝ))
    let N := ∑ y : Site R.count, ‖v (R.assemble (r,y))‖^2
    let S := n * ‖mean (fun y : Site R.count => dressed A ρ U v (R.assemble (r,y)))‖^2
    (u+min K⁻¹ κ)*N ≤ u*N + energy A (dressed A ρ U v) r + κ*S := by
  intro n K N S
  have hK : 0<K := by dsimp [K,n]; have hr := R.count.pos; positivity
  have hN : N ≤ K*energy A (dressed A ρ U v) r+S := covariant_poincare A ρ U v r
  let a := min K⁻¹ κ
  have ha : 0 ≤ a := le_min (inv_nonneg.mpr hK.le) hκ
  have haK : a*K ≤ 1 := by
    calc a*K ≤ K⁻¹*K := mul_le_mul_of_nonneg_right (min_le_left _ _) hK.le
         _ = 1 := inv_mul_cancel₀ hK.ne'
  have hE : 0 ≤ energy A (dressed A ρ U v) r := Finset.sum_nonneg (fun _ _ => sq_nonneg _)
  have hS : 0 ≤ S := by dsimp [S,n]; positivity
  have hn := mul_le_mul_of_nonneg_left hN ha
  have he := mul_le_mul_of_nonneg_right haK hE
  have hs := mul_le_mul_of_nonneg_right (show a ≤ κ from min_le_right _ _) hS
  change (u+a)*N ≤ _
  rw [add_mul,add_assoc,add_le_add_iff_left]
  calc a*N ≤ a*(K*energy A (dressed A ρ U v) r+S) := hn
       _ = (a*K)*energy A (dressed A ρ U v) r+a*S := by ring
       _ ≤ energy A (dressed A ρ U v) r+κ*S := by simpa only [one_mul] using add_le_add he hs

section Fund
open YM.CF YM.CF.SU YM.CF.Lat ChiralMass.HiggsField
open scoped Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

/-- The release's defining SU(5) action on the five-component scalar. -/
def fundamental : SU.E →* (Vect ≃ₗᵢ[ℝ] Vect) where
  toFun := realTurn
  map_one' := by
    apply LinearIsometryEquiv.ext; intro z
    change turn 1 z = z
    simp [turn,fund_one,acts]
  map_mul' g k := by
    apply LinearIsometryEquiv.ext; intro z
    exact turn_comp g k z

/-- Its matrix is exactly `SU.fund`, acting by matrix-vector product. -/
theorem fundamental_matrix (g : SU.E) (z : Vect) :
    WithLp.ofLp (fundamental g z) = (SU.fund g).mulVec (WithLp.ofLp z) := rfl
end Fund

end ChiralMass.RGScalar

#print axioms ChiralMass.RGScalar.covariant_poincare
#print axioms ChiralMass.RGScalar.dressed_tree_edge

#print axioms ChiralMass.RGScalar.shell_coercive
#print axioms ChiralMass.RGScalar.fundamental_matrix
#print axioms ChiralMass.RGScalar.block_mean_covariant
