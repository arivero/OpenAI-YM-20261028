import ChiralMass.DynamicalYukawa
import ChiralMass.HiggsGauge
import ChiralMass.PhysicalCov

/-! Gauge invariance after integrating a fluctuating scalar against the
original signed chiral reading. The scalar partition is part of the gauge
weight, including at zero Yukawa coupling and nonzero hopping. -/
set_option autoImplicit false
set_option maxHeartbeats 650000
noncomputable section
namespace ChiralMass.DynamicalYukawa
open YM YM.CF YM.CF.Fock YM.CF.SU YM.CF.Lat YM.Lattice YM.CF.Branch YM.CF.Cube
open YM.CF.Tenant YM.CF.Phase YM.CF.Mir YM.CF.Mir.Trip YM.CF.RP YM.CF.Reflect
open MeasureTheory Complex Filter ChiralMass.HiggsField ChiralMass.HiggsFunctional ChiralMass.HiggsLaplace
open ChiralMass.HiggsIntegrals ChiralMass.PhysicalYukawa ChiralMass.WeylReading
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator BigOperators Topology ComplexOrder
attribute [local instance] YM.CF.opCStarAlgebra

abbrev Scalar (C : Cut) := HiggsField.Field (CSide C.size C.subdivision)
def spinWeight (C : Cut) (t : ℝ) (h : Scalar C) (x : Pack C.size C.subdivision) : ℂ :=
  Complex.exp (-(potential C.massCoefficient C.quarticCoefficient h:ℂ) -
    (t:ℂ)*((C.hopping*kinetic (matterLinks x) h:ℝ):ℂ))
def fiberTest (C : Cut) (f : Tests C) (t : ℝ) (h : Scalar C) : Tests C :=
  fun x => spinWeight C t h x • (f x * normalSource C.up C.down (components h) t)

private theorem pointwise {m B : Side} {c : Part m B} (W : Scroll m B c) (e β τ k : ℝ)
    (l : Foot m B) (f g : Test m B) (x : Pack m B) (h : f x = g x) :
    ratioR W e β τ k l f x = ratioR W e β τ k l g x := by
  classical
  by_cases hx : x∈TallyR m B e β
  · simp only [ratioR,Set.indicator_of_mem hx,amplitude,h]
  · simp [ratioR,hx]

theorem iterated (C : Cut) (f : Tests C) (hf : Continuous f) (t : ℝ) :
    reading C f t = ∫ h : Scalar C, rawE (C.regulator.W C.size) C.plaquette C.beta
      (C.regulator.time C.stage) C.regulator.knob (C.regulator.c C.size) (fiberTest C f t h)
      ∂gaussian (CSide C.size C.subdivision) := by
  let R := C.regulator
  let B := C.subdivision
  let m := C.size
  let n := CSide m B
  have hi := polynomial_integrable (wheel m B) matterLinks (light C f) matterLinks_measurable
    (fun i j => release_wellRead R C.works C.stage f hf i j)
    C.massCoefficient C.quarticCoefficient C.hopping C.quartic_pos (indices n) exponent
    (coefficient C.up C.down) (fun j _ => coeff_cont _ _ j) (fun j _ => coeff_scale _ _ j) (t:ℂ)
  rw [← normal_polynomial] at hi
  unfold reading weighted
  rw [integral_prod_symm _ hi]
  apply integral_congr_ae
  filter_upwards with h
  unfold rawE
  apply integral_congr_ae
  filter_upwards with x
  let M := normalSource C.up C.down (components h) (t:ℂ)
  let w := spinWeight C t h x
  have he : scalarSource C.up C.down (t:ℂ) h = M := (real_source ..).symm
  change light C f x (scalarSource C.up C.down (t:ℂ) h) * w = _
  rw [he,mul_comm,← smul_eq_mul,← map_smul,light,releaseL_apply]
  apply pointwise
  change f x * (w • M) = w • (f x*M)
  exact Matrix.mul_smul ..

