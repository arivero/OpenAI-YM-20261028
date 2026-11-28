import MatrixModel.FrameLaw
open Filter MeasureTheory YM YM.QCD YM.QCD.Lat YM.QCD.Grass YM.Massive YM.Lattice YM.Wilson
open HeavyQuark.Frames ChiralMass.Stiffness MatrixModel.FrameLaw
open scoped Topology BigOperators Kronecker ChiralMass.Stiffness
noncomputable section
namespace MatrixModel.Soft
variable {n : Side} {F : ℕ}

def project (A : FiveLinks n) (a : Axis) (x : Site n) : Mat :=
  fun i j => (A (x,a)).1 (Sum.inl i) (Sum.inl j)

def softShift (t : Site n) (A : FiveLinks n) (a : Axis) : Sheet n :=
  rides (forward a) (fun x => touch (seam t x a • project A a x))

def softHop (t : Site n) (A : FiveLinks n) (a : Axis) : Sheet n :=
  onSpin n (lo a) * softShift t A a + onSpin n (hi a) * star (softShift t A a)

def softD (t : Site n) (A : FiveLinks n) : Sheet n :=
  ∑ a, (1 - softHop t A a)

def embedGrid (u : Grid n) : FiveLinks n := fun e => asFive (u e)

theorem project_embed (u : Grid n) (a : Axis) (x : Site n) :
    project (embedGrid u) a x = colour (u (x,a)) := by
  ext i j
  rfl

theorem softD_embed (t : Site n) (u : Grid n) : softD t (embedGrid u) = bareD t u 0 := by
  simp [softD, softHop, softShift, shift, thread, singleHop, project_embed, bareD]

def softKernel (R : Regulator n F) (A : FiveLinks n) (M : Matrix (Flavor F) (Flavor F) ℂ) : Matrix (Modes n F) (Modes n F) ℂ :=
  softD R.t A ⊗ₖ (1 : Matrix (Flavor F) (Flavor F) ℂ) + (1 : Matrix (Row n) (Row n) ℂ) ⊗ₖ M

theorem softKernel_embed (R : Regulator n F) (u : Grid n) (M : Matrix (Flavor F) (Flavor F) ℂ) :
    softKernel R (embedGrid u) M = MatrixModel.Grassmann.massKernel R u M := by
  simp [softKernel, MatrixModel.Grassmann.massKernel, softD_embed]

theorem softD_continuous (t : Site n) : Continuous (softD (n := n) t) := by
  have hp (a : Axis) (x : Site n) : Continuous (fun A : FiveLinks n => project A a x) := by
    apply continuous_matrix
    intro i j
    exact (continuous_subtype_val.matrix_elem _ _).comp (continuous_apply (x,a))
  have hs (a : Axis) : Continuous (fun A : FiveLinks n => softShift t A a) := by
    unfold softShift
    apply ride_c
    intro x
    unfold touch
    apply continuous_matrix
    intro i j
    simp only [Matrix.kroneckerMap_apply]
    fun_prop
  unfold softD softHop
  fun_prop

theorem softKernel_continuous (R : Regulator n F) (M : Matrix (Flavor F) (Flavor F) ℂ) :
    Continuous (fun A => softKernel R A M) := by
  unfold softKernel
  apply continuous_matrix
  intro i j
  simp only [Matrix.add_apply, Matrix.kroneckerMap_apply]
  have hd := softD_continuous R.t
  fun_prop

def softDensity (R : Regulator n F) (V : Matrix (Flavor F) (Flavor F) ℂ) (A : FiveLinks n) : Fields n F :=
  (bareFive (5*R.β/3) A : ℂ) • gauss (softKernel R A (V * MatrixModel.Grassmann.masses R * star V))

