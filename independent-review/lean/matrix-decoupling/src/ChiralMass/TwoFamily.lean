import ChiralMass.UVBounds

/-! Arithmetic for one and two families, including the full-rank two-family up ray. The existence of a stable
manifold of the one-loop vector field is a separate argument in the report. -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.UVBounds

def doubleX : ℝ := 61/90
def doubleDown : ℝ := gauge 2-18+(6-9/2)*doubleX

theorem two_family_coefficients :
    0 < gauge 2 ∧ upEquation 2 doubleX (2*doubleX) = 0 ∧
    doubleDown = -89/60 ∧ 12*doubleX/(6*doubleX-2*doubleDown) = 244/211 ∧
    ∃ r : ℝ, 0 < r ∧ r < 1 ∧ reducedQuartic 2 r (2*doubleX) (2*doubleX^2) = 0 := by
  refine ⟨by norm_num [gauge],by norm_num [upEquation,doubleX,gauge],
    by norm_num [doubleDown,doubleX,gauge], by norm_num [doubleDown,doubleX,gauge],?_⟩
  let f (z : ℝ) := reducedQuartic 2 z (2*doubleX) (2*doubleX^2)
  have hc : Continuous f := by unfold f reducedQuartic; fun_prop
  have h0 : f 0 < 0 := by norm_num [f,reducedQuartic,gauge,doubleX]
  have h1 : 0 < f 1 := by norm_num [f,reducedQuartic,gauge,doubleX]
  obtain ⟨r,hr,he⟩ := intermediate_value_Icc (by norm_num : (0:ℝ)≤1) hc.continuousOn
    (show 0 ∈ Set.Icc (f 0) (f 1) from ⟨h0.le,h1.le⟩)
  refine ⟨r,lt_of_le_of_ne hr.1 ?_,lt_of_le_of_ne hr.2 ?_,he⟩
  · rintro rfl
    exact h0.ne he
  · rintro rfl
    exact h1.ne' he

def twoDown : Matrix (Fin 2) (Fin 2) ℂ := !![1,Complex.I;0,2]
def twoSquare : Matrix (Fin 2) (Fin 2) ℂ := !![1,Complex.I;-Complex.I,5]
def twoReal : Matrix (Fin 2) (Fin 2) ℂ := !![1,0;0,5]

theorem two_family_mixing : twoDown.det = 2 ∧ twoDown.conjTranspose * twoDown = twoSquare ∧
    (∀ i j, twoReal i j = ((twoSquare i j).re:ℂ)) ∧
    (twoReal * twoSquare - twoSquare * twoReal) 0 1 = -4*Complex.I := by
  refine ⟨by norm_num [twoDown,Matrix.det_fin_two],?_,?_,?_⟩
  · have htwo : (starRingEnd ℂ) 2 = 2 := by
      simpa only [Nat.cast_ofNat] using map_natCast (starRingEnd ℂ) 2
    ext i j
    fin_cases i <;> fin_cases j <;>
      norm_num [twoDown,twoSquare,Matrix.mul_apply,Fin.sum_univ_two,Matrix.conjTranspose_apply,
        Complex.star_def,Complex.I_mul_I]
    rw [htwo]
    norm_num
  · intro i j
    fin_cases i <;> fin_cases j <;> norm_num [twoReal,twoSquare]
  · norm_num [twoReal,twoSquare,Matrix.mul_apply,Fin.sum_univ_two]
    ring

/-- The single-family fixed ray uses both allowed Yukawa couplings. -/
theorem one_family_coefficients :
    let x : ℝ := 119/130
    let z : ℝ := 283/780
    let q (r : ℝ) := reducedQuartic 1 r x (x^2) + 16*z*r - 8*z^2
    0 < gauge 1 ∧ 6*x-2*z=108/5-gauge 1 ∧ 7*z-(3/2)*x=18-gauge 1 ∧
    ∃ r : ℝ, 0 < r ∧ r < 1 ∧ q r=0 := by
  let x : ℝ := 119/130
  let z : ℝ := 283/780
  let q (r : ℝ) := reducedQuartic 1 r x (x^2) + 16*z*r - 8*z^2
  refine ⟨by norm_num [gauge],by norm_num [gauge],by norm_num [gauge],?_⟩
  have h0 : q 0 < 0 := by norm_num [q,x,z,reducedQuartic,gauge]
  have h1 : 0 < q 1 := by norm_num [q,x,z,reducedQuartic,gauge]
  have hc : Continuous q := by unfold q reducedQuartic; fun_prop
  obtain ⟨r,hr,he⟩ := intermediate_value_Icc (by norm_num : (0:ℝ)≤1) hc.continuousOn
    (show 0 ∈ Set.Icc (q 0) (q 1) from ⟨h0.le,h1.le⟩)
  refine ⟨r,lt_of_le_of_ne hr.1 ?_,lt_of_le_of_ne hr.2 ?_,he⟩
  · rintro rfl
    exact h0.ne he
  · rintro rfl
    exact h1.ne' he

end ChiralMass.UVBounds
#print axioms ChiralMass.UVBounds.two_family_coefficients
#print axioms ChiralMass.UVBounds.two_family_mixing

#print axioms ChiralMass.UVBounds.one_family_coefficients
