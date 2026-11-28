import Tenfold.Bands
import Tenfold.Interface
import Tenfold.Head

set_option autoImplicit false
namespace Tenfold
open YM.Massive Filter

/-- Bounds on all fifteen signed differences in the calibrated axial fit. -/
def OnScale (τ : ℝ) (s : Signals) : Prop :=
  ∀ i j : Fin 6, i < j →
    2 * τ * ((j.val : ℝ) - i.val) ≤ s.bMass j - s.bMass i ∧
    s.bMass j - s.bMass i ≤ 20 * τ * ((j.val : ℝ) - i.val)

theorem onScale_of_reference {C : Sequence} {u : Fin 6 → ℝ} {q : ℝ}
    (service : C.Service u (q / 16))
    (gaps : ∀ i j : Fin 6, i < j →
      (q/5) * ((j.val : ℝ) - i.val) ≤ u j-u i ∧
      u j-u i ≤ (11*q/10) * ((j.val : ℝ) - i.val)) :
    ∀ s : Signals, s.Read C → s.Masses → OnScale (q/16) s := by
  intro s read fitted i j hij
  have hp : 0 < q := by linarith only [service.margin]
  have hd : 0 < (j.val:ℝ) - i.val := sub_pos.mpr (by exact_mod_cast hij)
  have hprod := mul_pos hp hd
  obtain ⟨lo,hi⟩ := gaps i j hij
  have hspan : 0 < u j-u i := (mul_pos (by linarith only [hp] : 0<q/5) hd).trans_le lo
  obtain ⟨mlo,mhi⟩ := fitted_pair_band C u (q/16) service s read fitted i j hspan
  constructor <;> nlinarith only [lo, hi, mlo, mhi, hprod]

/-- Both witnesses are built at exactly the same β and calibration tolerance.
The parameter in this definition rescales the positive construction key;
the nominal splitting budget is quadratic in that key. -/
def TwinReady (factor β ε : ℝ) : Prop :=
  ∃ τ : ℝ, 0 < τ ∧
    Ready β ε (OnScale (τ / factor^2)) ∧ Ready β ε (OnScale τ)

/-- The reference center is common to both theories; the actual mean has
the smaller error budget belonging to its own split size. -/
def Centered (center τ : ℝ) (s : Signals) : Prop :=
  OnScale τ s ∧ |mean6 s.bMass - center| ≤ τ

theorem centered_of_reference {C : Sequence} {u : Fin 6 → ℝ} {q center : ℝ}
    (service : C.Service u (q/16))
    (gaps : ∀ i j : Fin 6, i < j →
      (q/5)*((j.val:ℝ)-i.val) ≤ u j-u i ∧
      u j-u i ≤ (11*q/10)*((j.val:ℝ)-i.val))
    (mean : |mean6 u-center| ≤ q/64) :
    ∀ s : Signals, s.Read C → s.Masses → Centered center (q/16) s := by
  have hp : 0<q := by linarith only [service.margin]
  have h01 := gaps 0 1 (by decide)
  norm_num at h01
  intro s read fitted
  refine ⟨onScale_of_reference service gaps s read fitted, ?_⟩
  apply fitted_mean_bound C u q center service s read fitted ?_ mean
  constructor <;> linarith only [h01.1, h01.2, hp]

def CommonAt (factor β ε center : ℝ) : Prop :=
  ∃ τ : ℝ, 0 < τ ∧ 128*τ ≤ center ∧
    Ready β ε (Centered center (τ/factor^2)) ∧ Ready β ε (Centered center τ)

/-- Both coupling-independent stage constants precede the large-β limit. -/
def CommonFamily (factor ε : ℝ) : Prop :=
  ∃ amplitude θ : ℝ, 0 < amplitude ∧
    ∀ᶠ β : ℝ in atTop, CommonAt factor β ε (amplitude * kernelMassShape θ β)

theorem Ready.mono {β ε : ℝ} {p q : Signals → Prop}
    (h : Ready β ε p) (f : ∀ s, p s → q s) : Ready β ε q := by
  obtain ⟨C,cal,bound,rest⟩ := h
  exact ⟨C,cal,fun s r m => f s (bound s r m),rest⟩

theorem CommonFamily.twins {factor ε : ℝ} (h : CommonFamily factor ε) :
    ∀ᶠ β : ℝ in atTop, TwinReady factor β ε := by
  obtain ⟨A,t,_,fam⟩ := h
  filter_upwards [fam] with β hβ
  obtain ⟨τ,hτ,_,hs,hw⟩ := hβ
  exact ⟨τ,hτ,hs.mono (fun _ h => h.1),hw.mono (fun _ h => h.1)⟩

end Tenfold
