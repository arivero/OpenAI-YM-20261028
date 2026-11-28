import ChiralMass.FamilyDynamics
import ChiralMass.PressureSelection

/-! The finite-volume pressure argument for the physical source at every
positive generation count. For varying N the explicit cost counts N times
the number of fine matter sites. -/
set_option autoImplicit false
set_option maxHeartbeats 650000
noncomputable section
namespace ChiralMass.FamilyDynamics
open YM YM.CF YM.CF.Lat YM.CF.Fock YM.Lattice YM.CF.Cube YM.CF.RP Polynomial MeasureTheory
open ChiralMass.GenerationLift ChiralMass.HiggsField ChiralMass.HiggsLaplace ChiralMass.HiggsFunctional
open ChiralMass.HiggsIntegrals ChiralMass.FamilyLight
open scoped Matrix Matrix.Norms.L2Operator BigOperators Topology Polynomial
attribute [local instance] YM.CF.opCStarAlgebra

variable {n : ℕ} [NeZero n] (p : Couplings n) (G : GeometryRow)
local notation "l₀" => CSide G.size G.subdivision

def upper (h : HiggsField.Field l₀) := FamilyYukawa.createInsertion p.Yu p.Yd (DynamicalYukawa.components h)
def lower (h : HiggsField.Field l₀) := FamilyYukawa.removeInsertion p.Yu p.Yd (DynamicalYukawa.components h)
def order (j : ℕ × ℕ) := j.1+j.2

def termN := NormalPolynomial.polyTerm (upper p G) (lower p G)

theorem hom (j : ℕ × ℕ) (r : ℝ) (h : HiggsField.Field l₀) :
    termN p G j (r • h) = (r:ℂ)^(order j) • termN p G j h := by
  have u : upper p G (r • h) = (r:ℂ) • upper p G h := FamilyYukawa.create_rsmul _ _ _ _
  have d : lower p G (r • h) = (r:ℂ) • lower p G h := FamilyYukawa.remove_rsmul _ _ _ _
  simp only [termN,NormalPolynomial.polyTerm,u,d,_root_.smul_pow,Matrix.smul_mul,Matrix.mul_smul,smul_smul,order,pow_add]
  congr 1
  ring

theorem term_cont (j : ℕ × ℕ) : Continuous (termN p G j) := by
  have u := (FamilyYukawa.creation_continuous (l:=l₀) p.Yu p.Yd).comp (DynamicalYukawa.components_cont (n:=l₀))
  have d := (FamilyYukawa.removal_continuous (l:=l₀) p.Yu p.Yd).comp (DynamicalYukawa.components_cont (n:=l₀))
  exact (continuous_const (y:=(((j.1.factorial:ℂ)*(j.2.factorial:ℂ))⁻¹))).smul ((u.pow _).mul (d.pow _))

def fixed (τ a : ℝ) (j z : ℂ) : ℂ :=
  ∫ q : Background G × HiggsField.Field l₀, linear n G τ a (fun _ => 1) q.1 (source p G z q.2) *
    factor (fun q : Background G × HiggsField.Field l₀ => potential p.mass p.lam q.2)
      (fun q => p.hopping*kinetic (DynamicalYukawa.matterLinks q.1) q.2) j q
    ∂(wheel G.size G.subdivision).prod (gaussian l₀)

def poly (τ a : ℝ) (j : ℂ) : ℂ[X] :=
  ∑ q ∈ NormalPolynomial.boxes (Modes n G), Polynomial.monomial (order q)
    (matrixTerm (wheel G.size G.subdivision) DynamicalYukawa.matterLinks (linear n G τ a (fun _ => 1))
      p.mass p.lam p.hopping (termN p G q) j)

theorem fixed_evaluation (τ a : ℝ) (j z : ℂ) : fixed p G τ a j z = (poly p G τ a j).eval z := by
  have hs : source p G = sourcePoly (NormalPolynomial.boxes (Modes n G)) order (termN p G) :=
    NormalPolynomial.expansion (upper p G) (lower p G)
  unfold fixed poly
  simp only [hs,sourcePoly,map_sum,map_smul,smul_eq_mul,Finset.sum_mul,mul_assoc,
    Polynomial.eval_finsetSum,Polynomial.eval_monomial]
  rw [integral_finsetSum]
  · apply Finset.sum_congr rfl
    intro q _
    rw [integral_const_mul,mul_comm]
    rfl
  · intro q _
    have he := matrix_data (wheel G.size G.subdivision) DynamicalYukawa.matterLinks
      (linear n G τ a (fun _ => 1)) DynamicalYukawa.matterLinks_measurable
      (test_integrable n G τ a _ continuous_const) p.mass p.lam p.hopping p.stable _ (term_cont p G q) _ (hom p G q)
    exact (he.2 j).const_mul _

