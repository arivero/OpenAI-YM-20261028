import Tenfold.Interface
import YM.Plata.Massive

set_option autoImplicit false
set_option maxHeartbeats 0

noncomputable section
namespace Tenfold

open YM YM.Massive

/-- All clauses of the public theory statement, retaining the specific mass witness. -/
def TheoryAtFor (βRef ε : ℝ) (s : Signals) : Prop :=
  ∃ (C : Sequence) (P : Calibration C) (F : Fields)
    (m : MassFields) (B : Bases F) (T : Momentum F) (S : Fields.Kernel F) (V : Vacua F),
    0 < βRef ∧
    Geometry ∧
    C.Path βRef ε ∧
    P.System ∧
    s.Read C ∧
    F.System P ∧
    Fields.Scaling S C P ∧
    Fields.Euclidean S ∧
    s.PCAC F m ∧
    s.Masses ∧
    Physics.Stress F T ∧
    Physics.Ward T S ∧
    B.Content P T ∧
    B.Comparison S ∧
    (∃ w : Continuation F, w.Produces S) ∧
    V.Decomposes S T B

theorem TheoryAtFor.forget {β ε : ℝ} {s : Signals} (h : TheoryAtFor β ε s) :
    YM.Massive.TheoryAt β ε := by
  obtain ⟨C, P, F, m, B, T, S, V, h⟩ := h
  exact ⟨C, P, F, m, s, B, T, S, V, h⟩

theorem theoryAt_iff_exists_signals (β ε : ℝ) :
    YM.Massive.TheoryAt β ε ↔ ∃ s : Signals, TheoryAtFor β ε s := by
  constructor
  · rintro ⟨C,P,F,m,s,B,T,S,V,h⟩
    exact ⟨s,C,P,F,m,B,T,S,V,h⟩
  · rintro ⟨s,h⟩
    exact h.forget

open Set Function Filter Analysis Lattice QCD QCD.Lat
open Massive.UV Massive.UV.Free Massive.Gust Massive.Tarn Massive.Tarn.Choir
open Massive.Patria.Gall Massive.Patria.Gall.Onyx Massive.Tarn.ChargeQ
open Heron Iceberg Intag.Sprig Sprig Vern MassiveTwoEstimates Mako
open YM.Sunda YM.Lobo
open Intag.Sprig.Canopy Intag.Sprig.Compass
open Massive.Bridge Massive.Bridge.Kly
open scoped Topology ContDiff BigOperators Classical Matrix ComplexOrder InnerProductSpace YM.Iceberg

/-- Carry the tested estimator on the selected path through reconstruction and vacuum selection. -/
theorem ready_theory {β ε : ℝ} {test : Signals → Prop} (h : Ready β ε test) :
    ∃ s : Signals, test s ∧ TheoryAtFor β ε s := by
  obtain ⟨C, P, keep, hβ, hC, hP, hZ, hG, hχ, data⟩ := h
  obtain ⟨g, K, T, hg, hK, hFoil, E, ⟨X⟩, ho, ⟨hD, hμ, hV⟩, s, hs, hm, H⟩ :=
    data id tendsto_id
  change K.Harmony P g at hK
  have ht := hg.tendsto_atTop
  obtain ⟨W, A, I, J⟩ :=
    Mako.tang (X := X) hFoil hK hC hP ht (fun d => Classical.choice (hG d))
      hZ.point.surge hχ hD hμ hV ho
  obtain ⟨B⟩ := A.stemP hK.h
  have R := assure E X (fun d v => (Canopy.adornV T E hC ht hP hK hFoil v _).mp)
  obtain ⟨ρ, steps⟩ := edict hK.h R (loans J hFoil hK B R)
  obtain ⟨F, hF⟩ := glossed J hFoil hK B R steps
  have N := nimbus J hFoil hK B R steps F hF hC hP ht hχ hD hμ hV hg s hs hm H hβ
  refine ⟨s, keep s hs hm, ?_⟩
  obtain ⟨V⟩ := realization N.eu (N.field.reflected timeAxis)
  obtain ⟨spread⟩ := spread_ready V N.eu N.field.increases N.field.exhaustive
  have steady := canto F N V
  obtain ⟨D, hd, -⟩ := Kly.ascent spread steady N.eu (fun p u hu => N.scaling.improper p u hu)
    N.field (fun x => (Gust.eyeP T hK.h timeAxis x).symm)
  have compare (p : spread.algebra →⋆ₐ[ℂ] ℂ) (hp : Continuous p) :
      Bases.Comparison (hops T A E I ρ F) (bloom spread steady p) := by
    have budget := zeal T ρ A.jet V spread steady N.eu (N.field.reflected timeAxis) D hd p hC hP
      ht hK
    exact epochZ J hK R _ (bloomer J hFoil hK B R steps F hF N V spread p hp)
      (given budget E) (tours budget E) F hF
  obtain ⟨vacua, hvacua⟩ := pledges spread steady N.eu (fun p u hu => N.scaling.improper p u hu)
    N.field N.content (fun x => (eyeP T hK.h timeAxis x).symm) (pathways J hFoil hK B R steps)
    N.stress (fun t v hv => N.scaling.flavor t v hv) compare
  exact ⟨_, _, _, _, _, _, _, vacua, N.βPos, SpinGeometry.geometry, N.schedule, N.chosen, N.read,
    N.field, N.scaling, N.eu, N.pc, N.masses, N.momentum, N.stress, N.content, N.comp, N.polar,
    hvacua⟩

end Tenfold

#print axioms Tenfold.TheoryAtFor.forget
#print axioms Tenfold.theoryAt_iff_exists_signals
#print axioms Tenfold.ready_theory
