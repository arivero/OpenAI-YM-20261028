import YM.Mistral.Orchid

set_option autoImplicit false

namespace Tenfold

open Filter Function YM.Massive
open YM.QCD.Acre.Stratum.MarchQ.Suburb.Melt.Calendar
open YM.Massive.Needle YM.Massive.Tarn YM.Massive.Patria.Gall.Onyx

/-- The finite-β output of JuneP.Saga, with a witness invariant on the same path. -/
def Ready (β ε : ℝ) (test : Signals → Prop) : Prop :=
  ∃ (C : Sequence) (P : Calibration C),
    (∀ s : Signals, s.Read C → s.Masses → test s) ∧
    0 < β ∧ C.Path β ε ∧ P.System ∧ ClosedP C P ∧
    (∀ d : ℕ, Nonempty (Cottage P d)) ∧
    (∀ d, ∃ n : YM.Lattice.Side, Injective (P.candidate d n 0)) ∧
    ∀ f : ℕ → ℕ, Tendsto f atTop atTop →
      ∃ (g : ℕ → ℕ) (Q : Choir) (T : Pollens P Q),
        StrictMono g ∧ Q.Harmony P (f ∘ g) ∧ Foil P Q T ∧
        ∃ E : YM.Intag.Sprig.Canopy P (f ∘ g) Q,
          Nonempty (YM.Sprig.Lanterns T E) ∧
          (∀ d, 8 ≤ d → Orb P Q d T) ∧
          ((swingE Q 1).range = (bits Q).range ∧
            Module.finrank ℂ (obσ 1 Q).range = 22 ∧
            Module.finrank ℂ (bits Q).range = 20) ∧
          ∃ s : Signals, s.Read C ∧ s.Masses ∧ YM.Sprig.Arbit s Q

end Tenfold
