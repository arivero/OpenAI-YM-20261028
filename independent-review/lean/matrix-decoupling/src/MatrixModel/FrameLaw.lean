import MatrixModel.Grassmann
import ChiralMass.Stiffness

/-! Dressed colored observables of the two-frame Higgs theory at infinite
stiffness. The Wilson weight is computed on the actual five-color links. -/
set_option autoImplicit false
noncomputable section
namespace MatrixModel.FrameLaw
open YM YM.QCD YM.QCD.Lat YM.QCD.Grass YM.Massive YM.Lattice YM.Wilson
open HeavyQuark.Frames MeasureTheory ChiralMass.Stiffness
open scoped Topology BigOperators ChiralMass.Stiffness

def asSU3 : su.El →* SU3 where
  toFun u := ⟨su.mat u, Matrix.mem_specialUnitaryGroup_iff.mpr ⟨u.1.2,u.2⟩⟩
  map_one' := Subtype.ext su.mat_one
  map_mul' u v := Subtype.ext (su.mat_mul u v)

def asFive : su.El →* SU5 := suEmbed.comp asSU3

theorem travel_map {G J R : Type*} [Group G] [Group J] [AddCommGroup R] [One R]
    (f : G →* J) (u : Links R G) (x : Four R) (w : Walk) :
    travel (fun e => f (u e)) x w = f (travel u x w) := by
  induction w generalizing x with
  | nil => simp [travel]
  | cons d w ih =>
    simp only [travel,ih,map_mul]
    congr 1
    unfold Step.read
    split <;> simp

variable {n : Side} {k : ℕ}
abbrev FrameField (n : Side) := Site n → SU5
abbrev FiveLinks (n : Side) := Links (Per n) SU5

def framedLinks (g : FrameField n) (u : Grid n) : FiveLinks n :=
  gauge g (fun e => asFive (u e))

def bareFive (β : ℝ) (A : FiveLinks n) : ℝ :=
  Real.exp (-β * ∑ p : Face (Per n), normalized5 (faceValue A p).1)

theorem face_scale (g : FrameField n) (u : Grid n) (p : Face (Per n)) :
    normalized5 (faceValue (framedLinks g u) p).1 =
      (3/5 : ℝ) * su.price (faceValue u p) := by
  rw [framedLinks, face_gauge, faceValue, travel_map]
  apply action_scale
  exact congrArg Subtype.val (inv_mul_cancel (g p.1))

theorem wilson_weight (β : ℝ) (g : FrameField n) (u : Grid n) :
    bareFive (5*β/3) (framedLinks g u) = bare β u := by
  simp only [bareFive, bare, energy, face_scale, ← Finset.mul_sum]
  congr 1
  ring

/-- Integrate the compact site frames with normalized Haar measure and the
residual color links with precisely the prior of the released Wilson theory. -/
def framedRaw (R : Regulator n k) (V : Matrix (Flavor k) (Flavor k) ℂ)
    (x : Grid n → YM.QCD.Lat.Fields n k) : ℂ :=
  ∫ g : FrameField n, ∫ u : Grid n, ber _ (
    (bareFive (5*R.β/3) (framedLinks g u) : ℂ) •
    (gauss (Grassmann.massKernel R u (V * Grassmann.masses R * star V)) *
      Grassmann.transport V (x u))) ∂(prior su n) ∂(probabilityHaar (FrameField n))

theorem framedRaw_eq (R : Regulator n k) (V : Matrix (Flavor k) (Flavor k) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor k) ℂ) (x : Grid n → YM.QCD.Lat.Fields n k) :
    framedRaw R V x = ∫ u, ber _ (R.density u * x u) ∂(prior su n) := by
  simp only [framedRaw, wilson_weight, Grassmann.integrand_transport R _ V hV]
  simp

theorem framed_average (R : Regulator n k) (V : Matrix (Flavor k) (Flavor k) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor k) ℂ) (x : Insertion n k) :
    framedRaw R V x / framedRaw R V (fun _ => 1) = R.average x := by
  rw [framedRaw_eq R V hV, framedRaw_eq R V hV]
  change R.raw x / R.Z = R.Z⁻¹ * R.raw x
  exact div_eq_inv_mul _ _

theorem framed_partition (R : Regulator n k) (V : Matrix (Flavor k) (Flavor k) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor k) ℂ) :
    framedRaw R V (fun _ => 1) = R.Z := by
  rw [framedRaw_eq R V hV]
  rfl

end MatrixModel.FrameLaw
#print axioms MatrixModel.FrameLaw.wilson_weight
#print axioms MatrixModel.FrameLaw.framed_average
