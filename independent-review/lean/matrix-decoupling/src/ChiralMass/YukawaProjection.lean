import ChiralMass.FamilyReadout
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Complex.RealDeriv

/-! The two local Yukawa coordinates of a first Higgs jet. For every input
Fock operator B, not necessarily a Yukawa operator, extract two CAR legs, read
the vacuum diagonal, and symmetrize the up tensor. The entry norm is uniform
in the lattice size and in the number of generations. -/
set_option autoImplicit false
set_option maxHeartbeats 550000
set_option linter.unusedSectionVars false
noncomputable section
namespace ChiralMass.YukawaProjection
open YM YM.Lattice YM.CF YM.CF.SU YM.CF.Fock ChiralMass.FamilyYukawa
open scoped Matrix BigOperators Matrix.Norms.L2Operator
attribute [local instance] YM.CF.opCStarAlgebra

@[ext] structure Texture (n : ℕ) where
  up : Op (Fin n)
  down : Op (Fin n)
  symmetric : upᵀ = up

instance (n : ℕ) : Zero (Texture n) := ⟨⟨0,0,Matrix.transpose_zero⟩⟩
instance (n : ℕ) : Sub (Texture n) := ⟨fun A B => ⟨A.up - B.up, A.down - B.down, by
  rw [Matrix.transpose_sub,A.symmetric,B.symmetric]⟩⟩

variable {n : ℕ} [NeZero n] {l : Side}
abbrev Jet (n : ℕ) (l : Side) := FC (ModelN n l)

private def read {ι : Type*} [LinearOrder ι] [Fintype ι]
    (legs : ι × ι) (B : FC ι) : ℂ := star (extract legs.1 legs.2 B ∅ ∅)

/-- The up symmetrization averages the two ordered external flavor labels. -/
def project (x : Site l) (B : Jet n l) : Texture n where
  up i j := (2:ℂ)⁻¹ * (read (upLegs x i j) B + read (upLegs x j i) B)
  down i j := -read (downLegs x i j) B
  symmetric := by
    ext i j
    change (2:ℂ)⁻¹ * (read (upLegs x j i) B + read (upLegs x i j) B) =
      (2:ℂ)⁻¹ * (read (upLegs x i j) B + read (upLegs x j i) B)
    rw [add_comm]

/-- A real e₅ displacement at this site only. -/
def direction (x y : Site l) : Pair.V := if y=x then Branching.e5 else 0

def physical (x : Site l) (Y : Texture n) : Jet n l :=
  createInsertion Y.up Y.down (direction x) + removeInsertion Y.up Y.down (direction x)

private theorem read_sub {ι : Type*} [LinearOrder ι] [Fintype ι]
    (legs : ι×ι) (A B : FC ι) : read legs (A-B) = read legs A-read legs B := by
  have he : extract legs.1 legs.2 (A-B) = extract legs.1 legs.2 A - extract legs.1 legs.2 B := by
    dsimp only [extract]; noncomm_ring
  simp only [read,he,Matrix.sub_apply,star_sub]

theorem project_sub (x : Site l) (A B : Jet n l) : project x (A-B) = project x A - project x B := by
  apply Texture.ext
  · ext i j
    change _ * (read _ (A-B) + read _ (A-B)) = _ * (_+_) - _ * (_+_)
    rw [read_sub,read_sub]; ring
  · ext i j
    change -read _ (A-B) = -read _ A - (-read _ B)
    rw [read_sub]; abel

theorem project_add (x : Site l) (A B : Jet n l) :
    (project x (A+B)).up = (project x A).up + (project x B).up ∧
    (project x (A+B)).down = (project x A).down + (project x B).down := by
  have he := project_sub x (A+B) B
  rw [add_sub_cancel_right] at he
  constructor
  · exact eq_add_of_sub_eq (congrArg Texture.up he).symm
  · exact eq_add_of_sub_eq (congrArg Texture.down he).symm

private theorem read_real_smul {ι : Type*} [LinearOrder ι] [Fintype ι]
    (legs : ι×ι) (r : ℝ) (B : FC ι) : read legs ((r:ℂ) • B) = (r:ℂ)*read legs B := by
  have he : extract legs.1 legs.2 ((r:ℂ) • B) = (r:ℂ) • extract legs.1 legs.2 B := by
    dsimp only [extract]
    simp only [mul_sub,sub_mul,Algebra.mul_smul_comm,Algebra.smul_mul_assoc,smul_sub,smul_add]
  unfold read
  rw [he,Matrix.smul_apply]
  simp [smul_eq_mul]

theorem project_real_smul (x : Site l) (r : ℝ) (B : Jet n l) :
    (project x ((r:ℂ) • B)).up = (r:ℂ) • (project x B).up ∧
    (project x ((r:ℂ) • B)).down = (r:ℂ) • (project x B).down := by
  constructor <;> ext i j <;> simp only [project,read_real_smul,Matrix.smul_apply,smul_eq_mul] <;> ring

