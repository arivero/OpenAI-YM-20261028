import YM.Massive.Finite.Core
import HeavyQuark.Weight
open Filter MeasureTheory YM Lattice Wilson YM.Massive YM.QCD YM.QCD.Lat YM.QCD.Grass
open scoped BigOperators Topology
noncomputable section
namespace MatrixModel.Spectators
variable {n : Side} {k : ℕ}

def lightIntegrand (R : Regulator n 6) (x : Insertion n 6) (U : Grid n) : ℂ :=
  ber _ ((R.density * x) U)

theorem light_continuous (R : Regulator n 6) (x : Insertion n 6) : Continuous (lightIntegrand R x) := by
  exact continuous_ber.comp (R.density * x).continuous

def heavyA (R : Regulator n 6) (U : Grid n) := bareD R.t U 0

theorem heavyA_continuous (R : Regulator n 6) : Continuous (heavyA R) := by
  exact YM.QCD.Lat.continuous_bareD R.t 0

def spectatorWeight (R : Regulator n 6) (z : Fin (2*k) → ℂ) (U : Grid n) : ℂ :=
  HeavyQuark.weight (heavyA R) z U

def spectatorRaw (R : Regulator n 6) (x : Insertion n 6) (z : Fin (2*k) → ℂ) : ℂ :=
  ∫ U, spectatorWeight R z U * lightIntegrand R x U ∂prior su n

theorem raw_limit (R : Regulator n 6) (x : Insertion n 6)
    (z : ℕ → (Fin (2*k) → ℂ)) (hz : Tendsto z atTop (𝓝 0)) :
    Tendsto (fun j => spectatorRaw R x (z j)) atTop (𝓝 (R.raw x)) := by
  simpa [spectatorRaw, spectatorWeight, lightIntegrand, Regulator.raw, joint] using
    (HeavyQuark.weighted_integral_limit (prior su n) (heavyA R) (heavyA_continuous R)
      (lightIntegrand R x) (light_continuous R x) z hz)

theorem normalized_limit (R : Regulator n 6) (hZ : R.Z ≠ 0) (x : Insertion n 6)
    (z : ℕ → (Fin (2*k) → ℂ)) (hz : Tendsto z atTop (𝓝 0)) :
    (∀ᶠ j in atTop, spectatorRaw R 1 (z j) ≠ 0) ∧
    Tendsto (fun j => spectatorRaw R x (z j) / spectatorRaw R 1 (z j))
      atTop (𝓝 (R.average x)) := by
  have hn := raw_limit R x z hz
  have hd : Tendsto (fun j => spectatorRaw R 1 (z j)) atTop (𝓝 R.Z) := raw_limit R 1 z hz
  refine ⟨hd.eventually_ne hZ, ?_⟩
  have h := hn.div hd hZ
  change Tendsto (fun j => spectatorRaw R x (z j) / spectatorRaw R 1 (z j)) atTop (𝓝 (R.raw x / R.Z)) at h
  have he : R.raw x / R.Z = R.average x := by
    change R.raw x / R.Z = R.Z⁻¹ * R.raw x
    exact div_eq_inv_mul _ _
  rw [← he]
  exact h

theorem actual_heavy_kernel (R : Regulator n 6) (U : Grid n) (m : ℝ) (hm : m ≠ 0) :
    bareD R.t U m = (m : ℂ) • (1 + ((m : ℂ)⁻¹) • heavyA R U) := by
  have hc : (m : ℂ) ≠ 0 := by exact_mod_cast hm
  unfold heavyA bareD
  simp [smul_add, smul_smul, hc]

theorem actual_heavy_det (R : Regulator n 6) (U : Grid n) (m : ℝ) (hm : m ≠ 0) :
    (bareD R.t U m).det = (m : ℂ) ^ Fintype.card (Row n) *
      (1 + ((m : ℂ)⁻¹) • heavyA R U).det := by
  rw [actual_heavy_kernel R U m hm, Matrix.det_smul]

def actualRaw (R : Regulator n 6) (x : Insertion n 6) (m : Fin (2*k) → ℝ) : ℂ :=
  ∫ U, (∏ f, (bareD R.t U (m f)).det) * lightIntegrand R x U ∂prior su n

def heavyScalar (m : Fin (2*k) → ℝ) : ℂ := ∏ f, (m f : ℂ) ^ Fintype.card (Row n)

theorem actualRaw_factor (R : Regulator n 6) (x : Insertion n 6)
    (m : Fin (2*k) → ℝ) (hm : ∀ f, m f ≠ 0) :
    actualRaw R x m = heavyScalar (n := n) m * spectatorRaw R x (fun f => (m f : ℂ)⁻¹) := by
  unfold actualRaw spectatorRaw spectatorWeight HeavyQuark.weight heavyScalar
  simp_rw [actual_heavy_det R _ _ (hm _), Finset.prod_mul_distrib, mul_assoc]
  exact integral_const_mul _ _

theorem actual_normalized_limit (R : Regulator n 6) (hZ : R.Z ≠ 0) (x : Insertion n 6)
    (m : ℕ → Fin (2*k) → ℝ) (hm : ∀ j f, m j f ≠ 0)
    (hz : Tendsto (fun j f => (m j f : ℂ)⁻¹) atTop (𝓝 0)) :
    (∀ᶠ j in atTop, actualRaw R 1 (m j) ≠ 0) ∧
    Tendsto (fun j => actualRaw R x (m j) / actualRaw R 1 (m j)) atTop (𝓝 (R.average x)) := by
  have hs (j : ℕ) : heavyScalar (n := n) (m j) ≠ 0 := by
    unfold heavyScalar
    apply Finset.prod_ne_zero_iff.mpr
    intro f hf
    exact pow_ne_zero _ (by exact_mod_cast hm j f)
  have h := normalized_limit R hZ x (fun j f => (m j f : ℂ)⁻¹) hz
  constructor
  · filter_upwards [h.1] with j hj
    rw [actualRaw_factor R 1 (m j) (hm j)]
    exact mul_ne_zero (hs j) hj
  · have he (j : ℕ) : actualRaw R x (m j) / actualRaw R 1 (m j) =
        spectatorRaw R x (fun f => (m j f : ℂ)⁻¹) / spectatorRaw R 1 (fun f => (m j f : ℂ)⁻¹) := by
      rw [actualRaw_factor R x (m j) (hm j), actualRaw_factor R 1 (m j) (hm j)]
      exact mul_div_mul_left _ _ (hs j)
    simpa only [he] using h.2

#print axioms actual_normalized_limit
#print axioms actual_heavy_det
#print axioms normalized_limit
end MatrixModel.Spectators
