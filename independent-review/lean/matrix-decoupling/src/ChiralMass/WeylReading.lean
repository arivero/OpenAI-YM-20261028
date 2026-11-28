import YM.CF.Reflect.Park
import YM.CF.Gloss.Year
import ChiralMass.HiggsField

/-! Matrix-unit readings of the two released finite chiral integrals. The
admissibility mask, reference bra, transfer, and phase remain those of the
release for each original test. -/
set_option autoImplicit false
set_option maxHeartbeats 400000
noncomputable section
namespace ChiralMass.WeylReading
open YM YM.CF YM.CF.Fock YM.CF.SU YM.CF.Lat YM.Lattice YM.CF.Branch YM.CF.Cube
open YM.CF.Tenant YM.CF.Phase YM.CF.Mir YM.CF.Mir.Trip YM.CF.RP YM.CF.Reflect
open MeasureTheory Complex YM.CF.Gloss
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator InnerProductSpace BigOperators Topology ComplexOrder
attribute [local instance] YM.CF.opCStarAlgebra
variable {m B : Side} {c : Part m B}

def atPoint {n : Type*} [Fintype n] [LinearOrder n] (w : ℂ) (bra ket : Wave n) (f A : FC n) :
    FC n →ₗ[ℂ] ℂ where
  toFun M := w * inner ℂ bra (acts (f*M*A) ket)
  map_add' P Q := by
    rw [Matrix.mul_add,Matrix.add_mul,act_add,inner_add_right,mul_add]
  map_smul' z M := by
    rw [Matrix.mul_smul,Matrix.smul_mul,act_smul,inner_smul_right]
    change _ = z * _
    ring

def releaseL (W : Scroll m B c) (e β τ k : ℝ) (l : Foot m B) (f : Test m B)
    (x : Pack m B) : Glass m B →ₗ[ℂ] ℂ := by
  classical
  exact if x∈TallyR m B e β then
    atPoint ((net m B β x:ℂ) * Complex.exp (-(k:ℂ)*cabin W x)) (linearB (CSide m B))
      (pairWave (pair m B x.1 x.2)) (f x) (quant (n:=Xmind m B) (grow (wiel m B l x.1) τ))
    else 0

theorem releaseL_apply (W : Scroll m B c) (e β τ k : ℝ) (l : Foot m B) (f : Test m B)
    (x : Pack m B) (M : Glass m B) :
    releaseL W e β τ k l f x M = ratioR W e β τ k l (fun y => f y*M) x := by
  classical
  by_cases h : x∈TallyR m B e β
  · simp only [releaseL,if_pos h,ratioR,Set.indicator_of_mem h,amplitude,atPoint,LinearMap.coe_mk,AddHom.coe_mk]
  · simp [releaseL,ratioR,h]

/-- Every matrix-unit probe has an integrable original signed amplitude. -/
theorem release_wellRead {β e : ℝ} (Y : Reg β e B) (hw : Y.Works) (k : ℕ)
    (f : Test m B) (hf : Continuous f) (i j : Finset (Xmind m B)) :
    Integrable (fun x => releaseL (Y.W m) e β (Y.time k) Y.knob (Y.c m) f x (Matrix.single i j 1))
      (wheel m B) := by
  simp only [releaseL_apply]
  exact hw.integrates m k _ (hf.mul continuous_const)

theorem release_baseline {β e : ℝ} (Y : Reg β e B) (k : ℕ) :
    0 < ∫ x, releaseL (Y.W m) e β (Y.time k) Y.knob (Y.c m) (emptyF m B) x 1 ∂wheel m B := by
  simpa only [releaseL_apply,Matrix.mul_one,rawE] using Y.Z m k

open YM.CF.RP.Str in
def lateL (W : Scroll m B c) (e β τ k : ℝ) (l : Foot m B) (f : Test m B)
    (x : Pack m B) : Glass m B →ₗ[ℂ] ℂ := by
  classical
  exact if x∈TallyR m B e β then
    atPoint ((net m B β x:ℂ)*Complex.exp (-(k:ℂ)*cabinQ W x)) (linearB (CSide m B))
      (pairWave (pair m B x.1 x.2)) (f x) (quant (n:=Xmind m B) (grow (wiel m B l x.1) τ))
    else 0

open YM.CF.RP.Str in
theorem lateL_apply (W : Scroll m B c) (e β τ k : ℝ) (l : Foot m B) (f : Test m B)
    (x : Pack m B) (M : Glass m B) :
    lateL W e β τ k l f x M = ratioRF W e β τ k l (fun y => f y*M) x := by
  classical
  by_cases h : x∈TallyR m B e β
  · simp only [lateL,if_pos h,ratioRF,Set.indicator_of_mem h,amplitudeF,atPoint,LinearMap.coe_mk,AddHom.coe_mk]
  · simp [lateL,ratioRF,h]

end ChiralMass.WeylReading
#print axioms ChiralMass.WeylReading.release_wellRead
#print axioms ChiralMass.WeylReading.release_baseline
#print axioms ChiralMass.WeylReading.lateL_apply
