import HeavyQuark.Wilson
import HeavyQuark.SpecialUnitary

set_option autoImplicit false
noncomputable section
namespace HeavyQuark
open YangMills MeasureTheory Filter
open scoped Topology BigOperators Distributions

variable {g : GaugeGroup} (C : WilsonFamily g)

def heavyMoment {f : ℕ} (u : Fin f → ℝ) (N p : ℕ) {n : ℕ}
    (v : Fin n → C.Token) (x : Fin n → Site (C.period p*C.denominator N)) : ℂ :=
  seaExpectation (wilsonLaw g _ (C.beta N p) C.haar) wilsonDirac u
    (fun U => ∏ i, C.insertion N p (v i) (x i) U)

def heavySmear {f : ℕ} (u : Fin f → ℝ) (N p : ℕ) {n : ℕ}
    (v : Fin n → C.Token) (t : WilsonFamily.SeparatedTest n) : ℂ :=
  (C.mesh N : ℂ)^(4*n) * ∑ x : Fin n → Site (C.period p*C.denominator N),
    t (WithLp.toLp 2 fun i => C.place N p (x i)) * heavyMoment C u N p v x

theorem heavy_moment_limit (reg : WilsonRegularity C) {f n : ℕ}
    (u : ℕ → Fin f → ℝ) (hu : ∀ j, Tendsto (fun k => u k j) atTop atTop)
    (N p : ℕ) (v : Fin n → C.Token) (x : Fin n → Site (C.period p*C.denominator N)) :
    Tendsto (fun k => heavyMoment C (u k) N p v x) atTop
      (𝓝 (C.finiteMoment N p v x)) := by
  exact finite_wilson_expectation C _ _ _ (continuous_finsetProd _ fun i _ =>
    reg.continuous N p (v i) (x i)) u hu

theorem heavy_smear_limit (reg : WilsonRegularity C) {f n : ℕ}
    (u : ℕ → Fin f → ℝ) (hu : ∀ j, Tendsto (fun k => u k j) atTop atTop)
    (N p : ℕ) (v : Fin n → C.Token) (t : WilsonFamily.SeparatedTest n) :
    Tendsto (fun k => heavySmear C (u k) N p v t) atTop (𝓝 (C.smear N p v t)) := by
  unfold heavySmear WilsonFamily.smear
  apply Tendsto.const_mul
  apply tendsto_finsetSum
  intro x _
  exact (heavy_moment_limit C reg u hu N p v x).const_mul _

/-- The mass limit first, then exactly the full fixed-volume mesh limit and
the volume refinement of the public pure hierarchy. The same intermediate
limits work for every route along which all sea masses diverge. -/
def Ordered {g : GaugeGroup} (C : WilsonFamily g) (nf : ℕ) (order : ℕ → ℕ)
    (T : Hierarchy C) : Prop :=
  ∀ n (v : Fin n → C.Token) (t : WilsonFamily.SeparatedTest n),
    (∀ᶠ k : ℕ in atTop, C.suitable (order k) t) ∧
    ∃ row : ℕ → ℂ,
      (∀ p, C.suitable p t →
        (∀ (N : ℕ) (u : ℕ → Fin nf → ℝ),
          (∀ j, Tendsto (fun k => u k j) atTop atTop) →
            Tendsto (fun k => heavySmear C (u k) N p v t) atTop (𝓝 (C.smear N p v t))) ∧
        Tendsto (fun N => C.smear N p v t) atTop (𝓝 (row p))) ∧
      Tendsto (fun k => row (order k)) atTop
        (𝓝 (∫ x, t x * T.correlation none (T.project ∘ v) x))

theorem ordered_of_pure (reg : WilsonRegularity C) {order : ℕ → ℕ}
    (T : Hierarchy C) (pure : T.Properties order) (nf : ℕ) :
    Ordered C nf order T := by
  intro n v t
  obtain ⟨suitable,row,mesh,volumeLimit⟩ := pure.wilson n v t
  exact ⟨suitable,row,fun p hp => ⟨fun N u hu => heavy_smear_limit C reg u hu N p v t,
    mesh p hp⟩,volumeLimit⟩

theorem every_su_ordered (m nf : ℕ) :
    ∃ C : WilsonFamily (ReviewSUN.suN m), WilsonRegularity C ∧
      ∀ p : ℕ → ℕ, StrictMono p → ∃ q : ℕ → ℕ, StrictMono q ∧
        ∃ T : Hierarchy C, T.Properties (p ∘ q) ∧ Ordered C nf (p ∘ q) T := by
  obtain ⟨C,reg,h⟩ := ReviewSUN.suNTheory m
  refine ⟨C,reg,?_⟩
  intro p hp
  obtain ⟨q,hq,T,pure⟩ := h p hp
  exact ⟨q,hq,T,pure,ordered_of_pure C reg T pure nf⟩

end HeavyQuark
#print axioms HeavyQuark.heavy_smear_limit
#print axioms HeavyQuark.every_su_ordered
