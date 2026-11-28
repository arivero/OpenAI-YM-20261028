import MatrixModel.Continuum
import MatrixModel.SoftExtension
import MatrixModel.Spectators

/-! On the actual selected continuum history: above-cutoff heavy families
and finite positive Higgs stiffness on the full five-color link space. -/
set_option autoImplicit false
noncomputable section
namespace MatrixModel.Extension
open YM YM.Massive YM.QCD YM.QCD.Lat YM.Lattice Filter MeasureTheory
open FrameLaw ChiralMass.Stiffness
open scoped Topology ChiralMass.Stiffness

variable {n : Side}

def softRead (R : Regulator n 6) (K : ℝ) (X : FiveLinks n → YM.QCD.Lat.Fields n 6) : ℂ :=
  average (probabilityHaar (FiveLinks n)) totalCost K (Soft.reading R rot X) /
  average (probabilityHaar (FiveLinks n)) totalCost K (Soft.reading R rot (fun _ => 1))

def SoftRows (C : Sequence) : Prop :=
  ∀ (m : ℕ → ℕ) (x : ∀ i, Fin (m i) → Insertion (C.S.side (C.R i) (C.N i)) 6)
    (ε : ℕ → ℝ), (∀ i, 0 < ε i) →
    ∃ (X : ∀ i, Fin (m i) → FiveLinks (C.S.side (C.R i) (C.N i)) →
          YM.QCD.Lat.Fields (C.S.side (C.R i) (C.N i)) 6)
      (K : ℕ → ℝ), Tendsto K atTop atTop ∧ ∀ i : ℕ,
      (i : ℝ) + 1 ≤ K i ∧
      average (probabilityHaar (FiveLinks (C.S.side (C.R i) (C.N i)))) totalCost (K i)
        (Soft.reading (C.A i).regulator rot (fun _ => 1)) ≠ 0 ∧ ∀ j,
      Continuous (X i j) ∧
      (∀ u, X i j (Soft.embedGrid u) = Grassmann.transport rot (x i j u)) ∧
      dist (softRead (C.A i).regulator (K i) (X i j)) ((C.A i).regulator.average (x i j)) < ε i

def AdditionalFamilies (C : Sequence) : Prop :=
  ∀ i k (u : ℕ → Fin (2*k) → ℝ), (∀ t f, 0 < u t f) →
    (∀ f, Tendsto (fun t => u t f) atTop atTop) →
    ∀ x : Insertion _ 6, let R := (C.A i).regulator
      (∀ᶠ t in atTop, Spectators.actualRaw R 1 (u t) ≠ 0) ∧
      Tendsto (fun t => Spectators.actualRaw R x (u t) / Spectators.actualRaw R 1 (u t))
        atTop (𝓝 (R.average x))

theorem softRows_of_nonzero (C : Sequence) (hZ : ∀ i, (C.A i).regulator.Z ≠ 0) :
    SoftRows C := by
  intro m x err herr
  choose X hx using fun i j => SoftExtension.exists_extension rot (x i j)
  have row (i : ℕ) : ∃ K : ℝ, (i:ℝ)+1 ≤ K ∧
      average (probabilityHaar (FiveLinks (C.S.side (C.R i) (C.N i)))) totalCost K
        (Soft.reading (C.A i).regulator rot (fun _ => 1)) ≠ 0 ∧
      ∀ j, dist (softRead (C.A i).regulator K (X i j)) ((C.A i).regulator.average (x i j)) < err i := by
    let R := (C.A i).regulator
    have each (j) := (Soft.actual_soft_ratio R (hZ i) rot rot_unitary (x i j)
      (X i j) (hx i j).1 (hx i j).2).2
    have he (j) : ∀ᶠ K : ℝ in atTop,
        dist (softRead R K (X i j)) (R.average (x i j)) < err i :=
      Metric.tendsto_nhds.mp (each j) _ (herr i)
    have hd := (Soft.actual_soft_ratio R (hZ i) rot rot_unitary 1 (fun _ => 1)
      continuous_const (by intro u; simp [Grassmann.transport])).1
    exact ((eventually_ge_atTop ((i:ℝ)+1)).and (hd.and (Filter.eventually_all.mpr he))).exists
  choose K hK using row
  refine ⟨X,K,tendsto_atTop_mono (fun i : ℕ => le_trans (by linarith : (i:ℝ) ≤ i+1)
    (hK i).1) tendsto_natCast_atTop_atTop,?_⟩
  exact fun i => ⟨(hK i).1,(hK i).2.1,fun j => ⟨(hx i j).1,(hx i j).2,(hK i).2.2 j⟩⟩

theorem additional_of_nonzero (C : Sequence) (hZ : ∀ i, (C.A i).regulator.Z ≠ 0) :
    AdditionalFamilies C := by
  intro i k u hp hGrow x
  apply Spectators.actual_normalized_limit _ (hZ i) x u (fun t f => (hp t f).ne')
  apply tendsto_pi_nhds.mpr
  intro f
  have h : Tendsto (fun t => (u t f)⁻¹) atTop (𝓝 0) := (hGrow f).inv_tendsto_atTop
  simpa only [Function.comp_def,Complex.ofReal_inv,Complex.ofReal_zero,Pi.zero_apply] using
    (Complex.continuous_ofReal.continuousAt.tendsto.comp h)

def WithRegulators (β ε : ℝ) : Prop :=
  ∃ (C : Sequence) (P : Calibration C) (F : YM.Massive.Fields) (m : MassFields)
    (s : Signals) (B : Bases F) (T : Momentum F) (S : YM.Massive.Fields.Kernel F)
    (V : Vacua F), ContinuumData P F m s B T S V β ε ∧ FramedScaling P F S ∧
    SoftRows C ∧ AdditionalFamilies C ∧
    (∀ N (_two : 2 ≤ N) (three : N ≤ 3),
      (upMatrix three s.bMass).transpose = upMatrix three s.bMass ∧
      ¬ Commute (upMatrix three (squared s.bMass)) (downMatrix three (squared s.bMass)))

open scoped ComplexOrder in
theorem continuum_with_matrix_regulators :
    ∀ ε : ℝ, 0 < ε → ∀ᶠ β in atTop, WithRegulators β ε := by
  intro ε hε
  filter_upwards [two_frame_continuum ε hε] with β h
  obtain ⟨C,P,F,m,s,B,T,S,V,data,scaling,normal,texture⟩ := h
  have hZ (i) : (C.A i).regulator.Z ≠ 0 := by
    rw [← FrameLaw.framed_partition (C.A i).regulator rot rot_unitary]
    exact (normal i).1.ne'
  exact ⟨C,P,F,m,s,B,T,S,V,data,scaling,softRows_of_nonzero C hZ,
    additional_of_nonzero C hZ,texture⟩

end MatrixModel.Extension
#print axioms MatrixModel.Extension.softRows_of_nonzero
#print axioms MatrixModel.Extension.continuum_with_matrix_regulators
