import YM.CF.Lattice.Joint

set_option autoImplicit false
noncomputable section
namespace ChiralMass

open YM.CF
open scoped MatrixOrder Matrix Matrix.Norms.L2Operator Kronecker BigOperators
attribute [local instance] YM.CF.opCStarAlgebra

variable {n t : Type*} [Fintype n] [DecidableEq n] [Nonempty n]
variable [Fintype t] [DecidableEq t] [Nonempty t]

private theorem safe_from_abs (U : UNI n) (d : n → ℝ)
    (lo : ∀ i, 1 ≤ |d i|) (hi : ∀ i, |d i| ≤ 2) : Safe (spectral U d) := by
  refine ⟨spectral_adjoint U d,?_,?_⟩
  · rw [spectral,twist_norm,Matrix.l2_opNorm_diagonal]
    apply (pi_norm_le_iff_of_nonempty _).mpr
    intro i
    simpa only [Complex.norm_real,Real.norm_eq_abs] using (hi i).trans (by norm_num : (2:ℝ) ≤ 16)
  · rw [← spectral_one U,spectral_smul,spectral_pow,spectral_le]
    intro i
    change (1/2:ℝ)*1 ≤ (d i)^2
    obtain hs := pow_le_pow_left₀ (by norm_num : (0:ℝ)≤1) (lo i) 2
    rw [sq_abs] at hs
    linarith

/-- The release's convergent sign series is unchanged when positive and
negative eigenvalues in a common eigenbasis are moved within its safe band. -/
theorem same_occupied (U : UNI n) (d e : n → ℝ)
    (hd : Safe (spectral U d)) (he : Safe (spectral U e))
    (signs : ∀ i, 0 < d i ↔ 0 < e i) :
    polarity (spectral U e) = polarity (spectral U d) ∧
    projector (spectral U e) = projector (spectral U d) := by
  have eq : signRoles e = signRoles d := by
    funext i
    by_cases hi : 0 < d i
    · simp [signRoles,hi,(signs i).mp hi]
    · simp [signRoles,hi,mt (signs i).mpr hi]
  have sig : polarity (spectral U e) = polarity (spectral U d) := by
    rw [polarity_spectral U e he,polarity_spectral U d hd,eq]
  exact ⟨sig,by simp only [projector,sig]⟩

private def tensorU (U : UNI n) (V : UNI t) : UNI (n × t) :=
  ⟨U.val ⊗ₖ V.val, by
    constructor
    · rw [op_star_kron,op_kron_mul,U.property.1,V.property.1,Matrix.one_kronecker_one]
    · rw [op_star_kron,op_kron_mul,U.property.2,V.property.2,Matrix.one_kronecker_one]⟩

omit [Nonempty n] [Nonempty t] in
private theorem tensor_spectral (U : UNI n) (V : UNI t) (a : n → ℝ) (b : t → ℝ) :
    spectral U a ⊗ₖ spectral V b = spectral (tensorU U V) (fun i => a i.1 * b i.2) := by
  simp only [spectral,twist_formula,tensorU,op_star_kron]
  rw [← op_kron_mul,← op_kron_mul,Matrix.diagonal_kronecker_diagonal]
  simp [Complex.ofReal_mul]

/-- A non-scalar positive Hermitian flavor matrix, with arbitrary
eigenvectors and eigenvalues in [1,2], can weight the flattened Wilson
kernel without changing its occupied projector. -/
theorem flavor_reweighted_kernel (U : UNI n) (r : n → ℝ)
    (lo : ∀ i, 1 ≤ r i) (hi : ∀ i, r i ≤ 2) (A : Op t) (hA : Safe A) :
    let H := spectral U r ⊗ₖ polarity A
    Safe H ∧ polarity H = (1:Op n) ⊗ₖ polarity A ∧
      projector H = (1:Op n) ⊗ₖ projector A := by
  dsimp only
  obtain ⟨V,d,rfl⟩ := spectral_exists A hA.self
  let e (i : n × t) : ℝ := r i.1 * signRoles d i.2
  have abs_e (i : n × t) : |e i| = r i.1 := by
    have hr : 0 ≤ r i.1 := (by norm_num : (0:ℝ) ≤ 1).trans (lo i.1)
    by_cases h : 0 < d i.2 <;> simp [e,signRoles,h,abs_of_nonneg hr]
  have hs := safe_from_abs (tensorU U V) e (fun i => (abs_e i).symm ▸ lo i.1)
    (fun i => (abs_e i).symm ▸ hi i.1)
  have source : spectral U r ⊗ₖ polarity (spectral V d) = spectral (tensorU U V) e := by
    rw [polarity_spectral V d hA,tensor_spectral]
  refine ⟨source ▸ hs,?_,?_⟩
  · rw [source,polarity_spectral _ _ hs,polarity_spectral V d hA,← spectral_one U,tensor_spectral]
    apply congrArg (spectral _)
    funext i
    have hr : 0 < r i.1 := (by norm_num : (0:ℝ) < 1).trans_le (lo i.1)
    by_cases h : 0 < d i.2 <;> simp [e,signRoles,h,hr,not_lt_of_ge hr.le]
  · rw [source,projector_spectral _ _ hs,projector_spectral V d hA,← spectral_one U,tensor_spectral]
    apply congrArg (spectral _)
    funext i
    have hr : 0 < r i.1 := (by norm_num : (0:ℝ) < 1).trans_le (lo i.1)
    by_cases h : 0 < d i.2 <;> simp [e,signRoles,occ,h,hr,hr.le]

/-- Exact pointwise equality for the actual positive-band projection and
the phase-defining occupied-line section at every admitted gauge field. -/
theorem flattened_actual {L : YM.Lattice.Side} (s : YM.Lattice.Site L) (u : Lat.Bkg L)
    (cap : Lat.PlaqBound SU.matter u (1/60)) (v : YM.Lattice.Site L → Lat.Vect) :
    let H := (Lat.frame SU.matter u s).H
    Safe (polarity H) ∧ polarity (polarity H) = polarity H ∧
      projector (polarity H) = Lat.occP s u ∧
      Fock.anchored (projector (polarity H)) (Lat.Cfield v) = Lat.sectionJ s u v := by
  dsimp only
  have h := Lat.band SU.matter u s cap
  generalize hd : (Lat.frame SU.matter u s).H = A at h ⊢
  change Safe (polarity A) ∧ polarity (polarity A) = polarity A ∧
    projector (polarity A) = Lat.occP s u ∧ _ = _
  have occA : Lat.occP s u = projector A := by unfold Lat.occP; rw [hd]
  obtain ⟨U,d,rfl⟩ := spectral_exists A h.self
  have hm (i) : |signRoles d i|=1 := by by_cases h : 0 < d i <;> simp [signRoles,h]
  have hs := safe_from_abs U (signRoles d) (fun i => (hm i).symm.le)
    (fun i => (hm i).trans_le (by norm_num))
  have hsg (i) : 0 < d i ↔ 0 < signRoles d i := by
    by_cases hh : 0 < d i <;> simp [signRoles,hh]
  obtain ⟨hp,hP⟩ := same_occupied U d (signRoles d) h hs hsg
  rw [polarity_spectral U d h] at *
  refine ⟨hs,hp,hP.trans occA.symm,?_⟩
  rw [hP, ← occA]
  rfl

end ChiralMass

#print axioms ChiralMass.flavor_reweighted_kernel
#print axioms ChiralMass.flattened_actual