theorem family_degree (τ a : ℝ) (j : ℂ) :
    (poly p G τ a j).natDegree ≤ 120 * (n * Fintype.card (Site l₀)) := by
  have card : Fintype.card (Modes n G) = 60 * (n * Fintype.card (Site l₀)) := by
    change Fintype.card (Site l₀ × SpinIdx × Slots n) = _
    rw [Fintype.card_prod (Site l₀) (SpinIdx × Slots n),Fintype.card_prod SpinIdx (Slots n),slots_card]
    change _ * (4 * (15*n)) = _
    ring
  apply Polynomial.natDegree_sum_le_of_forall_le
  intro q hq
  apply (Polynomial.natDegree_monomial_le _).trans
  have h := Finset.mem_product.mp hq
  have h1 := Finset.mem_range.mp h.1
  have h2 := Finset.mem_range.mp h.2
  unfold order
  omega

def scalarBase (τ a : ℝ) (j : ℂ) := matrixTerm (wheel G.size G.subdivision) DynamicalYukawa.matterLinks
    (linear n G τ a (fun _ => 1)) p.mass p.lam p.hopping (fun _ => 1) j

theorem scalar_entire (τ a : ℝ) : Differentiable ℂ (scalarBase p G τ a) :=
  (matrix_data (wheel G.size G.subdivision) DynamicalYukawa.matterLinks
    (linear n G τ a (fun _ => 1)) DynamicalYukawa.matterLinks_measurable
    (test_integrable n G τ a _ continuous_const) _ _ _ p.stable (fun _ => 1) continuous_const
    0 (by simp)).1

theorem fixed_at_zero (τ a : ℝ) (j : ℂ) : fixed p G τ a j 0 = scalarBase p G τ a j := by
  have hs (h : HiggsField.Field l₀) : source p G 0 h = 1 :=
    NormalPolynomial.at_zero (upper p G) (lower p G) h
  unfold fixed scalarBase matrixTerm jointTerm term
  simp only [hs]

theorem scalar_origin (τ a : ℝ) : scalarBase p G τ a 0 = Z p G τ a 0 := by
  rw [← fixed_at_zero]
  rfl

theorem all_family_pressure {B : ℝ} (hB : 1≤B)
    (N : ℕ → ℕ) [∀ i, NeZero (N i)] (G : ℕ → GeometryRow)
    (p : ∀ i, Couplings (N i)) (τ a δ : ℕ → ℝ) (hδ : ∀ i,0<δ i)
    (valid : ∀ i, raw (N i) (G i) (τ i) (a i) ≠ 0) :
    ∃ s : ℝ, 0<s ∧ s<1 ∧ ∀ᵐ (t : ℝ) ∂volume.restrict (Set.Ioc (-B) B),
      let R (i : ℕ) := fixed (p i) (G i) (τ i) (a i) (((1+δ i*s):ℝ):ℂ)
      (∀ i, R i (t:ℂ) ≠ 0) ∧ ∃ (K : ℕ) (σ : ℕ → ℕ), StrictMono σ ∧ ∀ j,
        ‖R (σ j) 0‖ * Real.exp (-(K:ℝ) * (N (σ j) *
          Fintype.card (Site (CSide (G (σ j)).size (G (σ j)).subdivision)) : ℕ)) ≤
          ‖R (σ j) (t:ℂ)‖ := by
  let F (i : ℕ) := scalarBase (p i) (G i) (τ i) (a i)
  have orig (i) : F i 0 ≠ 0 := by
    dsimp only [F]
    rw [scalar_origin,zero]
    exact mul_ne_zero (valid i) (by exact_mod_cast (scalarZ_pos (l:=CSide (G i).size (G i).subdivision)
      (p i).mass (p i).lam (p i).stable).ne')
  obtain ⟨s,hs0,hs1,h⟩ := CommonParameters.positive_relative_shifts F
    (fun i => scalar_entire _ _ _ _) orig δ hδ
  refine ⟨s,hs0,hs1,?_⟩
  let z (i : ℕ) : ℂ := ((1+δ i*s:ℝ):ℂ)
  let P (i : ℕ) := poly (p i) (G i) (τ i) (a i) (z i)
  let V (i : ℕ) := N i * Fintype.card (Site (CSide (G i).size (G i).subdivision))
  have hp (i) : (P i).eval 0 ≠ 0 := by
    change (poly _ _ _ _ _).eval _ ≠ _
    rw [← fixed_evaluation, fixed_at_zero]
    exact (h i).2.2
  have H := Pressure.relative_pressure hB P V (fun i => Nat.mul_pos (NeZero.pos (N i)) Fintype.card_pos)
    120 (fun i => family_degree _ _ _ _ _) hp
  filter_upwards [H] with t ht
  obtain ⟨non,K,σ,hσ,hd⟩ := ht
  refine ⟨fun i => ?_,K,σ,hσ,fun j => ?_⟩
  · dsimp only
    rw [fixed_evaluation]
    exact non i
  · dsimp only
    simp only [fixed_evaluation]
    exact hd j

end ChiralMass.FamilyDynamics
#print axioms ChiralMass.FamilyDynamics.all_family_pressure
