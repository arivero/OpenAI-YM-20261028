import YM.Affina.Fit
import YM.Massive.Jasper.Source
set_option autoImplicit false
noncomputable section
open Filter YM.Massive YM.Massive.PCAC.Readout
open scoped Topology
namespace Tenfold

def mean6 (u : Fin 6 → ℝ) : ℝ :=
  (u 0 + u 1 + u 2 + u 3 + u 4 + u 5) / 6

theorem fitted_coordinate_bound (C : Sequence) (u : Fin 6 → ℝ) (τ : ℝ)
    (hC : C.Service u τ) (s : Signals) (hR : s.Read C) (hM : s.Masses)
    (i : Fin 6) : |s.bMass i - u i| ≤ 2 * (s.margin / 100) := by
  have hu (i : Fin 6) : s.rg i = u i := by
    have h := tendsto_nhds_unique (hR.reach i) (hC.tendency i)
    exact Complex.ofReal_injective h
  let Z : ComplexPairs := fun i j => (s.axial i j : ℂ)
  have hnear (i j : Fin 6) (hij : i ≠ j) :
      ‖Z i j - ((u i + u j : ℝ) : ℂ)‖ ≤ s.margin / 100 := by
    have h := hR.axialPaid i j hij
    rw [hu i, hu j] at h
    simpa only [Z, ← Complex.ofReal_sub, Complex.norm_real, Real.norm_eq_abs] using h
  let m := estimate Z
  have hsym (x : Fin 6 → ℝ) :
      Signals.loss s.axial x - Signals.loss s.axial m =
      YM.MassiveCompletion.SixFit.objective (pairRead Z) x -
      YM.MassiveCompletion.SixFit.objective (pairRead Z) m := by
    classical
    rw [← YM.Sprig.properLoss, ← YM.Sprig.properLoss]
    simp [Signals.loss, pairRead, Z, Fin.sum_univ_succ]
    ring
  have hfit : YM.MassiveCompletion.SixFit.Fit (pairRead Z) m := (fit_unique Z m).2 rfl
  have heq : s.bMass = m := by
    by_contra hn
    have h1 := hM.unique m (Ne.symm hn)
    have h2 := hfit s.bMass
    have h3 := hsym s.bMass
    have h4 := hsym m
    linarith
  rw [heq]
  exact estimate_error hnear i

theorem fitted_pair_band (C : Sequence) (u : Fin 6 → ℝ) (τ : ℝ)
    (hC : C.Service u τ) (s : Signals) (hR : s.Read C) (hM : s.Masses)
    (i j : Fin 6) (hspan : 0 < u j - u i) :
    (9/10 : ℝ) * (u j - u i) ≤ s.bMass j - s.bMass i ∧
    s.bMass j - s.bMass i ≤ (11/10 : ℝ) * (u j - u i) := by
  have hu (a : Fin 6) : s.rg a = u a :=
    Complex.ofReal_injective (tendsto_nhds_unique (hR.reach a) (hC.tendency a))
  have leftError := abs_le.mp (fitted_coordinate_bound C u τ hC s hR hM i)
  have rightError := abs_le.mp (fitted_coordinate_bound C u τ hC s hR hM j)
  have hmargin : s.margin ≤ u j - u i := by
    have hij : j ≠ i := by
      intro he
      subst j
      simp at hspan
    have h := hR.separated j i hij
    rw [hu j, hu i, abs_of_pos hspan] at h
    exact h
  constructor <;> linarith only [leftError.1,leftError.2,rightError.1,rightError.2,hmargin,hspan]

theorem fitted_mean_bound (C : Sequence) (u : Fin 6 → ℝ) (q center : ℝ)
    (hC : C.Service u (q / 16)) (s : Signals) (hR : s.Read C) (hM : s.Masses)
    (hgap : 0 < u 1 - u 0 ∧ u 1 - u 0 ≤ 11 * q / 10)
    (hmean : |mean6 u - center| ≤ q / 64) :
    |mean6 s.bMass - center| ≤ q / 16 := by
  have hu (i : Fin 6) : s.rg i = u i := by
    exact Complex.ofReal_injective (tendsto_nhds_unique (hR.reach i) (hC.tendency i))
  have hm : s.margin ≤ 11 * q / 10 := by
    have h := hR.separated 1 0 (by decide)
    rw [hu 1, hu 0, abs_of_pos hgap.1] at h
    linarith [hgap.2]
  have e0 := abs_le.mp (fitted_coordinate_bound C u (q/16) hC s hR hM 0)
  have e1 := abs_le.mp (fitted_coordinate_bound C u (q/16) hC s hR hM 1)
  have e2 := abs_le.mp (fitted_coordinate_bound C u (q/16) hC s hR hM 2)
  have e3 := abs_le.mp (fitted_coordinate_bound C u (q/16) hC s hR hM 3)
  have e4 := abs_le.mp (fitted_coordinate_bound C u (q/16) hC s hR hM 4)
  have e5 := abs_le.mp (fitted_coordinate_bound C u (q/16) hC s hR hM 5)
  have hc := abs_le.mp hmean
  unfold mean6 at hc ⊢
  apply abs_le.mpr
  constructor <;> linarith [e0.1,e0.2,e1.1,e1.2,e2.1,e2.2,e3.1,e3.2,e4.1,e4.2,e5.1,e5.2,hc.1,hc.2]

end Tenfold