theorem density_match (R : Regulator n F) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) (u : Grid n) (x : Fields n F) :
    ber _ (softDensity R V (embedGrid u) * MatrixModel.Grassmann.transport V x) = ber _ (R.density u * x) := by
  have hb : bareFive (5*R.β/3) (embedGrid u) = bare R.β u := by
    have hf : framedLinks (1 : FrameField n) u = embedGrid u := by
      ext e
      simp [framedLinks, embedGrid, Lattice.gauge]
    rw [← hf]
    exact wilson_weight R.β 1 u
  rw [softDensity, hb, softKernel_embed]
  simpa [smul_mul_assoc] using MatrixModel.Grassmann.integrand_transport R u V hV x

def embedGridHom : Grid n →* FiveLinks n where
  toFun := embedGrid
  map_one' := by funext e; exact map_one asFive
  map_mul' u v := by funext e; exact map_mul asFive (u e) (v e)

theorem asFive_continuous : Continuous asFive := by
  have hc : Continuous asSU3 := by
    apply Continuous.subtype_mk
    exact su.continuous_mat
  exact suEmbed_continuous.comp hc

theorem embedGrid_continuous : Continuous (embedGridHom (n := n)) := by
  apply continuous_pi
  intro e
  exact asFive_continuous.comp (continuous_apply e)

def fromSU3 (v : SU3) : su.El :=
  ⟨⟨v.1, (Matrix.mem_specialUnitaryGroup_iff.mp v.2).1⟩, (Matrix.mem_specialUnitaryGroup_iff.mp v.2).2⟩

theorem asSU3_surjective : Function.Surjective asSU3 := by
  intro v
  exact ⟨fromSU3 v, Subtype.ext rfl⟩

theorem cost_zeros (g : FiveLinks n) : totalCost g = 0 ↔ ∃ u : Grid n, embedGridHom u = g := by
  constructor
  · intro h
    have e (i) : frameCost (g i) = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg (fun i (_ : i ∈ Finset.univ) => frameCost_nonneg (g i))).mp h i (Finset.mem_univ i)
    choose v hv using fun i => (frameCost_zero (g i)).mp (e i)
    refine ⟨fun i => fromSU3 (v i), ?_⟩
    funext i
    change suEmbed (asSU3 (fromSU3 (v i))) = g i
    have ee : asSU3 (fromSU3 (v i)) = v i := by apply Subtype.ext; rfl
    rw [ee, hv i]
  · rintro ⟨u,rfl⟩
    apply Finset.sum_eq_zero
    intro i _
    apply (frameCost_zero _).mpr
    exact ⟨asSU3 (u i), rfl⟩

theorem actual_links (f : FiveLinks n → ℂ) (hf : Continuous f) :
    Tendsto (fun K : ℝ => average (probabilityHaar (FiveLinks n)) totalCost K f) atTop
      (𝓝 (∫ u : Grid n, f (embedGrid u) ∂prior su n)) := by
  letI : (prior su n).IsMulLeftInvariant := by unfold prior; infer_instance
  have hc : Continuous (totalCost (E:=Site n × Axis)) := by
    apply continuous_finsetSum
    intro i _
    exact frameCost_continuous.comp (continuous_apply i)
  apply subgroup_average _ _ embedGridHom embedGrid_continuous totalCost hc
    (fun u => Finset.sum_nonneg fun _ _ => frameCost_nonneg _) cost_zeros ?_ f hf
  intro g h
  exact Finset.sum_congr rfl fun i _ => frameCost_right (g i) (asSU3 (h i))

theorem travel_continuous (w : Walk) (x : Site n) : Continuous (fun A : FiveLinks n => travel A x w) := by
  induction w generalizing x with
  | nil => exact continuous_const
  | cons d w ih =>
    simp only [travel]
    apply Continuous.mul _ (ih _)
    unfold Step.read
    split <;> fun_prop

theorem bareFive_continuous (β : ℝ) : Continuous (bareFive (n:=n) β) := by
  unfold bareFive normalized5 faceValue
  have ht (p : Face (Per n)) : Continuous (fun A : FiveLinks n => travel A p.1 (square (p.2.val.1) (p.2.val.2))) := travel_continuous _ _
  apply Real.continuous_exp.comp
  apply continuous_const.mul
  apply continuous_finsetSum
  intro p _
  have hv := continuous_subtype_val.comp (ht p)
  fun_prop