def transform (C : Cut) (v : Geometry (CSide C.size C.subdivision)) (h : Scalar C) : Scalar C :=
  fun x => turn (v (node x)) (h x)

private theorem factor_gauge (C : Cut) (t : ℝ) (v : Geometry (CSide C.size C.subdivision))
    (h : Scalar C) (x : Pack C.size C.subdivision) :
    spinWeight C t (transform C v h) (nextG v x) = spinWeight C t h x := by
  let g := v ∘ node (N:=CSide C.size C.subdivision)
  have hp := radius_gauge g h
  have link : matterLinks (nextG v x) = Lattice.gauge g (matterLinks x) := links_g x.1 v
  unfold spinWeight potential
  rw [link]
  change Complex.exp (-((C.massCoefficient * normSum (fun x => turn (g x) (h x)) +
    C.quarticCoefficient * quartic (fun x => turn (g x) (h x)) : ℝ):ℂ) - _ * _) = _
  rw [hp.1,hp.2]
  exact congrArg (fun E : ℝ => Complex.exp (-(potential C.massCoefficient C.quarticCoefficient h:ℂ)
    - (t:ℂ)*((C.hopping*E:ℝ):ℂ))) (kinetic_gauge g (matterLinks x) h)

theorem fiber_gauge (C : Cut) (f : Tests C) (t : ℝ) (v : Geometry (CSide C.size C.subdivision))
    (h : Scalar C) : fiberTest C (rideG C.size C.subdivision v f) t h =
      rideG C.size C.subdivision v (fiberTest C f t (transform C v h)) := by
  funext x
  let Q := colorW (m:=C.size) (B:=C.subdivision) v
  have hs : normalSource C.up C.down (components (transform C v h)) t =
      twist Q (normalSource C.up C.down (components h) t) :=
    (normalSource_cov C.up C.down (components h) (v ∘ node) t).symm
  have sm (w : ℂ) (A) : twist (star Q) (w • A) = w • twist (star Q) A := by
    simp [twist_formula]
  unfold fiberTest rideG
  change _ = twist (star Q) (_ • _)
  rw [factor_gauge,sm,map_mul,hs,twist_inv]

theorem gauge_reading (C : Cut) (f : Tests C) (hf : Continuous f) (t : ℝ)
    (v : Geometry (CSide C.size C.subdivision)) :
    reading C (rideG C.size C.subdivision v f) t = reading C f t := by
  have hc : Continuous (rideG C.size C.subdivision v f) := by
    unfold rideG
    simp only [twist_formula]
    exact (continuous_const.mul (hf.comp (cruise v))).mul continuous_const
  rw [iterated C _ hc,iterated C f hf]
  let G := transform C v
  let F (h : Scalar C) := rawE (C.regulator.W C.size) C.plaquette C.beta
    (C.regulator.time C.stage) C.regulator.knob (C.regulator.c C.size) (fiberTest C f t h)
  have modif (h : Scalar C) : rawE (C.regulator.W C.size) C.plaquette C.beta
      (C.regulator.time C.stage) C.regulator.knob (C.regulator.c C.size)
      (fiberTest C (rideG C.size C.subdivision v f) t h) = F (G h) := by
    rw [fiber_gauge]
    have hG := C.works.gauge C.size C.stage v (fiberTest C f t (G h))
    exact (div_left_inj' (C.regulator.Z C.size C.stage).ne').mp hG
  simp only [modif]
  let homeo : Scalar C ≃ₜ Scalar C := Homeomorph.piCongrRight fun x => (realTurn (v (node x))).toHomeomorph
  exact (gaussian_gauge (v ∘ node (N:=CSide C.size C.subdivision))).integral_comp
    homeo.measurableEmbedding F

end ChiralMass.DynamicalYukawa
#print axioms ChiralMass.DynamicalYukawa.iterated
#print axioms ChiralMass.DynamicalYukawa.gauge_reading
