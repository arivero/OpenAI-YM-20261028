import MatrixModel.FrameLaw
import MatrixModel.Texture
import YM.Plata.Massive

/-! The same interacting six-flavor hierarchy arises from dressed colored
observables of the two-frame lattice model. All continuum properties and
finite comparisons below use one sequence, calibration and fitted mass vector. -/
set_option autoImplicit false
noncomputable section
namespace MatrixModel
open YM YM.Massive YM.Lattice YM.QCD YM.QCD.Lat Filter
open scoped Topology ComplexOrder

/-- All physical clauses of the released continuum statement on specified witnesses. -/
def ContinuumData {C : Sequence} (P : Calibration C) (F : YM.Massive.Fields)
    (m : MassFields) (s : Signals) (B : Bases F) (T : Momentum F)
    (S : YM.Massive.Fields.Kernel F) (V : Vacua F) (β ε : ℝ) : Prop :=
  0 < β ∧ Geometry ∧ C.Path β ε ∧ P.System ∧ s.Read C ∧ F.System P ∧
  YM.Massive.Fields.Scaling S C P ∧ YM.Massive.Fields.Euclidean S ∧ s.PCAC F m ∧
  s.Masses ∧ Physics.Stress F T ∧ Physics.Ward T S ∧ B.Content P T ∧ B.Comparison S ∧
  (∃ w : Continuation F, w.Produces S) ∧ V.Decomposes S T B

def framedEvaluation {C : Sequence} (P : Calibration C) {n : ℕ} (d : Fin n → ℕ)
    (u : (i : Fin n) → UV.Label (d i)) (r : Fin n → Averaging) (x : Fin n → Cover)
    (i : ℕ) (V : Matrix (Fin 6) (Fin 6) ℂ) : ℂ :=
  let R := (C.A i).regulator
  FrameLaw.framedRaw R V ((List.ofFn fun a => P.physical (r a) i (u a) (x a)).prod :
    Insertion _ 6) / FrameLaw.framedRaw R V (fun _ => 1)

def FramedScaling {C : Sequence} (P : Calibration C) (F : YM.Massive.Fields)
    (S : YM.Massive.Fields.Kernel F) : Prop :=
  ∀ V : Matrix (Fin 6) (Fin 6) ℂ, V ∈ Matrix.unitaryGroup (Fin 6) ℂ →
  ∀ n (d : Fin n → ℕ) (u : (i : Fin n) → UV.Label (d i)) (r : Fin n → Averaging)
    (K : Set (Points n)), IsCompact K → K ⊆ conf n → ∀ η : ℝ, 0 < η →
    ∀ᶠ i in atTop, ∀ x : Fin n → Cover, YM.Massive.Fields.Limit.regulatorPositions C i x ∈ K →
      ‖framedEvaluation P d u r x i V -
        S n (YM.Massive.Fields.Limit.regulatorPositions C i x)
          (fun j => F.quotient (r j) _ (u j))‖ ≤ η

theorem getFramedScaling {C : Sequence} {P : Calibration C} {F : YM.Massive.Fields}
    {S : YM.Massive.Fields.Kernel F} (hs : YM.Massive.Fields.Scaling S C P) :
    FramedScaling P F S := by
  intro V hV n d u r K hk he η hη
  simpa only [framedEvaluation, FrameLaw.framed_average _ _ hV,
    YM.Massive.Fields.Limit.evaluation] using hs.uniform n d u r K hk he η hη

def matrixTheoryAt (β ε : ℝ) : Prop :=
  ∃ (C : Sequence) (P : Calibration C) (F : YM.Massive.Fields) (m : MassFields)
    (s : Signals) (B : Bases F) (T : Momentum F) (S : YM.Massive.Fields.Kernel F)
    (V : Vacua F), ContinuumData P F m s B T S V β ε ∧ FramedScaling P F S ∧
    (∀ i, let R := (C.A i).regulator
          0 < FrameLaw.framedRaw R rot (fun _ => 1) ∧
          ∀ x : Insertion _ 6, FrameLaw.framedRaw R rot x /
            FrameLaw.framedRaw R rot (fun _ => 1) = R.average x) ∧
    (∀ N (_two : 2 ≤ N) (three : N ≤ 3),
      (upMatrix three s.bMass).transpose = upMatrix three s.bMass ∧
      ¬ Commute (upMatrix three (squared s.bMass)) (downMatrix three (squared s.bMass)))

theorem two_frame_continuum : ∀ ε : ℝ, 0 < ε → ∀ᶠ β in atTop, matrixTheoryAt β ε := by
  intro ε hε
  filter_upwards [YM.Massive.interacting_six ε hε] with β h
  obtain ⟨C,P,F,m,s,B,T,S,V,data⟩ := h
  have path := data.2.2.1
  have scaling := data.2.2.2.2.2.2.1
  have mass := data.2.2.2.2.2.2.2.2.2.1
  refine ⟨C,P,F,m,s,B,T,S,V,data,getFramedScaling scaling,?_,?_⟩
  · intro i
    let R := (C.A i).regulator
    change 0 < FrameLaw.framedRaw R rot (fun _ => 1) ∧ _
    rw [FrameLaw.framed_partition R rot rot_unitary]
    have hj := (path.normalized i).normal (le_refl (C.N i))
    rw [(path.normalized i).start] at hj
    have hz : joint ((C.A i).regulator.density : Density _ 6) = R.Z := by
      change _ = joint ⇑(R.density * 1)
      rw [mul_one]
    exact ⟨hz ▸ hj, fun x => by
      simpa only [FrameLaw.framed_partition R rot rot_unitary] using
        FrameLaw.framed_average R rot rot_unitary x⟩
  · intro N two three
    refine ⟨Matrix.diagonal_transpose _, noncommuting_mass_squares two three s.bMass ?_⟩
    intro i j h
    apply mass.distinct
    change s.bMass i ^ 2 = s.bMass j ^ 2 at h
    exact (sq_eq_sq₀ (mass.positive i).le (mass.positive j).le).mp h

end MatrixModel
#print axioms MatrixModel.getFramedScaling
#print axioms MatrixModel.two_frame_continuum
