import YM.Massive.Finite.Core
open MeasureTheory YM Lattice Wilson YM.Massive YM.QCD YM.QCD.Lat YM.QCD.Grass Matrix
open scoped Kronecker BigOperators
noncomputable section
namespace MatrixModel.Grassmann
variable {n : Side} {F : ℕ}

def massKernel (R : Regulator n F) (U : Grid n) (M : Matrix (Flavor F) (Flavor F) ℂ) : Matrix (Modes n F) (Modes n F) ℂ :=
  bareD R.t U 0 ⊗ₖ (1 : Matrix (Flavor F) (Flavor F) ℂ) + (1 : Matrix (Row n) (Row n) ℂ) ⊗ₖ M

def masses (R : Regulator n F) : Matrix (Flavor F) (Flavor F) ℂ := Matrix.diagonal (fun f => (R.m f : ℂ))

theorem diagonal_kernel (R : Regulator n F) (U : Grid n) : massKernel R U (masses R) = R.D U := by
  ext ⟨a,f⟩ ⟨b,g⟩
  by_cases h : f = g
  · subst g
    simp [massKernel, masses, Regulator.D, Matrix.kroneckerMap_apply, Matrix.blockDiagonal_apply, bareD, Matrix.one_apply, add_comm]
  · simp [massKernel, masses, Regulator.D, Matrix.kroneckerMap_apply, Matrix.blockDiagonal_apply, Matrix.one_apply, h]

def liftFlavor (V : Matrix (Flavor F) (Flavor F) ℂ) : Matrix (Modes n F) (Modes n F) ℂ :=
  (1 : Matrix (Row n) (Row n) ℂ) ⊗ₖ V

theorem lift_mul (V T : Matrix (Flavor F) (Flavor F) ℂ) :
    liftFlavor (n := n) (V * T) = liftFlavor V * liftFlavor T := by
  simp [liftFlavor, ← Matrix.mul_kronecker_mul]

theorem lift_star (V : Matrix (Flavor F) (Flavor F) ℂ) :
    liftFlavor (n := n) (star V) = star (liftFlavor V) := by
  simp [liftFlavor, Matrix.star_eq_conjTranspose, Matrix.conjTranspose_kronecker]

theorem lift_unitary (V : Matrix (Flavor F) (Flavor F) ℂ) (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) :
    liftFlavor (n := n) V ∈ Matrix.unitaryGroup (Modes n F) ℂ := by
  rw [Matrix.mem_unitaryGroup_iff] at hV ⊢
  rw [← lift_star, ← lift_mul, hV]
  simp [liftFlavor]

theorem kernel_rotate (R : Regulator n F) (U : Grid n) (M V : Matrix (Flavor F) (Flavor F) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) :
    massKernel R U (V * M * star V) = liftFlavor V * massKernel R U M * star (liftFlavor V) := by
  rw [← lift_star]
  have hv := Matrix.mem_unitaryGroup_iff.mp hV
  simp only [massKernel, liftFlavor, Matrix.mul_add, Matrix.add_mul, ← Matrix.mul_kronecker_mul, Matrix.one_mul, Matrix.mul_one, hv]

theorem rotate_regulator (R : Regulator n F) (U : Grid n) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) :
    massKernel R U (V * masses R * star V) = liftFlavor V * R.D U * star (liftFlavor V) := by
  rw [kernel_rotate R U (masses R) V hV, diagonal_kernel]

def transport (V : Matrix (Flavor F) (Flavor F) ℂ) :=
  Grass.adapter (star (liftFlavor (n := n) V)) (liftFlavor V).transpose

theorem transport_volume (V : Matrix (Flavor F) (Flavor F) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) (x : Fields n F) :
    ber _ (transport V x) = ber _ x := by
  rw [transport, Grass.volume_map, Matrix.det_transpose, ← Matrix.det_mul,
    (lift_unitary (n := n) V hV).1, Matrix.det_one, one_mul]

theorem transport_gauss (R : Regulator n F) (U : Grid n) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) :
    transport V (gauss (R.D U)) = gauss (massKernel R U (V * masses R * star V)) := by
  rw [transport, Grass.gauss_map, Matrix.transpose_transpose, rotate_regulator R U V hV, Matrix.mul_assoc]

theorem integrand_transport (R : Regulator n F) (U : Grid n) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) (x : Fields n F) :
    ber _ ((YM.Wilson.bare R.β U : ℂ) • (gauss (massKernel R U (V * masses R * star V)) * transport V x)) =
    ber _ ((R.density U) * x) := by
  rw [Regulator.density_apply, smul_mul_assoc, map_smul, map_smul]
  congr 1
  rw [← transport_gauss R U V hV, ← map_mul, transport_volume V hV]

def mixedRaw (R : Regulator n F) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (x : Grid n → Fields n F) : ℂ :=
  ∫ U, ber _ ((YM.Wilson.bare R.β U : ℂ) • (gauss (massKernel R U (V * masses R * star V)) * transport V (x U))) ∂(prior su n)

theorem mixedRaw_eq (R : Regulator n F) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) (x : Grid n → Fields n F) :
    mixedRaw R V x = ∫ U, ber _ (R.density U * x U) ∂(prior su n) := by
  unfold mixedRaw
  apply integral_congr_ae
  exact Filter.Eventually.of_forall fun U => integrand_transport R U V hV (x U)

theorem mixed_average_eq (R : Regulator n F) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) (x : Insertion n F) :
    mixedRaw R V x / mixedRaw R V (fun _ => 1) = R.average x := by
  rw [mixedRaw_eq R V hV, mixedRaw_eq R V hV]
  change R.raw x / R.Z = R.Z⁻¹ * R.raw x
  exact div_eq_inv_mul _ _

#print axioms mixed_average_eq
#print axioms integrand_transport
#print axioms rotate_regulator
#print axioms diagonal_kernel
end MatrixModel.Grassmann
