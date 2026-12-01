import YM.Kly.Voices

/-! Conditional phase transfer for the November six-flavor target.
Compile in the QCD proof project. The analytic moment estimate is in the
companion paper. Here the ground projection is the actual OS projection. -/
noncomputable section

namespace YM.Massive.PhaseTransfer
open Set Filter MeasureTheory Bridge Bridge.Kly
open scoped Topology InnerProductSpace NNReal

variable {F : Fields} {S : F.Kernel} {T : Momentum F} {B : Bases F}
  {V : Vacua F} (h : V.Decomposes S T B)

include h

private theorem openPos : V.μ.IsOpenPosMeasure :=
  ⟨fun U hU hne => (h.support U hU hne).ne'⟩

/-- Each finite moment inequality, once established a.e., holds at every
character, including a prescribed null character. -/
theorem every_le {f g : V.X → ℝ} (hf : Continuous f) (hg : Continuous g)
    (hae : ∀ᵐ p ∂V.μ, f p ≤ g p) (p : V.X) : f p ≤ g p := by
  letI := openPos h
  have he : (fun x => min (f x) (g x)) = f :=
    Measure.eq_of_ae_eq (hae.mono fun _ hx => min_eq_left hx) (hf.min hg) hf
  exact min_eq_left_iff.mp (congrFun he p)

