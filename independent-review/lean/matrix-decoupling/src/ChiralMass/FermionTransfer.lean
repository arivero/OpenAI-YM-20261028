import YM.CF.Buffered.Subst
import ChiralMass.FamilyYukawa
import YM.CF.Continuum.Current
set_option autoImplicit false
noncomputable section
namespace ChiralMass.FermionTransfer
open YM YM.Lattice YM.CF YM.CF.SU YM.CF.Fock YM.CF.Reed YM.CF.Buffered YM.CF.Buffered.Advance
  YM.CF.Tulip YM.CF.Spire YM.CF.Peaks Finset
open scoped Topology BigOperators Matrix MatrixOrder Matrix.Norms.L2Operator
attribute [local instance] opCStarAlgebra
variable {N P : Side} (G : Ratio N P) (j : ℕ) (Q : Op Slot) (M : Male) (ho : Odd G.count.val) (z : Nom N P)

/-- The actual published block substitution maps two retained upper
creation modes to their exact transported ordered pair, without a scalar. -/
theorem upper_pair {u v : Ket (Single N)} (hu : withinM (Tset N) u)
    (hv : withinM (Tset N) v) :
    subF G j Q M ho z (create u * create v) =
      create (byMode G j Q M z true u) * create (byMode G j Q M z true v) := by
  rw [sub_mul G j Q M ho z (fine_create u hu (within_univ u))
    (fine_create v hv (within_univ v)),sub_create G j Q M ho z hu,sub_create G j Q M ho z hv]

/-- The corresponding lower removal pair preserves the ordering. -/
theorem lower_pair {u v : Ket (Single N)} (hu : withinM (Tset N)ᶜ u)
    (hv : withinM (Tset N)ᶜ v) :
    subF G j Q M ho z (Fock.remove u * Fock.remove v) =
      Fock.remove (byMode G j Q M z false u) * Fock.remove (byMode G j Q M z false v) := by
  rw [sub_mul G j Q M ho z (fine_remove u hu (within_univ u))
    (fine_remove v hv (within_univ v)),sub_remove G j Q M ho z hu,sub_remove G j Q M ho z hv]


/-- A full generation/flavor tensor multiplying upper-mode creation pairs.
The finite index type may include sites, spin, color and generations. -/
def upperYukawa {α : Type*} [Fintype α] (K : α → α → ℂ) (u : α → Ket (Single N)) : FC (Single N) :=
  ∑ a, ∑ b, K a b • (create (u a) * create (u b))

def lowerYukawa {α : Type*} [Fintype α] (K : α → α → ℂ) (u : α → Ket (Single N)) : FC (Single N) :=
  ∑ a, ∑ b, K a b • (Fock.remove (u a) * Fock.remove (u b))

theorem upper_yukawa_transfer {α : Type*} [Fintype α] (K : α → α → ℂ)
    (u : α → Ket (Single N)) (hu : ∀ a, withinM (Tset N) (u a)) :
    subF G j Q M ho z (upperYukawa K u) =
      ∑ a, ∑ b, K a b • (create (byMode G j Q M z true (u a)) *
        create (byMode G j Q M z true (u b))) := by
  unfold upperYukawa
  simp only [map_sum,map_smul]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  rw [upper_pair G j Q M ho z (hu a) (hu b)]

theorem lower_yukawa_transfer {α : Type*} [Fintype α] (K : α → α → ℂ)
    (u : α → Ket (Single N)) (hu : ∀ a, withinM (Tset N)ᶜ (u a)) :
    subF G j Q M ho z (lowerYukawa K u) =
      ∑ a, ∑ b, K a b • (Fock.remove (byMode G j Q M z false (u a)) *
        Fock.remove (byMode G j Q M z false (u b))) := by
  unfold lowerYukawa
  simp only [map_sum,map_smul]
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  rw [lower_pair G j Q M ho z (hu a) (hu b)]


