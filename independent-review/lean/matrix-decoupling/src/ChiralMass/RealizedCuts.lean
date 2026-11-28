import ChiralMass.DynamicalSymmetry

/-! Apply the released existence of finite chiral regulators, before
adjoining physical Yukawa matrices and the fluctuating fundamental scalar. -/
set_option autoImplicit false
set_option maxHeartbeats 550000
noncomputable section
namespace ChiralMass.DynamicalYukawa
open YM YM.CF YM.CF.RP YM.Lattice Filter MeasureTheory
open scoped Matrix Matrix.Norms.L2Operator Topology

theorem realized_matrices {I : Type*} [Countable I] (sizes : I → Side) (widths stages : I → ℕ)
    (beta mass quart hop : I → ℝ) (positive : ∀ i, 0 < quart i)
    (Yu Yd : I → Op (Fin 3)) (sym : ∀ i, (Yu i)ᵀ = Yu i)
    (δ : I → ℝ) (hδ : ∀ i,0<δ i) :
    ∃ C : I → Cut, (∀ i, (C i).size = sizes i ∧ widths i ≤ (C i).subdivision.val ∧
      (C i).stage = stages i ∧ (C i).beta = beta i ∧
      (C i).massCoefficient = mass i ∧ (C i).quarticCoefficient = quart i ∧
      (C i).hopping = hop i ∧ (C i).up = Yu i ∧ (C i).down = Yd i) ∧
    ∃ t : ℝ, 0<t ∧ t<1 ∧ ∀ i, 1<1+δ i*t ∧ 1+δ i*t<1+δ i ∧
      partition (C i) (1+δ i*t:ℝ) ≠ 0 := by
  obtain ⟨_,_,_,_,N,hs⟩ := RP.regulated 1 1 one_pos one_pos
  let B (i : I) : Side := ⟨N+widths i+1,by omega⟩
  have feasible (i : I) : ∃ C : Cut, C.size = sizes i ∧ widths i ≤ C.subdivision.val ∧
      C.stage = stages i ∧ C.beta = beta i ∧ C.massCoefficient = mass i ∧
      C.quarticCoefficient = quart i ∧ C.hopping = hop i ∧ C.up = Yu i ∧ C.down = Yd i := by
    have hN : N ≤ (B i).val := by dsimp [B]; omega
    obtain ⟨e,he,h⟩ := hs (B i) hN
    obtain ⟨Y,_,_,_,hy⟩ := h e he le_rfl (beta i) 1 one_pos
    exact ⟨⟨sizes i,B i,beta i,e,Y,hy,stages i,mass i,quart i,positive i,hop i,Yu i,Yd i,sym i⟩,
      rfl,by dsimp [B]; omega,rfl,rfl,rfl,rfl,rfl,rfl,rfl⟩
  choose C hc using feasible
  exact ⟨C,hc,common_physical_cuts C δ hδ⟩

end ChiralMass.DynamicalYukawa
#print axioms ChiralMass.DynamicalYukawa.realized_matrices
