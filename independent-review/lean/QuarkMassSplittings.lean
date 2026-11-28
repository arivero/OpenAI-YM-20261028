import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith

/-! Exact arithmetic for the independent review of the calibrated mass estimates.
The hypotheses on the reference readings and their errors come from the
two manuscripts' Proposition 108.1. The small-component envelope is 40 s ≤ r.
The continuum construction supplying these hypotheses is outside this file. -/

set_option autoImplicit false

namespace QuarkMassSplittings

/-- Three unrescaled off-diagonal PCAC sums determine the masses.
The first mass is zero exactly at x + y = z. -/
theorem threeFlavor {u d s x y z : ℝ}
    (hud : u + d = x) (hus : u + s = y) (hds : d + s = z) :
    u = (x + y - z) / 2 ∧ d = (x + z - y) / 2 ∧
    s = (y + z - x) / 2 ∧ (u = 0 ↔ x + y = z) := by
  refine ⟨by linarith, by linarith, by linarith, ?_⟩
  constructor <;> intro h <;> linarith

/-- October's endpoint error about the lightest reference reading is at
most 3δ/2. The heaviest fit uses the 16 reading minus that fitted mass. -/
theorem octoberRatio {r s t δ light heavy fitLight edge16 : ℝ}
    (hs : 0 < s) (hscale : 40 * s ≤ r) (hstep : t ≤ s)
    (hlight : r / 2 - 5 * t / 2 - s / 8 ≤ light)
    (hheavy : heavy ≤ r / 2 + 5 * t / 2 + s / 8)
    (hδ : δ ≤ s / 40) (hfit : |fitLight| ≤ 3 * δ / 2)
    (hedge : |edge16| ≤ δ) :
    0 < light + fitLight ∧
      (heavy + edge16 - fitLight) / (light + fitLight) ≤ 1815 / 1387 := by
  obtain ⟨hfitLo, _⟩ := abs_le.mp hfit
  obtain ⟨_, hedgeHi⟩ := abs_le.mp hedge
  have hpos : 0 < light + fitLight := by linarith
  refine ⟨hpos, (div_le_iff₀ hpos).2 ?_⟩
  linarith

/-- The 15 edge residuals in November's all-pairs fit divide into the
shared light-heavy edge, four edges at each endpoint, and six at neither.
Each endpoint's raw fit error has coefficient 1/5 on its incident edges
and -1/20 on the others. -/
theorem novemberRatio {r s t δ light heavy shared atLight atHeavy neither : ℝ}
    (hs : 0 < s) (hscale : 40 * s ≤ r) (hstep : t ≤ s)
    (hlight : r / 2 - 5 * t / 2 - s / 8 ≤ light)
    (hheavy : heavy ≤ r / 2 + 5 * t / 2 + s / 8)
    (hδ : δ ≤ s / 400)
    (hshared : |shared| ≤ δ) (hL : |atLight| ≤ 4 * δ)
    (hH : |atHeavy| ≤ 4 * δ) (hN : |neither| ≤ 6 * δ) :
    let mLight := light + (shared + atLight) / 5 - (atHeavy + neither) / 20
    let mHeavy := heavy + (shared + atHeavy) / 5 - (atLight + neither) / 20
    0 < mLight ∧ mHeavy / mLight ≤ 18101 / 13897 := by
  dsimp only
  obtain ⟨hsharedLo, _⟩ := abs_le.mp hshared
  obtain ⟨hatLightLo, _⟩ := abs_le.mp hL
  obtain ⟨_, hatHeavyHi⟩ := abs_le.mp hH
  obtain ⟨_, hneitherHi⟩ := abs_le.mp hN
  have hpos : 0 < light + (shared + atLight) / 5 - (atHeavy + neither) / 20 := by
    linarith
  refine ⟨hpos, (div_le_iff₀ hpos).2 ?_⟩
  linarith

end QuarkMassSplittings