theorem upper_yukawa_fine {α : Type*} [Fintype α] (K : α → α → ℂ)
    (u : α → Ket (Single N)) (hu : ∀ a, withinM (Tset N) (u a)) :
    Fine (Tset N) univ false (upperYukawa K u) := by
  unfold upperYukawa
  apply Fine.sumF
  intro a _
  apply Fine.sumF
  intro b _
  exact ((fine_create (u a) (hu a) (within_univ _)).grow
    (fine_create (u b) (hu b) (within_univ _))).scale (K a b)

theorem lower_yukawa_fine {α : Type*} [Fintype α] (K : α → α → ℂ)
    (u : α → Ket (Single N)) (hu : ∀ a, withinM (Tset N)ᶜ (u a)) :
    Fine (Tset N) univ false (lowerYukawa K u) := by
  unfold lowerYukawa
  apply Fine.sumF
  intro a _
  apply Fine.sumF
  intro b _
  exact ((fine_remove (u a) (hu a) (within_univ _)).grow
    (fine_remove (u b) (hu b) (within_univ _))).scale (K a b)

def truncatedExp {α : Type*} [LinearOrder α] [Fintype α] (k : ℕ) (t : ℂ) (A : FC α) : FC α :=
  ∑ r ∈ Finset.range k, (t^r / (r.factorial : ℂ)) • A^r

lemma even_pow_fine {A : FC (Single N)} (hA : Fine (Tset N) univ false A) (k : ℕ) :
    Fine (Tset N) univ false (A^k) := by
  induction k with
  | zero => simpa using (Fine.one (s:=Tset N) (t:=univ))
  | succ k ih =>
    rw [pow_succ]
    exact ih.grow hA

lemma sub_even_pow {A : FC (Single N)} (hA : Fine (Tset N) univ false A) (k : ℕ) :
    subF G j Q M ho z (A^k) = (subF G j Q M ho z A)^k := by
  induction k with
  | zero => simp [sub_one]
  | succ k ih =>
    rw [pow_succ, sub_mul G j Q M ho z (even_pow_fine hA k) hA, ih, pow_succ]

lemma trunc_fine {A : FC (Single N)} (hA : Fine (Tset N) univ false A) (k : ℕ) (t : ℂ) :
    Fine (Tset N) univ false (truncatedExp k t A) := by
  unfold truncatedExp
  exact Fine.sumF _ _ (fun r _ => (even_pow_fine hA r).scale _)

theorem sub_truncated_exp {A : FC (Single N)} (hA : Fine (Tset N) univ false A) (k : ℕ) (t : ℂ) :
    subF G j Q M ho z (truncatedExp k t A) =
      truncatedExp k t (subF G j Q M ho z A) := by
  unfold truncatedExp
  simp only [map_sum,map_smul,sub_even_pow G j Q M ho z hA]

/-- Exact substitution of the full ordered, finite polynomial source;
its constant coefficient stays exactly the identity. -/
theorem normal_source_transfer {A B : FC (Single N)}
    (hA : Fine (Tset N) univ false A) (hB : Fine (Tset N) univ false B)
    (k : ℕ) (t u : ℂ) :
    subF G j Q M ho z (truncatedExp k t A * truncatedExp k u B) =
      truncatedExp k t (subF G j Q M ho z A) * truncatedExp k u (subF G j Q M ho z B) := by
  rw [sub_mul G j Q M ho z (trunc_fine hA k t) (trunc_fine hB k u),
    sub_truncated_exp G j Q M ho z hA, sub_truncated_exp G j Q M ho z hB]


