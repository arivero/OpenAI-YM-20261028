import MatrixModel.Soft
import Mathlib.Analysis.Complex.Tietze
open Filter MeasureTheory YM YM.QCD YM.QCD.Lat YM.QCD.Grass YM.Massive YM.Lattice YM.Wilson
open HeavyQuark.Frames ChiralMass.Stiffness MatrixModel.FrameLaw MatrixModel.Soft
open scoped Topology BigOperators ChiralMass.Stiffness
noncomputable section
namespace MatrixModel.SoftExtension
variable {n : Side} {F : ℕ}

theorem embedGrid_injective : Function.Injective (embedGrid (n:=n)) := by
  intro a b hab
  funext e
  apply su.mat_injective
  have he := congrFun hab e
  have hh : asSU3 (a e) = asSU3 (b e) := suEmbed_injective he
  exact congrArg (fun z : SU3 => z.1) hh

theorem embedGrid_closed : Topology.IsClosedEmbedding (embedGrid (n:=n)) :=
  embedGrid_continuous.isClosedEmbedding embedGrid_injective

theorem exists_extension (V : Matrix (Flavor F) (Flavor F) ℂ) (x : Insertion n F) :
    ∃ X : FiveLinks n → Fields n F, Continuous X ∧
      ∀ u, X (embedGrid u) = MatrixModel.Grassmann.transport V (x u) := by
  letI : TietzeExtension (Fields n F) := TietzeExtension.of_tvs ℂ
  let f : C(Grid n, Fields n F) := ⟨fun u => MatrixModel.Grassmann.transport V (x u),
    (MatrixModel.Grassmann.transport V).toLinearMap.continuous_of_finiteDimensional.comp x.continuous⟩
  obtain ⟨X,hX⟩ := f.exists_extension embedGrid_closed
  refine ⟨X,X.continuous,?_⟩
  intro u
  exact congrArg (fun z : C(Grid n, Fields n F) => z u) hX

theorem exists_extension_soft_ratio (R : Regulator n F) (hZ : R.Z ≠ 0)
    (V : Matrix (Flavor F) (Flavor F) ℂ) (hV : V ∈ Matrix.unitaryGroup (Flavor F) ℂ)
    (x : Insertion n F) :
    ∃ X : FiveLinks n → Fields n F, Continuous X ∧
      (∀ u, X (embedGrid u) = MatrixModel.Grassmann.transport V (x u)) ∧
      (∀ᶠ K : ℝ in atTop, average (probabilityHaar (FiveLinks n)) totalCost K (reading R V (fun _ => 1)) ≠ 0) ∧
      Tendsto (fun K : ℝ => average (probabilityHaar (FiveLinks n)) totalCost K (reading R V X) /
        average (probabilityHaar (FiveLinks n)) totalCost K (reading R V (fun _ => 1))) atTop (𝓝 (R.average x)) := by
  obtain ⟨X,hX,hm⟩ := exists_extension V x
  exact ⟨X,hX,hm,actual_soft_ratio R hZ V hV x X hX hm⟩

#print axioms exists_extension_soft_ratio
end MatrixModel.SoftExtension
