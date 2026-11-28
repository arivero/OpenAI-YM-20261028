import ChiralMass.FamilyDynamics
import ChiralMass.GenerationGauge
import ChiralMass.HiggsGauge

/-! Exact gauge invariance after the full finite scalar and chiral integration
for arbitrary positive generation counts. -/
set_option autoImplicit false
set_option maxHeartbeats 700000
noncomputable section
namespace ChiralMass.FamilyDynamics
open YM YM.CF YM.Lattice YM.CF.SU YM.CF.Lat YM.CF.Fock YM.CF.Cube YM.CF.Tenant
  YM.CF.Phase YM.CF.Mir YM.CF.RP MeasureTheory Filter
open ChiralMass.GenerationLift ChiralMass.GenerationRegulator ChiralMass.GenerationGauge
open ChiralMass.HiggsField ChiralMass.HiggsLaplace ChiralMass.HiggsIntegrals
open ChiralMass.HiggsFunctional ChiralMass.FamilyLight
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator BigOperators Topology
attribute [local instance] YM.CF.opCStarAlgebra

variable {n : ℕ} [NeZero n] (p : Couplings n) (G : GeometryRow)
local notation "l₀" => CSide G.size G.subdivision
def rotatedField (v : Geometry l₀) (h : HiggsField.Field l₀) : HiggsField.Field l₀ :=
  fun x => turn (v (node x)) (h x)

theorem source_cov (v : Geometry l₀) (h : HiggsField.Field l₀) (z : ℂ) :
    twist (colorWN (m:=G.size) (B:=G.subdivision) n v) (source p G z h) =
      source p G z (rotatedField G v h) :=
  FamilyYukawa.bivariate_cov p.Yu p.Yd (DynamicalYukawa.components h) (v ∘ node) z z

theorem light_cov (τ a : ℝ) (v : Geometry l₀) (f : TestN n G) (x : Background G) (M : FC (Modes n G)) :
    linear n G τ a (rideGN n v f) x M =
      linear n G τ a f (nextG v x) (twist (colorWN n v) M) := by
  let Q := colorWN (m:=G.size) (B:=G.subdivision) n v
  have twistF : rideGN n v (fun y => f y * twist Q M) = (fun y => rideGN n v f y * M) := by
    funext y
    unfold rideGN
    change twist (star Q) (_ * twist Q M) = _
    rw [map_mul,twist_inv]
  rw [test_eval,test_eval]
  rw [← twistF]
  exact pointwise_covariance n G.scale G.budget τ a G.anchor v (fun y => f y*twist Q M) x

theorem all_family_gauge (τ a : ℝ) (v : Geometry l₀) (f : TestN n G) (z : ℂ) :
    reading p G τ a (rideGN n v f) z = reading p G τ a f z := by
  let g := v ∘ node (N:=l₀)
  let rot := rotatedField G v
  let A (xh : Background G × HiggsField.Field l₀) :=
    factor (fun q : Background G × HiggsField.Field l₀ => potential p.mass p.lam q.2)
      (fun q => p.hopping*kinetic (DynamicalYukawa.matterLinks q.1) q.2) z xh
  have w (x : Background G) (h : HiggsField.Field l₀) : A (nextG v x, rot h) = A (x,h) := by
    have link : DynamicalYukawa.matterLinks (nextG v x) =
        Lattice.gauge g (DynamicalYukawa.matterLinks x) := links_g x.1 v
    have rad := radius_gauge g h
    have pot : potential p.mass p.lam (rot h) = potential p.mass p.lam h := by
      unfold potential
      rw [show rot h = (fun x => turn (g x) (h x)) from rfl,rad.1,rad.2]
    have ke : kinetic (DynamicalYukawa.matterLinks (nextG v x)) (rot h) =
      kinetic (DynamicalYukawa.matterLinks x) h := by rw [link]; exact kinetic_gauge g _ h
    change Complex.exp (-(potential p.mass p.lam (rot h):ℂ) -
      z*((p.hopping*kinetic (DynamicalYukawa.matterLinks (nextG v x)) (rot h):ℝ):ℂ)) =
      Complex.exp (-(potential p.mass p.lam h:ℂ) -
      z*((p.hopping*kinetic (DynamicalYukawa.matterLinks x) h:ℝ):ℂ))
    rw [pot,ke]
  let F (xh : Background G × HiggsField.Field l₀) :=
    linear n G τ a f xh.1 (source p G z xh.2) * A xh
  let turnMap := Prod.map (nextG (m:=G.size) (B:=G.subdivision) v) rot
  have eq : reading p G τ a (rideGN n v f) z =
      ∫ q, F (turnMap q) ∂(wheel G.size G.subdivision).prod (gaussian l₀) := by
    unfold reading weighted
    apply integral_congr_ae
    filter_upwards with q
    change linear n G τ a (rideGN n v f) q.1 (source p G z q.2) * A q =
      linear n G τ a f (nextG v q.1) (source p G z (rot q.2)) * A (nextG v q.1,rot q.2)
    rw [light_cov,source_cov,w]
  rw [eq]
  let homeo : HiggsField.Field l₀ ≃ₜ HiggsField.Field l₀ :=
    Homeomorph.piCongrRight fun x => (realTurn (g x)).toHomeomorph
  have hr : MeasurePreserving rot (gaussian l₀) (gaussian l₀) := gaussian_gauge g
  exact ((inspect (m:=G.size) (B:=G.subdivision) v).prod hr).integral_comp
    ((appoint (m:=G.size) (B:=G.subdivision) v).prodMap homeo.measurableEmbedding) F

end ChiralMass.FamilyDynamics
#print axioms ChiralMass.FamilyDynamics.all_family_gauge