/-- Literal coupl tensor in the retained upper block. -/
theorem coupl_upper_transfer (K : Op (Single N))
    (hK : ∀ a b, K a b ≠ 0 → a ∈ Tset N ∧ b ∈ Tset N) :
    subF G j Q M ho z (coupl K) =
      (2:ℂ)⁻¹ • ∑ a, ∑ b, K a b •
        (create (byMode G j Q M z true (basisKet a)) *
          create (byMode G j Q M z true (basisKet b))) := by
  unfold coupl squareP
  simp only [map_smul,map_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  by_cases hk : K a b = 0
  · simp [hk]
  obtain ⟨ha,hb⟩ := hK a b hk
  have ua : withinM (Tset N) (basisKet a) := within_basis _ _ ha
  have ub : withinM (Tset N) (basisKet b) := within_basis _ _ hb
  rw [← create_put, ← create_put, upper_pair G j Q M ho z ua ub]

/-- Literal adjoint of a lower-block coupl tensor: the order reverses
under adjoint before the exact removal-pair substitution. -/
theorem coupl_lower_transfer (K : Op (Single N))
    (hK : ∀ a b, K a b ≠ 0 → a ∉ Tset N ∧ b ∉ Tset N) :
    subF G j Q M ho z (star (coupl K)) =
      (2:ℂ)⁻¹ • ∑ a, ∑ b, star (K a b) •
        (Fock.remove (byMode G j Q M z false (basisKet b)) *
          Fock.remove (byMode G j Q M z false (basisKet a))) := by
  unfold coupl squareP
  simp only [star_smul,star_sum,star_mul,star_inv₀,star_ofNat,map_smul,map_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro a _
  apply Finset.sum_congr rfl
  intro b _
  by_cases hk : K a b = 0
  · simp [hk]
  obtain ⟨ha,hb⟩ := hK a b hk
  have ua : withinM (Tset N)ᶜ (basisKet a) := within_basis _ _ (mem_compl.mpr ha)
  have ub : withinM (Tset N)ᶜ (basisKet b) := within_basis _ _ (mem_compl.mpr hb)
  rw [show star (put b) = Fock.remove (basisKet b) from by rw [remove_take],
    show star (put a) = Fock.remove (basisKet a) from by rw [remove_take],
    lower_pair G j Q M ho z ub ua]


/-- The physical three-generation local Yukawa kernel, relabelled from the
release's site-spin-color `Model` to the actual block-map `Single` order. -/
def physicalKernel (J : Op SpinIdx) (Yu Yd : Op (Fin 3)) (H : Site N → Pair.V) : Op (Single N) :=
  (ChiralMass.FamilyYukawa.latticeKernel J Yu Yd H).submatrix (helix N) (helix N)

theorem physical_upper_support (Yu Yd : Op (Fin 3)) (H : Site N → Pair.V) :
    ∀ a b, physicalKernel PhysicalYukawa.leftJ Yu Yd H a b ≠ 0 → a ∈ Tset N ∧ b ∈ Tset N := by
  rintro ⟨⟨x,i⟩,c⟩ ⟨⟨y,j⟩,d⟩ h
  simp only [Window.mem_Tset,YM.CF.Lat.plusHalf,Finset.mem_filter,Finset.mem_univ,true_and]
  fin_cases i <;> fin_cases j <;>
    simp_all [physicalKernel,ChiralMass.FamilyYukawa.latticeKernel,
      ChiralMass.FamilyYukawa.spinKernel,helix,jump_apply,PhysicalYukawa.leftJ,
      Matrix.kroneckerMap_apply]

theorem physical_lower_support (Yu Yd : Op (Fin 3)) (H : Site N → Pair.V) :
    ∀ a b, physicalKernel PhysicalYukawa.rightJ Yu Yd H a b ≠ 0 → a ∉ Tset N ∧ b ∉ Tset N := by
  rintro ⟨⟨x,i⟩,c⟩ ⟨⟨y,j⟩,d⟩ h
  simp only [Window.mem_Tset,YM.CF.Lat.plusHalf,Finset.mem_filter,Finset.mem_univ,true_and]
  fin_cases i <;> fin_cases j <;>
    simp_all [physicalKernel,ChiralMass.FamilyYukawa.latticeKernel,
      ChiralMass.FamilyYukawa.spinKernel,helix,jump_apply,PhysicalYukawa.rightJ,
      Matrix.kroneckerMap_apply]

#print axioms physical_upper_support
#print axioms physical_lower_support
#print axioms coupl_upper_transfer
#print axioms coupl_lower_transfer
#print axioms normal_source_transfer
#print axioms upper_yukawa_fine
#print axioms lower_yukawa_fine
#print axioms upper_yukawa_transfer
#print axioms lower_yukawa_transfer
#print axioms upper_pair
#print axioms lower_pair
end ChiralMass.FermionTransfer
