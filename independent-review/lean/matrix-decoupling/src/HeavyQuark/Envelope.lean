import WilsonBridge
import HeavyQuark.Wilson
import Mathlib
open YangMills Filter Finset
open scoped BigOperators Topology
set_option maxHeartbeats 400000
noncomputable section
namespace HeavyQuark
variable {g : GaugeGroup} (C : YM.Family g.core)

def coordSize (d : ℕ) (v : C.label d) : ℝ := ∑ i, ‖v i‖

theorem finite_degree_envelope (N p : ℕ) :
    ∃ H : ℝ, 1 ≤ H ∧ ∀ (d : ℕ), d ≤ N → ∀ (v : C.label d)
      (x : YM.Lattice.Site (C.side N p)) (U : YM.Wilson.Config g.core (C.side N p)),
      ‖C.O N p v x U‖ ≤ H * coordSize C d v := by
  classical
  let J := (Σ d : Fin (N+1), (C.labels.level d.val).Index) × YM.Lattice.Site (C.side N p)
  have bounds (j : J) : ∃ K : ℝ, ∀ U : YM.Wilson.Config g.core (C.side N p),
      ‖C.O N p (Pi.single j.1.2 1) j.2 U‖ ≤ K := by
    obtain ⟨K,hK⟩ := isCompact_univ.exists_bound_of_continuousOn
      (C.continuousO N p j.1.1.val (Pi.single j.1.2 1) j.2).continuousOn
    exact ⟨K, fun U => hK U (Set.mem_univ _)⟩
  choose K hK using bounds
  let H : ℝ := 1 + ∑ j : J, |K j|
  have hH : 1 ≤ H := by
    dsimp [H]
    have h := Finset.sum_nonneg (s := Finset.univ) (f := fun j : J => |K j|)
      (fun j _ => abs_nonneg _)
    linarith
  refine ⟨H,hH,?_⟩
  intro d hd v x U
  have hbase (i : (C.labels.level d).Index) : ‖C.O N p (Pi.single i 1) x U‖ ≤ H := by
    let j : J := (⟨⟨d,by omega⟩,i⟩,x)
    have hk := hK j U
    have hsum : |K j| ≤ ∑ k : J, |K k| :=
      Finset.single_le_sum (f := fun k : J => |K k|) (fun k _ => abs_nonneg _) (Finset.mem_univ j)
    have h := le_abs_self (K j)
    dsimp [j] at hk
    dsimp [H]
    linarith
  let L := IsLinearMap.mk' (fun v : C.label d => C.O N p v x) (C.linearO N p d x)
  have hv : v = ∑ i, v i • Pi.single i (1:ℂ) := by
    funext k
    simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Pi.single_apply]
    simp
  have hlinear : C.O N p v x U = ∑ i, v i * C.O N p (Pi.single i 1) x U := by
    calc
      C.O N p v x U = L v U := rfl
      _ = L (∑ i, v i • Pi.single i (1:ℂ)) U := congrArg (fun w => L w U) hv
      _ = _ := by
        simp only [map_sum, map_smul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
        rfl
  calc
    ‖C.O N p v x U‖ = ‖∑ i, v i * C.O N p (Pi.single i 1) x U‖ := congrArg norm hlinear
    _ ≤ ∑ i, ‖v i‖ * ‖C.O N p (Pi.single i 1) x U‖ := by
      simpa [norm_mul] using (norm_sum_le (Finset.univ) (fun i => v i * C.O N p (Pi.single i 1) x U))
    _ ≤ ∑ i, ‖v i‖ * H := by
      apply Finset.sum_le_sum
      intro i _
      exact mul_le_mul_of_nonneg_left (hbase i) (norm_nonneg _)
    _ = H * coordSize C d v := by
      unfold coordSize
      rw [← Finset.sum_mul, mul_comm]
#print axioms finite_degree_envelope
end HeavyQuark