/-- The extractor as a real-linear map to the pair of matrices. Its up
component is symmetric by construction, and `entry_lipschitz` gives its
uniform entrywise bound. -/
def coordinates (x : Site l) : Jet n l →ₗ[ℝ] (Op (Fin n) × Op (Fin n)) where
  toFun B := ((project x B).up, (project x B).down)
  map_add' A B := Prod.ext (project_add x A B).1 (project_add x A B).2
  map_smul' r B := by
    change ((project x (r • B)).up, (project x (r • B)).down) =
      (r • (project x B).up, r • (project x B).down)
    simp only [RCLike.real_smul_eq_coe_smul (K:=ℂ)]
    exact Prod.ext (project_real_smul x r B).1 (project_real_smul x r B).2

/-- Left inverse on the entire physical texture space, including off-diagonal entries. -/
theorem project_physical (x : Site l) (Y : Texture n) : project x (physical x Y) = Y := by
  have hu (i j : Fin n) : read (upLegs x i j) (physical x Y) = Y.up i j := by
    obtain ⟨he,_⟩ := field_readouts Y.up Y.down Y.symmetric (direction x) x i j
    change star (extract _ _ (physical x Y) ∅ ∅) = _
    simp only [physical,he,Matrix.smul_apply,Matrix.one_apply_eq,smul_eq_mul,mul_one,star_star]
    simp [direction,Branching.e5,ExTwo.basisVec]
  have hd (i j : Fin n) : read (downLegs x i j) (physical x Y) = -Y.down i j := by
    obtain ⟨_,he⟩ := field_readouts Y.up Y.down Y.symmetric (direction x) x i j
    change star (extract _ _ (physical x Y) ∅ ∅) = _
    simp only [physical,he,Matrix.smul_apply,Matrix.one_apply_eq,smul_eq_mul,mul_one,star_neg,star_star]
    simp [direction,Branching.e5,ExTwo.basisVec]
  apply Texture.ext
  · ext i j
    have hs : Y.up j i = Y.up i j := Matrix.ext_iff.mpr Y.symmetric i j
    change (2:ℂ)⁻¹ * (_+_) = _
    rw [hu,hu,hs]; ring
  · ext i j; change -read _ _ = _; rw [hd,neg_neg]

/-- Subtracting the physical vertex with the fitted texture annihilates both
Yukawa readings exactly for any Fock-valued first jet. -/
theorem remainder (x : Site l) (B : Jet n l) : project x (B - physical x (project x B)) = 0 := by
  rw [project_sub,project_physical]
  apply Texture.ext <;> exact sub_self _

def projected (x : Site l) (B : Jet n l) : Jet n l := physical x (project x B)

theorem idempotent (x : Site l) (B : Jet n l) : projected x (projected x B) = projected x B := by
  simp only [projected,project_physical]

private theorem read_norm {ι : Type*} [LinearOrder ι] [Fintype ι]
    (legs : ι×ι) (B : FC ι) : ‖read legs B‖ ≤ 4*‖B‖ := by
  unfold read; rw [norm_star]
  exact (norm_entry _ _ _).trans (norm_extract _ _ B)

/-- The constant measures each complex matrix entry, not the matrix operator
norm of a growing-dimensional texture. -/
theorem entry_lipschitz (x : Site l) (A B : Jet n l) (i j : Fin n) :
    ‖(project x A).up i j-(project x B).up i j‖ ≤ 4*‖A-B‖ ∧
    ‖(project x A).down i j-(project x B).down i j‖ ≤ 4*‖A-B‖ := by
  have hs := project_sub x A B
  have hu : (project x (A-B)).up i j = (project x A).up i j-(project x B).up i j :=
    congrArg (fun Y : Texture n => Y.up i j) hs
  have hd : (project x (A-B)).down i j = (project x A).down i j-(project x B).down i j :=
    congrArg (fun Y : Texture n => Y.down i j) hs
  rw [←hu,←hd]
  constructor
  · change ‖(2:ℂ)⁻¹ * (_+_)‖ ≤ _
    rw [norm_mul,norm_inv]
    have h := norm_add_le (read (upLegs x i j) (A-B)) (read (upLegs x j i) (A-B))
    have hi := read_norm (upLegs x i j) (A-B)
    have hj := read_norm (upLegs x j i) (A-B)
    norm_num
    linarith
  · change ‖-read _ _‖ ≤ _; rw [norm_neg]; exact read_norm _ _

/-- The arbitrary input can be the actual real derivative of any effective
interaction along the chosen site-supported Higgs direction. -/
def fromInteraction (x : Site l) (K : (Site l → Pair.V) → Jet n l) : Texture n :=
  project x (deriv (fun t : ℝ => K (fun y => (t:ℂ) • direction x y)) 0)

theorem from_derivative (x : Site l) (K : (Site l → Pair.V) → Jet n l) (B : Jet n l)
    (h : HasDerivAt (fun t : ℝ => K (fun y => (t:ℂ) • direction x y)) B 0) :
    fromInteraction x K = project x B := by rw [fromInteraction,h.deriv]