/-- A nonnegative continuous detector dominated by each normalized positive
moment vanishes everywhere when their mixed upper bounds tend to zero.
For an interior transfer band starting at b > q, normalize the n-th
vacuum-filtered moment by bⁿ. Its mixed upper bound is A(q/b)ⁿ. -/
theorem detector_zero_of_mixed_tail (f : V.X → ℝ) (moment : ℕ → V.X → ℝ)
    (A r : ℝ) (hr : 0 ≤ r) (hr1 : r < 1)
    (hf : Continuous f) (hnn : ∀ p, 0 ≤ f p)
    (hm : ∀ n, Integrable (moment n) V.μ)
    (hlower : ∀ n p, f p ≤ moment n p)
    (hupper : ∀ n, (∫ p, moment n p ∂V.μ) ≤ A * r ^ n) : ∀ p, f p = 0 := by
  letI := h.accessible
  letI := openPos h
  have hi := hf.integrable_of_hasCompactSupport (μ := V.μ) (HasCompactSupport.of_compactSpace _)
  have ht : Tendsto (fun n : ℕ => A * r ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hr hr1).const_mul A
  have he : (∫ p, f p ∂V.μ) = 0 := le_antisymm
    (ge_of_tendsto' ht fun n => (integral_mono hi (hm n) (hlower n)).trans (hupper n))
    (integral_nonneg hnn)
  have hae : f =ᵐ[V.μ] 0 := (integral_eq_zero_iff_of_nonneg hnn hi).mp he
  exact congrFun (Measure.eq_of_ae_eq hae hf continuous_const)

variable (Q : (p : V.X) → Chamber (V.ensemble p) timeAxis)

/-- The diagonal of the actual OS ground projector is continuous as soon
as the positive-time return tends to it with a phase-independent geometric
bound for this word. Kly.current shifts both copies by n. -/
theorem continuous_ground_of_rate (b : Future F timeAxis) (A r : ℝ)
    (hr : 0 ≤ r) (hr1 : r < 1)
    (err : ∀ (n : ℕ) (p : V.X), dist (‖amplitude (Q p) b‖ ^ 2)
      (current (V.ensemble p) b n).re ≤ A * r ^ n) :
    Continuous (fun p => ‖amplitude (Q p) b‖ ^ 2) := by
  have hc (n : ℕ) : Continuous (fun p => (current (V.ensemble p) b n).re) :=
    Complex.continuous_re.comp (h.continuous _ _
      (twoSides (travel b (n : ℝ≥0)).property (travel b (n : ℝ≥0)).property) _)
  have ht : Tendsto (fun n : ℕ => A * r ^ n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hr hr1).const_mul A
  apply TendstoUniformly.continuous (F := fun n p => (current (V.ensemble p) b n).re)
  · apply Metric.tendstoUniformly_iff.mpr
    intro ε hε
    filter_upwards [ht.eventually_lt_const hε] with n hn
    exact fun p => (err n p).trans_lt hn
  · exact (Eventually.of_forall hc).frequently

/-- Ground masses continuous for each fixed word promote a.e. OS ground
simplicity to a one-vacuum Wightman reconstruction at *every* character.
The concrete upstream a.e. simplicity input is Kly.lifts. -/
theorem reconstruct_everywhere {C : Sequence} {P : Calibration C}
    (sys : F.System P) (content : B.Content P T)
    (groundCont : ∀ b : Future F timeAxis,
      Continuous (fun p => ‖amplitude (Q p) b‖ ^ 2))
    (pureAE : ∀ᵐ p ∂V.μ, (Q p).UniqueHeat) :
    ∀ p : V.X, (Q p).UniqueHeat ∧ ∃ R : Reconstruction F, R.Theory (V.ensemble p) := by
  letI := openPos h
  have hword (b : Future F timeAxis) :
      ∀ p, amplitude (Q p) b = Fields.pointMoment (V.ensemble p) b.val • (Q p).omega0 := by
    have hc : Continuous (fun p => Fields.pointMoment (V.ensemble p) b.val) :=
      h.continuous _ _ b.property.1 _
    have ha : (fun p => ‖amplitude (Q p) b‖ ^ 2) =ᵐ[V.μ]
        (fun p => ‖Fields.pointMoment (V.ensemble p) b.val‖ ^ 2) := by
      filter_upwards [pureAE] with p hp
      obtain ⟨z, hz⟩ := hp (amplitude (Q p) b)
      have normVac : ‖(Q p).omega0‖ = 1 := nil_norm (Q p).GNS (h.euclidean p)
      have hz' : Fields.pointMoment (V.ensemble p) b.val = z := by
        rw [← side (Q p) b, hz, inner_smul_right, inner_self_eq_norm_sq_to_K, normVac]
        simp
      simp [hz, hz', norm_smul, normVac]
    have hall := Measure.eq_of_ae_eq ha (groundCont b) (hc.norm.pow 2)
    intro p
    have hz := fits (Q p) (h.euclidean p) b
    rw [congrFun hall p, sub_self] at hz
    exact sub_eq_zero.mp (norm_eq_zero.mp (sq_eq_zero_iff.mp hz))
  intro p
  let U := Submodule.span ℂ ({(Q p).omega0} : Set (Q p).D)
  have incl (f : Future F timeAxis →₀ ℂ) :
      (Q p).D.orthogonalProjectionOnto ((Q p).GNS.stems f) ∈ U := by
    induction f using Finsupp.induction_linear with
    | zero => simp
    | add f g hf hg => simpa only [map_add] using U.add_mem hf hg
    | single b z =>
      simp only [Kernel.Gram.stems, Finsupp.linearCombination_single, map_smul]
      exact U.smul_mem _ ((Submodule.mem_span_singleton).2 ⟨_, (hword b p).symm⟩)
  have hd : DenseRange ((Q p).D.orthogonalProjectionOnto ∘ (Q p).GNS.stems) :=
    (show Function.Surjective _ from fun v => ⟨_, Submodule.orthogonalProjectionOnto_mem_subspace_eq_self v⟩).denseRange.comp
      (Q p).GNS.whole (Q p).D.orthogonalProjectionOnto.continuous
  have hp : (Q p).UniqueHeat := by
    intro v
    have hv : v ∈ U := closure_minimal (by rintro _ ⟨f,rfl⟩; exact incl f)
      (show IsClosed (U : Set _) from Submodule.closed_of_finiteDimensional _) (hd v)
    obtain ⟨z,hz⟩ := Submodule.mem_span_singleton.mp hv
    exact ⟨z,hz.symm⟩
  exact ⟨hp, soars sys content (h.euclidean p) hp⟩

omit h

/-- The isometric translation intertwiner used by the actual Wightman
construction transfers *any* missing measurable region of four-momentum. -/
theorem wightman_region_zero {D : Hilbert} {C : Chamber S timeAxis}
    {A : Action D} {J : D →L[ℂ] C.H} {w : D} (hj : A.Intervenes (C := C) J w)
    {U : Set E4} (hm : MeasurableSet U) (hz : C.flow.ℚmeasure.region U = 0) :
    A.orbit.P.region U = 0 := by
  ext1 x
  apply (A.orbit.P.null_pair hm x).mp
  have he : A.μ x = C.flow.ℚmeasure.diagonal (J x) := by
    apply Measure.ext_of_charFun
    ext1 p
    unfold Action.μ
    rw [A.orbit.total, C.flow.joint, ← ContinuousLinearMap.comp_apply _ J, ← hj.across]
    exact (LinearIsometry.inner_map_map (⟨J.toLinearMap, hj.scale⟩ : D →ₗᵢ[ℂ] C.H) x _).symm
  change A.μ x U = 0
  rw [he]
  exact (C.flow.ℚmeasure.null_pair hm (J x)).mpr (by rw [hz]; rfl)

end YM.Massive.PhaseTransfer

#print axioms YM.Massive.PhaseTransfer.detector_zero_of_mixed_tail
#print axioms YM.Massive.PhaseTransfer.every_le
#print axioms YM.Massive.PhaseTransfer.continuous_ground_of_rate
#print axioms YM.Massive.PhaseTransfer.reconstruct_everywhere
#print axioms YM.Massive.PhaseTransfer.wightman_region_zero
