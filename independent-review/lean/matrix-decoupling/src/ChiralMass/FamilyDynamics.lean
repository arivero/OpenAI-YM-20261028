import ChiralMass.FamilyLight
import ChiralMass.FamilyYukawa
import ChiralMass.NormalPolynomial
import ChiralMass.DynamicalYukawa

/-! Normalized finite, physical Yukawa regulators at arbitrary generation
counts. Target flavor matrices, their orientation, and tolerances can all
vary from one cutoff to the next. -/
set_option autoImplicit false
set_option maxHeartbeats 650000
noncomputable section
namespace ChiralMass.FamilyDynamics
open YM YM.CF YM.Lattice YM.CF.SU YM.CF.Lat YM.CF.Fock YM.CF.Cube YM.CF.RP MeasureTheory
open ChiralMass.GenerationLift ChiralMass.HiggsField ChiralMass.HiggsIntegrals
open ChiralMass.HiggsFunctional ChiralMass.FamilyLight
open scoped Topology Matrix Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

structure Couplings (n : ℕ) where
  Yu : Op (Fin n)
  Yd : Op (Fin n)
  symmetric : Yuᵀ=Yu
  mass : ℝ
  lam : ℝ
  stable : 0<lam
  hopping : ℝ

variable {n : ℕ} [NeZero n]
def source (p : Couplings n) (G : GeometryRow) (z : ℂ)
    (h : HiggsField.Field (CSide G.size G.subdivision)) :=
  FamilyYukawa.bivariateSource p.Yu p.Yd (DynamicalYukawa.components h) z z

def reading (p : Couplings n) (G : GeometryRow) (τ a : ℝ) (f : TestN n G) (z : ℂ) :=
  weighted (wheel G.size G.subdivision) DynamicalYukawa.matterLinks (linear n G τ a f)
    p.mass p.lam p.hopping (source p G) z

def Z (p : Couplings n) (G : GeometryRow) (τ a : ℝ) := reading p G τ a (fun _ => 1)

theorem entire (p : Couplings n) (G : GeometryRow) (τ a : ℝ) (f : TestN n G) (hf : Continuous f) :
    Differentiable ℂ (reading p G τ a f) := by
  let l := CSide G.size G.subdivision
  let A (h : HiggsField.Field l) := FamilyYukawa.createInsertion p.Yu p.Yd (DynamicalYukawa.components h)
  let D (h : HiggsField.Field l) := FamilyYukawa.removeInsertion p.Yu p.Yd (DynamicalYukawa.components h)
  have ca : Continuous A := (FamilyYukawa.creation_continuous (l:=l) p.Yu p.Yd).comp
    (DynamicalYukawa.components_cont (n:=l))
  have cd : Continuous D := (FamilyYukawa.removal_continuous (l:=l) p.Yu p.Yd).comp
    (DynamicalYukawa.components_cont (n:=l))
  apply NormalPolynomial.entire A D (wheel G.size G.subdivision) DynamicalYukawa.matterLinks
    (linear n G τ a f) DynamicalYukawa.matterLinks_measurable
      (test_integrable n G τ a f hf) p.mass p.lam p.hopping p.stable ca cd
  · intro r h
    exact FamilyYukawa.create_rsmul p.Yu p.Yd (DynamicalYukawa.components h) r
  · intro r h
    exact FamilyYukawa.remove_rsmul p.Yu p.Yd (DynamicalYukawa.components h) r

theorem zero (p : Couplings n) (G : GeometryRow) (τ a : ℝ) :
    Z p G τ a 0 = raw n G τ a * (scalarZ (CSide G.size G.subdivision) p.mass p.lam:ℂ) := by
  unfold Z reading
  have hS (h : HiggsField.Field (CSide G.size G.subdivision)) : source p G 0 h = 1 :=
    NormalPolynomial.at_zero (fun h => FamilyYukawa.createInsertion p.Yu p.Yd (DynamicalYukawa.components h))
      (fun h => FamilyYukawa.removeInsertion p.Yu p.Yd (DynamicalYukawa.components h)) h
  rw [weighted_zero _ _ _ _ _ _ _ hS,unit]

/-- Each row has actual interacting gauge and auxiliary geometry, a finite
transfer time, an independently integrated unbounded fundamental scalar, and
the full upper/lower Weyl source. Three shared offsets suffice, even if
the tolerances tend arbitrarily fast to zero. -/
theorem all_families {I : Type*} [Countable I] (N : I → ℕ) [∀ i, NeZero (N i)]
    (sizes : I → Side) (width : I → ℕ) (β τ a δ : I → ℝ) (hp : ∀ i,0<δ i)
    (p : ∀ i, Couplings (N i)) :
    ∃ G : I → GeometryRow, (∀ i, (G i).size = sizes i ∧ width i ≤ (G i).subdivision.val ∧ (G i).beta = β i) ∧
    ∃ s t r : ℝ, 0<s ∧ s<1 ∧ 0<t ∧ t<1 ∧ 0<r ∧ r<1 ∧ ∀ i,
      Z (p i) (G i) (τ i+δ i*t) (a i+δ i*s) ((1+δ i*r:ℝ):ℂ) ≠ 0 := by
  choose G hG using fun i => geometry_exists (sizes i) (width i) (β i)
  obtain ⟨s,t,hs0,hs1,ht0,ht1,rawNZ⟩ := common_light N G τ a δ hp
  let pZ (i : I) := Z (p i) (G i) (τ i+δ i*t) (a i+δ i*s)
  have origin (i) : pZ i 0 ≠ 0 := by
    dsimp only [pZ]
    rw [zero]
    exact mul_ne_zero (rawNZ i) (by
      exact_mod_cast (scalarZ_pos (l:=CSide (G i).size (G i).subdivision)
        (p i).mass (p i).lam (p i).stable).ne')
  obtain ⟨r,hr0,hr1,h⟩ := CommonParameters.positive_relative_shifts pZ
    (fun i => entire (p i) (G i) _ _ _ continuous_const) origin δ hp
  exact ⟨G,hG,s,t,r,hs0,hs1,ht0,ht1,hr0,hr1,fun i => (h i).2.2⟩

end ChiralMass.FamilyDynamics
#print axioms ChiralMass.FamilyDynamics.entire
#print axioms ChiralMass.FamilyDynamics.zero
#print axioms ChiralMass.FamilyDynamics.all_families