theorem softDensity_continuous (R : Regulator n F) (V : Matrix (Flavor F) (Flavor F) ℂ) :
    Continuous (softDensity R V) := by
  unfold softDensity
  exact (Complex.continuous_ofReal.comp (bareFive_continuous (5*R.β/3))).smul
    (continuous_gauss.comp (softKernel_continuous R (V * MatrixModel.Grassmann.masses R * star V)))

def reading (R : Regulator n F) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (X : FiveLinks n → Fields n F) (A : FiveLinks n) : ℂ := ber _ (softDensity R V A * X A)

theorem reading_continuous (R : Regulator n F) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (X : FiveLinks n → Fields n F) (hX : Continuous X) : Continuous (reading R V X) := by
  exact continuous_ber.comp ((softDensity_continuous R V).mul hX)

theorem actual_soft_limit (R : Regulator n F) (V : Matrix (Flavor F) (Flavor F) ℂ)
    (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ) (x : Insertion n F)
    (X : FiveLinks n → Fields n F) (hX : Continuous X)
    (hmatch : ∀ u, X (embedGrid u) = MatrixModel.Grassmann.transport V (x u)) :
    Tendsto (fun K : ℝ => average (probabilityHaar (FiveLinks n)) totalCost K (reading R V X)) atTop (𝓝 (R.raw x)) := by
  have h := actual_links (reading R V X) (reading_continuous R V X hX)
  have he : (∫ u : Grid n, reading R V X (embedGrid u) ∂prior su n) = R.raw x := by
    change (∫ u : Grid n, ber _ (softDensity R V (embedGrid u) * X (embedGrid u)) ∂prior su n) = _
    simp_rw [hmatch, density_match R V hV]
    rfl
  rw [he] at h
  exact h

theorem actual_soft_ratio (R : Regulator n F) (hZ : R.Z ≠ 0)
    (V : Matrix (Flavor F) (Flavor F) ℂ) (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ)
    (x : Insertion n F) (X : FiveLinks n → Fields n F) (hX : Continuous X)
    (hmatch : ∀ u, X (embedGrid u) = MatrixModel.Grassmann.transport V (x u)) :
    (∀ᶠ K : ℝ in atTop, average (probabilityHaar (FiveLinks n)) totalCost K (reading R V (fun _ => 1)) ≠ 0) ∧
    Tendsto (fun K : ℝ => average (probabilityHaar (FiveLinks n)) totalCost K (reading R V X) /
      average (probabilityHaar (FiveLinks n)) totalCost K (reading R V (fun _ => 1))) atTop (𝓝 (R.average x)) := by
  have hn := actual_soft_limit R V hV x X hX hmatch
  have hd : Tendsto (fun K : ℝ => average (probabilityHaar (FiveLinks n)) totalCost K (reading R V (fun _ => 1))) atTop (𝓝 R.Z) := by
    exact actual_soft_limit R V hV 1 (fun _ => 1) continuous_const (by intro u; simp [MatrixModel.Grassmann.transport])
  refine ⟨hd.eventually_ne hZ, ?_⟩
  have h := hn.div hd hZ
  change Tendsto (fun K : ℝ => average (probabilityHaar (FiveLinks n)) totalCost K (reading R V X) /
      average (probabilityHaar (FiveLinks n)) totalCost K (reading R V (fun _ => 1))) atTop (𝓝 (R.raw x / R.Z)) at h
  have he : R.raw x / R.Z = R.average x := by
    change R.raw x / R.Z = R.Z⁻¹ * R.raw x
    exact div_eq_inv_mul _ _
  rw [← he]
  exact h

#print axioms actual_soft_ratio
#print axioms actual_soft_limit
#print axioms actual_links
#print axioms cost_zeros
#print axioms density_match
#print axioms softKernel_embed
end MatrixModel.Soft
