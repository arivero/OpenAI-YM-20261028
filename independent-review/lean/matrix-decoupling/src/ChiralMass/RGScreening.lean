import YM.Lattice.Site
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

/-! Plane-wave gauge response of one complex scalar on the actual finite
four-torus. The input is the Fourier trace formula for the log determinant.
The exact subtraction at q=0 does not assume a finite-volume Ward identity
for a constant vector potential (it can change a winding holonomy). -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.RGScreening
open YM YM.Lattice Finset
open scoped BigOperators

variable {N : Side}
def momentum (p : Site N) (a : Axis) := 2*Real.pi*((p a).val:ℝ)/N.val

def propagator (m : ℝ) (p : Site N) : ℝ :=
  (m^2 + ∑ a : Axis, 2*(1-Real.cos (momentum p a)))⁻¹

/-- Shift the first torus momentum by an external lattice Fourier mode. -/
def modeShift (q : Per N) : Equiv.Perm (Site N) :=
  Equiv.addRight (Pi.single (0 : Axis) q)

theorem momentum_transverse (q : Per N) (p : Site N) :
    momentum (modeShift q p) 1 = momentum p 1 := by
  simp [momentum,modeShift]

def curvature (m trT2 : ℝ) (q : Per N) : ℝ :=
  trT2/(Fintype.card (Site N):ℝ)*∑ p : Site N,
    (2*Real.cos (momentum p 1)*propagator m p -
       4*Real.sin (momentum p 1)^2*propagator m p*propagator m (modeShift q p))

/-- A translated finite square, with weights constant along the shift. -/
private theorem shifted_square {I : Type*} [Fintype I] (T : Equiv.Perm I)
    (w f : I → ℝ) (hw : ∀ i, w (T i) = w i) :
    (∑ i, w i*f i^2) - (∑ i, w i*f i*f (T i)) =
      (1/2:ℝ)*∑ i, w i*(f i-f (T i))^2 := by
  have h : (∑ i, w i*f (T i)^2) = ∑ i,w i*f i^2 := by
    calc _ = ∑ i, w (T i)*f (T i)^2 := by simp only [hw]
         _ = _ := Equiv.sum_comp T (fun i => w i*f i^2)
  have e : (∑ i, w i*(f i-f (T i))^2) =
      (∑ i, w i*f i^2) - 2*(∑ i, w i*f i*f (T i)) + (∑ i,w i*f (T i)^2) := by
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl; intro i hi; ring
  rw [e,h]; ring

/-- For nonconstant cosine normalized to mean square 1, `curvature` is its
Fourier trace per site. `curvature ... 0` is the constant background with
mean square 1. Their difference is an exact square on the finite mesh. -/
theorem finite_ward_subtraction (m trT2 : ℝ) (q : Per N) :
    curvature m trT2 q - curvature m trT2 (0:Per N) =
      2*(trT2/(Fintype.card (Site N):ℝ))*∑ p : Site N,
        Real.sin (momentum p 1)^2*(propagator m p-propagator m (modeShift q p))^2 := by
  let w (p : Site N) := Real.sin (momentum p 1)^2
  let f (p : Site N) := propagator m p
  have hw : ∀ p, w (modeShift q p) = w p := fun p => by simp [w,momentum_transverse]
  have h := shifted_square (modeShift q) w f hw
  have hz (p : Site N) : modeShift (0:Per N) p = p := by simp [modeShift]
  unfold curvature
  simp only [hz, Finset.sum_sub_distrib]
  change _*( (∑ p,2*Real.cos (momentum p 1)*f p) - ∑ p,4*w p*f p*f (modeShift q p)) -
    _*((∑ p,2*Real.cos (momentum p 1)*f p) - ∑ p,4*w p*f p*f p) = _
  have he (t : Site N → Site N) :
      (∑ p,4*w p*f p*f (t p)) = 4*∑ p,w p*f p*f (t p) := by
    rw [Finset.mul_sum]; apply Finset.sum_congr rfl; intro i _; ring
  have he₀ : (∑ p,4*w p*f p*f p) = 4*∑ p,w p*f p*f p := he (fun p => p)
  rw [he (modeShift q),he₀]
  have hs : (∑ p,w p*f p*f p) = ∑ p,w p*f p^2 := by
    apply Finset.sum_congr rfl; intro p hp; ring
  rw [hs]
  calc _ = 4*(trT2/(Fintype.card (Site N):ℝ))*
      ((∑ p,w p*f p^2) - ∑ p,w p*f p*f (modeShift q p)) := by ring
       _ = _ := by rw [h]; dsimp [w,f]; ring

theorem finite_curvature_le (m : ℝ) {trT2 : ℝ} (ht : 0 ≤ trT2) (q : Per N) :
    curvature m trT2 (0:Per N) ≤ curvature m trT2 q := by
  rw [← sub_nonneg,finite_ward_subtraction]
  positivity

/-- The four-dimensional sphere moment 1/24 and area 2π² give this
normalization with the chosen Fourier measure and the integral prefactor 8. -/
theorem four_dimensional_factor :
    8 * (1/24:ℝ) * (2*Real.pi^2)/(2*Real.pi)^4 = 1/(24*Real.pi^2) := by
  field_simp [Real.pi_ne_zero]; ring

/-- Intensive second-moment estimate from the radial dilation identity in
four dimensions for a complex fundamental of SU(5). -/
def momentBound (u lam : ℝ) := (-u+Real.sqrt (u^2+40*lam))/(4*lam)

theorem virial_bound {u lam s : ℝ} (hl : 0<lam)
    (h : 2*u*s+4*lam*s^2 ≤ 10) : s ≤ momentBound u lam := by
  have hs : (4*lam*s+u)^2 ≤ u^2+40*lam := by
    nlinarith only [mul_le_mul_of_nonneg_left h (by positivity : 0 ≤ 4*lam)]
  have hroot := Real.le_sqrt_of_sq_le hs
  apply (le_div_iff₀ (by positivity : 0<4*lam)).mpr
  linarith

/-- The coefficient obtained by isolating a single four-step loop remains
strictly positive at any fixed stable scalar couplings and positive hopping. -/
theorem quartic_plaquette_factor {k trT2 mu2 : ℝ} (u lam : ℝ)
    (hk : 0<k) (ht : 0<trT2) (hm : 0<mu2) :
    0 < 2*k^4*trT2*(mu2/5)^4*Real.exp (-64*k*momentBound u lam) := by positivity

end ChiralMass.RGScreening
#print axioms ChiralMass.RGScreening.finite_ward_subtraction
#print axioms ChiralMass.RGScreening.finite_curvature_le
#print axioms ChiralMass.RGScreening.four_dimensional_factor
#print axioms ChiralMass.RGScreening.virial_bound
#print axioms ChiralMass.RGScreening.quartic_plaquette_factor
