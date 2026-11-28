import ChiralMass.HiggsPolynomial
import ChiralMass.WeylReading
import ChiralMass.PhysicalScale

/-! The unnormalized, fluctuating-Higgs, matrix-Yukawa partition and source
readings on the actual finite chiral tori. Only a single real multiplier is
varied on each row; the scalar hopping and both Yukawa directions share it. -/
set_option autoImplicit false
set_option maxHeartbeats 600000
noncomputable section
namespace ChiralMass.DynamicalYukawa
open YM YM.CF YM.CF.Fock YM.CF.SU YM.CF.Lat YM.Lattice YM.CF.Branch YM.CF.Cube
open YM.CF.Tenant YM.CF.Phase YM.CF.Mir YM.CF.Mir.Trip YM.CF.RP YM.CF.Reflect
open MeasureTheory Complex Filter ChiralMass.HiggsField ChiralMass.HiggsFunctional
open ChiralMass.HiggsIntegrals ChiralMass.PhysicalYukawa ChiralMass.WeylReading
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator BigOperators Topology ComplexOrder
attribute [local instance] YM.CF.opCStarAlgebra

variable {n : Side}
def components (h : HiggsField.Field n) : Site n → SU.Pair.V := fun x => (h x).ofLp
theorem components_cont : Continuous (components (n:=n)) := by
  apply continuous_pi; intro x
  exact (PiLp.continuous_ofLp 2 _).comp (continuous_apply x)

def exponent (q : ℕ × ℕ) := q.1+q.2
def indices (n : Side) := (Finset.range (Fintype.card (Model n)+1)) ×ˢ
    (Finset.range (Fintype.card (Model n)+1))
def coefficient (Yu Yd : Op (Fin 3)) (q : ℕ × ℕ) (h : HiggsField.Field n) : FC (Model n) :=
  (((q.1.factorial : ℂ)*(q.2.factorial : ℂ))⁻¹) •
    ((createInsertion Yu Yd (components h))^q.1 * (removeInsertion Yu Yd (components h))^q.2)

theorem coeff_cont (Yu Yd : Op (Fin 3)) (q : ℕ × ℕ) : Continuous (coefficient (n:=n) Yu Yd q) := by
  have hc := (creation_continuous (N:=n) Yu Yd).comp (components_cont (n:=n))
  have hr := (removal_continuous (N:=n) Yu Yd).comp (components_cont (n:=n))
  exact (continuous_const (y:=(((q.1.factorial:ℂ)*(q.2.factorial:ℂ))⁻¹))).smul
    ((hc.pow q.1).mul (hr.pow q.2))

theorem coeff_scale (Yu Yd : Op (Fin 3)) (q : ℕ × ℕ) (r : ℝ) (h : HiggsField.Field n) :
    coefficient Yu Yd q (r • h) = (r:ℂ)^(exponent q) • coefficient Yu Yd q h := by
  have cmp : components (r • h) = fun x => (r:ℂ) • components h x := by rfl
  simp only [coefficient,cmp,create_rsmul,remove_rsmul,smul_pow,
    Matrix.smul_mul,Matrix.mul_smul,smul_smul,exponent,pow_add]
  congr 1
  ring

def scalarSource (Yu Yd : Op (Fin 3)) (z : ℂ) (h : HiggsField.Field n) :=
  bivariateSource Yu Yd (components h) z z

theorem normal_polynomial (Yu Yd : Op (Fin 3)) :
    scalarSource (n:=n) Yu Yd = sourcePoly (indices n) exponent (coefficient Yu Yd) := by
  funext z h
  rw [scalarSource,bivariateSource_polynomial,sourcePoly,indices,Finset.sum_product]
  apply Finset.sum_congr rfl
  intro j _
  apply Finset.sum_congr rfl
  intro k _
  simp only [coefficient,exponent,pow_add,smul_smul,div_eq_mul_inv]

/-- Gauge links entering the scalar differences are the same two-link
transports used by the matter field. -/
def matterLinks {m B : Side} (x : Pack m B) : Bkg (CSide m B) := Cube.links x.1

theorem matterLinks_measurable {m B : Side} : Measurable (matterLinks (m:=m) (B:=B)) :=
  (Cube.links_cont (N:=CSide m B) (K:=SU.E)).measurable.comp measurable_fst

structure Cut where
  size : Side
  subdivision : Side
  beta : ℝ
  plaquette : ℝ
  regulator : Reg beta plaquette subdivision
  works : regulator.Works
  stage : ℕ
  massCoefficient : ℝ
  quarticCoefficient : ℝ
  quartic_pos : 0 < quarticCoefficient
  hopping : ℝ
  up : Op (Fin 3)
  down : Op (Fin 3)
  up_symmetric : upᵀ=up

abbrev Tests (C : Cut) := Test C.size C.subdivision
def light (C : Cut) (f : Tests C) :=
  releaseL (C.regulator.W C.size) C.plaquette C.beta (C.regulator.time C.stage)
    C.regulator.knob (C.regulator.c C.size) f

def reading (C : Cut) (f : Tests C) (z : ℂ) : ℂ :=
  weighted (wheel C.size C.subdivision) matterLinks (light C f) C.massCoefficient
    C.quarticCoefficient C.hopping (scalarSource C.up C.down) z

theorem reading_entire (C : Cut) (f : Tests C) (hf : Continuous f) :
    Differentiable ℂ (reading C f) := by
  unfold reading
  rw [normal_polynomial]
  exact polynomial_entire _ _ _ matterLinks_measurable
    (fun i j => release_wellRead C.regulator C.works C.stage f hf i j)
    _ _ _ C.quartic_pos _ _ _ (fun j _ => coeff_cont _ _ j)
    (fun j _ r h => coeff_scale _ _ j r h)

def partition (C : Cut) := reading C (emptyF C.size C.subdivision)

theorem partition_zero (C : Cut) : partition C 0 ≠ 0 := by
  have he (h : HiggsField.Field (CSide C.size C.subdivision)) : scalarSource C.up C.down 0 h = 1 := by
    simpa [scalarSource,normalSource] using normalSource_zero C.up C.down (components h)
  unfold partition reading
  rw [weighted_zero _ _ _ _ _ _ _ he]
  exact mul_ne_zero (release_baseline C.regulator C.stage).ne' (by
    exact_mod_cast (scalarZ_pos (l:=CSide C.size C.subdivision)
      C.massCoefficient C.quarticCoefficient C.quartic_pos).ne')

theorem common_physical_cuts {I : Type*} [Countable I] (C : I → Cut)
    (δ : I → ℝ) (hδ : ∀ i,0<δ i) :
    ∃ s : ℝ, 0<s ∧ s<1 ∧ ∀ i, 1<1+δ i*s ∧ 1+δ i*s<1+δ i ∧
      partition (C i) (1+δ i*s : ℝ) ≠ 0 :=
  ChiralMass.CommonParameters.positive_relative_shifts (fun i => partition (C i))
    (fun i => reading_entire (C i) _ continuous_const) (fun i => partition_zero (C i)) δ hδ

end ChiralMass.DynamicalYukawa
#print axioms ChiralMass.DynamicalYukawa.reading_entire
#print axioms ChiralMass.DynamicalYukawa.common_physical_cuts
