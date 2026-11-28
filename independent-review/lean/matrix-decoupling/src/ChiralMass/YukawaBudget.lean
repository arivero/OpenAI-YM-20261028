import ChiralMass.YukawaProjection
import YM.CF.Continuum.Late

/-! An order-g physical Higgs coefficient cannot be charged to the original
vanishing remainder budget g*temp(x) on an admitted schedule. The new
projected coordinate is therefore needed even for a single matrix entry. -/
set_option autoImplicit false
set_option maxHeartbeats 350000
noncomputable section
namespace ChiralMass.YukawaBudget
open YM YM.CF YM.Lattice ChiralMass.YukawaProjection Filter
open scoped Topology Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

variable {n : ℕ} [NeZero n] {l : Side}
theorem price (x : Site l) (B : Jet n l) (i j : Fin n) :
    max ‖(project x B).up i j‖ ‖(project x B).down i j‖ ≤ 4*‖B‖ := by
  have zeroM := (coordinates (n:=n) x).map_zero
  have hu : (project x (0:Jet n l)).up i j = 0 :=
    congrArg (fun Y : Op (Fin n) × Op (Fin n) => Y.1 i j) zeroM
  have hd : (project x (0:Jet n l)).down i j = 0 :=
    congrArg (fun Y : Op (Fin n) × Op (Fin n) => Y.2 i j) zeroM
  have h := entry_lipschitz x B (0:Jet n l) i j
  exact max_le (by simpa only [hu,sub_zero] using h.1) (by simpa only [hd,sub_zero] using h.2)

theorem requires_coordinate {x sides g : ℕ → ℝ} (history : Window.AdmittedSeries x sides)
    {L : ℕ → Side} (site : ∀ t, Site (L t)) (B : ∀ t, Jet n (L t)) (i j : Fin n)
    {α : ℝ} (hα : 0<α) (hg : ∀ᶠ t in atTop, 0<g t)
    (signal : ∀ᶠ t in atTop, α*g t ≤ max ‖(project (site t) (B t)).up i j‖
      ‖(project (site t) (B t)).down i j‖) :
    ∀ᶠ t in atTop, 3*(g t*YM.Pressure.temp (x t)) < ‖B t‖ := by
  have temp : Tendsto (fun t => YM.Pressure.temp (x t)) atTop (𝓝 0) := by
    simpa only [pow_zero,one_mul] using history.oneFlag_pow_temp 0
  filter_upwards [temp.eventually_lt_const (show 0<α/12 by positivity),hg,signal] with t small gt lower
  have ht := mul_lt_mul_of_pos_right small gt
  have hp := price (site t) (B t) i j
  linarith only [ht,lower,hp]

end ChiralMass.YukawaBudget
#print axioms ChiralMass.YukawaBudget.requires_coordinate