private theorem exp_smul {ι : Type*} [Fintype ι] [LinearOrder ι] (z : ℂ) (A : FC ι) :
    PhysicalYukawa.finiteExp 1 (z • A) = PhysicalYukawa.finiteExp z A := by
  unfold PhysicalYukawa.finiteExp
  apply Finset.sum_congr rfl; intro k hk
  rw [smul_pow,smul_smul,one_pow]
  congr 1; ring

private theorem exp_zero {ι : Type*} [Fintype ι] [LinearOrder ι] (A : FC ι) :
    PhysicalYukawa.finiteExp 0 A = 1 := by
  unfold PhysicalYukawa.finiteExp
  rw [Finset.sum_eq_single 0]
  · simp
  · intro j _ hj; simp [zero_pow hj]
  · simp

private theorem exp_derivative {ι : Type*} [Fintype ι] [LinearOrder ι] [Nonempty ι] (A : FC ι) :
    HasDerivAt (fun t : ℝ => PhysicalYukawa.finiteExp (t:ℂ) A) A 0 := by
  have hd (k : ℕ) : HasDerivAt (fun t : ℝ => ((t:ℂ)^k/(k.factorial:ℂ)) • A^k)
      (if k=1 then A else 0) 0 := by
    have hc := (hasDerivAt_pow k (0:ℂ)).div_const (k.factorial:ℂ)
    have hr : HasDerivAt (fun t : ℝ => (t:ℂ)^k/(k.factorial:ℂ))
        ((k:ℂ)*(0:ℂ)^(k-1)/(k.factorial:ℂ)) 0 := hc.comp_ofReal
    have H := hr.smul_const (A^k)
    cases k with
    | zero => simpa using H
    | succ k => cases k with
      | zero => simpa using H
      | succ k => simpa using H
  have he := HasDerivAt.fun_sum (u:=Finset.range (Fintype.card ι+1)) (fun k _ => hd k)
  have hm : 1 ∈ Finset.range (Fintype.card ι + 1) := by
    have hp : 0 < Fintype.card ι := Fintype.card_pos; simpa using hp
  simpa only [PhysicalYukawa.finiteExp,Finset.sum_ite_eq',hm,if_true] using he

/-- This differentiates the actual finite, normal-ordered physical source
with its two separate Fock spin blocks along H=t e₅ at the selected site. -/
theorem physical_source_hasDerivAt (x : Site l) (Y : Texture n) :
    HasDerivAt (fun t : ℝ => normalSource Y.up Y.down (fun y => (t:ℂ) • direction x y) 1)
      (physical x Y) 0 := by
  let C := createInsertion Y.up Y.down (direction x)
  let D := removeInsertion Y.up Y.down (direction x)
  have eq : (fun t : ℝ => normalSource Y.up Y.down (fun y => (t:ℂ) • direction x y) 1) =
      fun t : ℝ => PhysicalYukawa.finiteExp (t:ℂ) C * PhysicalYukawa.finiteExp (t:ℂ) D := by
    funext t
    simp only [normalSource,bivariateSource,star_one,create_rsmul,remove_rsmul,exp_smul,C,D]
  rw [eq]
  have h := (exp_derivative C).fun_mul (exp_derivative D)
  simpa only [Complex.ofReal_zero,exp_zero,Matrix.mul_one,Matrix.one_mul,physical,C,D] using h

theorem from_physical_source (x : Site l) (Y : Texture n) :
    fromInteraction x (fun H => normalSource Y.up Y.down H 1) = Y := by
  rw [from_derivative x _ _ (physical_source_hasDerivAt x Y),project_physical]

/-- Subtract the fitted normal-ordered Yukawa source with its constant
removed. An arbitrary differentiable interaction then has vanishing
projected first jet at the same site and calibrating Higgs direction. -/
theorem subtract_from_interaction (x : Site l) (K : (Site l → Pair.V) → Jet n l) (B : Jet n l)
    (h : HasDerivAt (fun t : ℝ => K (fun y => (t:ℂ) • direction x y)) B 0) :
    let Y := project x B
    fromInteraction x (fun H => K H - (normalSource Y.up Y.down H 1 - 1)) = 0 := by
  intro Y
  have hp := (physical_source_hasDerivAt x Y).sub_const (1:Jet n l)
  have hh := h.fun_sub hp
  exact (from_derivative x _ _ hh).trans (remainder x B)

end ChiralMass.YukawaProjection
#print axioms ChiralMass.YukawaProjection.project_physical
#print axioms ChiralMass.YukawaProjection.remainder
#print axioms ChiralMass.YukawaProjection.idempotent
#print axioms ChiralMass.YukawaProjection.entry_lipschitz
#print axioms ChiralMass.YukawaProjection.project_real_smul
#print axioms ChiralMass.YukawaProjection.physical_source_hasDerivAt
#print axioms ChiralMass.YukawaProjection.from_physical_source
#print axioms ChiralMass.YukawaProjection.coordinates
#print axioms ChiralMass.YukawaProjection.subtract_from_interaction
