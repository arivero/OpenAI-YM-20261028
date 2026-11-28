import ChiralMass.PhysicalYukawa
set_option autoImplicit false
set_option maxHeartbeats 1000000
noncomputable section
namespace ChiralMass.PhysicalYukawa
open YM YM.CF YM.CF.SU YM.CF.Lat YM.CF.Fock
open scoped Matrix Kronecker BigOperators Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

theorem create_twist {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (t : YM.Lattice.Site N → E) :
    twist (quantU (conjG matter t)) (createInsertion Yu Yd H) =
      createInsertion Yu Yd (fun x => fund (t x) *ᵥ H x) := by
  rw [twist_formula]
  change (quant (conjG matter t).val) * createInsertion Yu Yd H * star (quant (conjG matter t).val) = _
  rw [create_cov, Matrix.mul_assoc]
  have hu : quant (conjG matter t).val * star (quant (conjG matter t).val) = 1 := by
    rw [← quant_star, ← quant_mul, (conjG matter t).property.2, quant_one]
  rw [hu, Matrix.mul_one]

theorem lowerLocal_cov (Yu Yd : Op (Fin 3)) (H : Pair.V) (g : E) :
    lowerLocalKernel Yu Yd (fund g *ᵥ H) = color matter g * lowerLocalKernel Yu Yd H * (color matter g)ᵀ := by
  simp only [lowerLocalKernel, color, ← Matrix.kroneckerMap_transpose, op_kron_mul, one_mul, Matrix.transpose_one, mul_one,
    coefficient_creation_cov]

theorem lowerLattice_cov {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (t : YM.Lattice.Site N → E) :
    lowerLatticeKernel Yu Yd (fun x => fund (t x) *ᵥ H x) =
      (conjG matter t).val * lowerLatticeKernel Yu Yd H * (conjG matter t).valᵀ := by
  rw [show (conjG matter t).valᵀ = jump (Equiv.refl _) (fun x => (color matter (t x))ᵀ) by
    ext ⟨x,i⟩ ⟨y,j⟩
    by_cases h : x=y
    · subst y; simp [jump_apply,conjG]
    · simp [jump_apply,conjG,h,Ne.symm h]]
  simp only [conjG,lowerLatticeKernel,jump_mul,Equiv.refl_trans,Equiv.refl_apply,lowerLocal_cov]

theorem lowerPair_cov {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (t : YM.Lattice.Site N → E) :
    quant (conjG matter t).val * lowerPair Yu Yd H =
      lowerPair Yu Yd (fun x => fund (t x) *ᵥ H x) * quant (conjG matter t).val := by
  rw [lowerPair, lowerPair, lowerLattice_cov]
  exact coupl_cov _ _

theorem lowerPair_twist {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (t : YM.Lattice.Site N → E) :
    twist (quantU (conjG matter t)) (lowerPair Yu Yd H) =
      lowerPair Yu Yd (fun x => fund (t x) *ᵥ H x) := by
  rw [twist_formula]
  change (quant (conjG matter t).val) * lowerPair Yu Yd H * star (quant (conjG matter t).val) = _
  rw [lowerPair_cov, Matrix.mul_assoc]
  have hu : quant (conjG matter t).val * star (quant (conjG matter t).val) = 1 := by
    rw [← quant_star, ← quant_mul, (conjG matter t).property.2, quant_one]
  rw [hu, Matrix.mul_one]

theorem remove_twist {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (t : YM.Lattice.Site N → E) :
    twist (quantU (conjG matter t)) (removeInsertion Yu Yd H) =
      removeInsertion Yu Yd (fun x => fund (t x) *ᵥ H x) := by
  unfold removeInsertion
  rw [map_star, lowerPair_twist]

theorem twist_finiteExp {ι : Type*} [LinearOrder ι] [Fintype ι] (Q : UNI (Finset ι)) (z : ℂ) (A : FC ι) :
    twist Q (finiteExp z A) = finiteExp z (twist Q A) := by
  unfold finiteExp
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro k hk
  have hs (c : ℂ) (X : FC ι) : twist Q (c • X) = c • twist Q X := by
    simp [twist_formula]
  rw [hs, map_pow]

theorem normalSource_cov {N : YM.Lattice.Side} (Yu Yd : Op (Fin 3))
    (H : YM.Lattice.Site N → Pair.V) (t : YM.Lattice.Site N → E) (z : ℂ) :
    twist (quantU (conjG matter t)) (normalSource Yu Yd H z) =
      normalSource Yu Yd (fun x => fund (t x) *ᵥ H x) z := by
  unfold normalSource bivariateSource
  rw [map_mul, twist_finiteExp, twist_finiteExp, create_twist, remove_twist]

#print axioms normalSource_cov
#print axioms remove_twist
#print axioms create_twist
end ChiralMass.PhysicalYukawa
