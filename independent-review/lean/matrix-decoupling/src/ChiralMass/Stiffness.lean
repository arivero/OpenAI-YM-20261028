import HeavyQuark.Frames

/-! Concentration of a finite lattice link weight on its stabilizer as the
Higgs stiffness tends to infinity. There is no uniform-in-volume estimate here. -/
set_option autoImplicit false
noncomputable section
namespace ChiralMass.Stiffness
open Filter MeasureTheory Set
open scoped Topology BigOperators

section Laplace
variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
  [MeasurableSpace X] [OpensMeasurableSpace X] (μ : Measure X) [IsProbabilityMeasure μ]

def weight (f : X → ℝ) (K : ℝ) (x : X) : ℝ := Real.exp (-K * f x)
def partition (f : X → ℝ) (K : ℝ) : ℝ := ∫ x, weight f K x ∂μ
def average (f : X → ℝ) (K : ℝ) (F : X → ℂ) : ℂ :=
  (partition μ f K)⁻¹ • ∫ x, weight f K x • F x ∂μ

omit [CompactSpace X] [MeasurableSpace X] [OpensMeasurableSpace X] in
private theorem contWeight {f : X → ℝ} (hf : Continuous f) (K : ℝ) :
    Continuous (weight f K) := Real.continuous_exp.comp (continuous_const.mul hf)

private theorem integrableC {E : Type*} [NormedAddCommGroup E] {F : X → E}
    (hF : Continuous F) : Integrable F μ :=
  hF.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

theorem partition_pos {f : X → ℝ} (hf : Continuous f) (K : ℝ) :
    0 < partition μ f K := integral_exp_pos (integrableC μ (contWeight hf K))

/-- A volume-dependent lower bound: the constant is the measure of a
fixed neighborhood of a zero, with no assumed positive atom there. -/
theorem partition_floor [μ.IsOpenPosMeasure] {f : X → ℝ} (hf : Continuous f)
    (x₀ : X) (h₀ : f x₀=0) {d : ℝ} (hd : 0<d) :
    ∃ c : ℝ, 0 < c ∧ ∀ K : ℝ, 0 ≤ K →
      c * Real.exp (-K * (d/2)) ≤ partition μ f K := by
  let S : Set X := {x | f x < d/2}
  have op : IsOpen S := isOpen_lt hf continuous_const
  have mem : x₀ ∈ S := by change f x₀ < d/2; rw [h₀]; positivity
  refine ⟨μ.real S, ENNReal.toReal_pos (op.measure_pos μ ⟨x₀,mem⟩).ne' (measure_ne_top μ S),?_⟩
  intro K hK
  calc
    _ = ∫ _ in S, Real.exp (-K*(d/2)) ∂μ := by simp [smul_eq_mul]
    _ ≤ ∫ x in S, weight f K x ∂μ := by
      apply setIntegral_mono_on (integrableOn_const (measure_ne_top μ S))
        (integrableC μ (contWeight hf K)).integrableOn op.measurableSet
      intro x hx
      apply Real.exp_le_exp.mpr
      exact mul_le_mul_of_nonpos_left (le_of_lt (show f x < d/2 from hx)) (neg_nonpos.mpr hK)
    _ ≤ _ := setIntegral_le_integral (integrableC μ (contWeight hf K))
      (Eventually.of_forall fun _ => (Real.exp_pos _).le)

/-- A quantitative probability tail valid at real finite K. The prefactor
depends on the finite problem and on the chosen sublevel width. -/
theorem normalized_tail [μ.IsOpenPosMeasure] {f : X → ℝ} (hf : Continuous f)
    (x₀ : X) (h₀ : f x₀=0) {d : ℝ} (hd : 0<d) :
    ∃ c : ℝ, 0<c ∧ ∀ K : ℝ, 0≤K →
      (∫ x in {x | d ≤ f x}, weight f K x ∂μ) / partition μ f K ≤
        c⁻¹ * Real.exp (-K*(d/2)) := by
  obtain ⟨c,hc,hden⟩ := partition_floor μ hf x₀ h₀ hd
  refine ⟨c,hc,?_⟩
  intro K hK
  let S : Set X := {x | d ≤ f x}
  let D := Real.exp (-K*(d/2))
  have hD : 0 < D := Real.exp_pos _
  have hZ := partition_pos μ hf K
  have denom : c*D ≤ partition μ f K := hden K hK
  have upper : (∫ x in S, weight f K x ∂μ) ≤ D*D := by
    calc
      _ ≤ ∫ _ in S, D*D ∂μ := by
        apply setIntegral_mono_on (integrableC μ (contWeight hf K)).integrableOn
          (integrableOn_const (measure_ne_top μ S))
          (isClosed_le continuous_const hf).measurableSet
        intro x hx
        dsimp [D,weight]
        rw [← Real.exp_add]
        apply Real.exp_le_exp.mpr
        nlinarith [mul_nonneg hK (sub_nonneg.mpr (show d ≤ f x from hx))]
      _ ≤ ∫ _ : X, D*D ∂μ := setIntegral_le_integral (integrable_const _)
        (Eventually.of_forall fun _ => (mul_pos hD hD).le)
      _ = _ := by simp
  apply (div_le_iff₀ hZ).mpr
  calc
    _ ≤ D*D := upper
    _ = (c⁻¹*D)*(c*D) := by field_simp [hc.ne']
    _ ≤ _ := mul_le_mul_of_nonneg_left denom (mul_nonneg (inv_nonneg.mpr hc.le) hD.le)

omit [MeasurableSpace X] [OpensMeasurableSpace X] in
private theorem near_zeros {f : X → ℝ} (hf : Continuous f) (hn : ∀ x, 0≤f x)
    {F : X → ℂ} (hF : Continuous F) {z : ℂ} (hzero : ∀ x, f x=0 → F x=z)
    {η : ℝ} (hη : 0<η) :
    ∃ d : ℝ, 0<d ∧ ∀ x, f x < d → ‖F x-z‖ ≤ η := by
  let S : Set X := {x | η ≤ ‖F x-z‖}
  have cl : IsClosed S := isClosed_le continuous_const (hF.sub continuous_const).norm
  by_cases ne : S.Nonempty
  · obtain ⟨x,hx,hmin⟩ := cl.isCompact.exists_isMinOn ne hf.continuousOn
    have hp : 0 < f x := by
      obtain h|h := (hn x).lt_or_eq
      · exact h
      have e := hzero x h.symm
      have b : η ≤ ‖F x-z‖ := hx
      rw [e,sub_self,norm_zero] at b
      linarith
    refine ⟨f x,hp,?_⟩
    intro y hy
    exact le_of_not_ge (fun h => (not_le_of_gt hy) (hmin (show y ∈ S from h)))
  · exact ⟨1,zero_lt_one,fun x _ => le_of_not_ge (fun h => ne ⟨x,h⟩)⟩

private theorem centered_average {f : X → ℝ} (hf : Continuous f) (K : ℝ)
    {F : X → ℂ} (hF : Continuous F) (z : ℂ) :
    average μ f K F-z = (partition μ f K)⁻¹ • ∫ x, weight f K x • (F x-z) ∂μ := by
  have hp := partition_pos μ hf K
  have h1 : Integrable (fun x => weight f K x • F x) μ := integrableC μ ((contWeight hf K).smul hF)
  have h2 : Integrable (fun x => weight f K x • z) μ :=
    integrableC μ ((contWeight hf K).smul (continuous_const (y:=z)))
  simp_rw [smul_sub]
  rw [integral_sub h1 h2,integral_smul_const,smul_sub,smul_smul]
  change _ = _ - ((partition μ f K)⁻¹ * partition μ f K) • z
  rw [inv_mul_cancel₀ hp.ne',one_smul]
  rfl

/-- Every continuous test constant on the zero set converges to that value
under the normalized exponential penalty. -/
theorem average_tendsto [μ.IsOpenPosMeasure] {f : X → ℝ} (hf : Continuous f)
    (hn : ∀ x, 0≤f x) (x₀ : X) (h₀ : f x₀=0)
    {F : X → ℂ} (hF : Continuous F) {z : ℂ} (hzero : ∀ x, f x=0 → F x=z) :
    Tendsto (fun K : ℝ => average μ f K F) atTop (𝓝 z) := by
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  let η := ε/2
  have hη : 0 < η := half_pos hε
  obtain ⟨d,hd,hnear⟩ := near_zeros hf hn hF hzero hη
  obtain ⟨c,hc,hden⟩ := partition_floor μ hf x₀ h₀ hd
  obtain ⟨w,_,hmax⟩ := isCompact_univ.exists_isMaxOn (show (univ : Set X).Nonempty from ⟨x₀,mem_univ _⟩)
    (hF.sub continuous_const).norm.continuousOn
  let M := ‖F w-z‖
  have hM (x : X) : ‖F x-z‖ ≤ M := hmax (mem_univ x)
  have ht : Tendsto (fun K : ℝ => Real.exp (-K*(d/2))) atTop (𝓝 0) := by
    have hab := (tendsto_id : Tendsto (fun t : ℝ => t) atTop atTop).const_mul_atTop_of_neg
      (neg_lt_zero.mpr (half_pos hd))
    exact Real.tendsto_exp_atBot.comp (hab.congr' (Eventually.of_forall fun K => by dsimp; ring))
  have hsmall : ∀ᶠ K : ℝ in atTop, M/c*Real.exp (-K*(d/2)) < η := by
    have h : Tendsto (fun K : ℝ => M/c*Real.exp (-K*(d/2))) atTop (𝓝 0) := by
      simpa using ht.const_mul (M/c)
    exact h.eventually_lt_const hη
  filter_upwards [hsmall,eventually_ge_atTop (0:ℝ)] with K hs hK
  let Z := partition μ f K
  let D := Real.exp (-K*(d/2))
  have hZ : 0 < Z := partition_pos μ hf K
  have hD : 0 < D := Real.exp_pos _
  have bin : c*D ≤ Z := hden K hK
  have point (x : X) : ‖weight f K x • (F x-z)‖ ≤ η * weight f K x + M*(D*D) := by
    rw [norm_smul,Real.norm_of_nonneg (show 0 ≤ weight f K x from (Real.exp_pos _).le)]
    by_cases hx : f x < d
    · have h1 := mul_le_mul_of_nonneg_left (hnear x hx)
        (show 0 ≤ weight f K x from (Real.exp_pos _).le)
      have h2 : 0 ≤ M*(D*D) := mul_nonneg (norm_nonneg _) (mul_nonneg hD.le hD.le)
      linarith
    · have hw : weight f K x ≤ D*D := by
        unfold D weight
        rw [← Real.exp_add]
        apply Real.exp_le_exp.mpr
        nlinarith [mul_nonneg hK (sub_nonneg.mpr (le_of_not_gt hx))]
      calc
        _ ≤ weight f K x * M := mul_le_mul_of_nonneg_left (hM x) (Real.exp_pos _).le
        _ ≤ M*(D*D) := by simpa only [mul_comm] using mul_le_mul_of_nonneg_right hw (norm_nonneg (F w-z))
        _ ≤ _ := le_add_of_nonneg_left (mul_nonneg hη.le (Real.exp_pos _).le)
  have num : ‖∫ x, weight f K x • (F x-z) ∂μ‖ ≤ η*Z + M*(D*D) := by
    apply (norm_integral_le_integral_norm _).trans
    calc
      _ ≤ ∫ x, η*weight f K x + M*(D*D) ∂μ := integral_mono
        (integrableC μ ((contWeight hf K).smul (hF.sub continuous_const)).norm)
        (integrableC μ ((continuous_const.mul (contWeight hf K)).add continuous_const)) point
      _ = _ := by
        have hh : Integrable (fun x => η * weight f K x) μ :=
          integrableC μ (continuous_const.mul (contWeight hf K))
        rw [integral_add hh (integrable_const _),
          integral_const_mul, integral_const]
        simp [Z,partition]
  have htail : M*(D*D) < η*Z := by
    have h1 : M*D < η*c := (div_lt_iff₀ hc).mp (by simpa only [div_mul_eq_mul_div] using hs)
    have h2 := mul_lt_mul_of_pos_right h1 hD
    nlinarith [mul_le_mul_of_nonneg_left bin hη.le]
  rw [dist_eq_norm,centered_average μ hf K hF z,norm_smul,
    Real.norm_of_nonneg (inv_nonneg.mpr hZ.le)]
  change Z⁻¹ * _ < ε
  rw [inv_mul_lt_iff₀ hZ]
  have he : η+η=ε := by dsimp [η]; ring
  nlinarith only [num,htail,congrArg (· * Z) he]
end Laplace

section Subgroup
variable {G H : Type*} [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]
  [IsTopologicalGroup G] [IsTopologicalGroup H] [CompactSpace G] [CompactSpace H]
  [MeasurableSpace G] [MeasurableSpace H] [BorelSpace G] [BorelSpace H]
  [SecondCountableTopology G] [SecondCountableTopology H]
  (μ : Measure G) (ν : Measure H) [IsProbabilityMeasure μ] [IsProbabilityMeasure ν]
  [μ.IsOpenPosMeasure] [μ.IsMulRightInvariant] [ν.IsMulLeftInvariant]

/-- Weak convergence tested on every continuous complex observable. The
embedded subgroup Haar average is proved using right invariance of the
penalty and averaging on the subgroup. -/
theorem subgroup_average (ι : H →* G) (hι : Continuous ι)
    (f : G → ℝ) (hf : Continuous f) (hn : ∀ g, 0≤f g)
    (zeros : ∀ g, f g=0 ↔ ∃ h, ι h=g)
    (right : ∀ g h, f (g*ι h)=f g) (F : G → ℂ) (hF : Continuous F) :
    Tendsto (fun K : ℝ => average μ f K F) atTop (𝓝 (∫ h, F (ι h) ∂ν)) := by
  let orb (g : G) : ℂ := ∫ h, F (g*ι h) ∂ν
  have hpair : Continuous (fun gh : G × H => F (gh.1*ι gh.2)) :=
    hF.comp (continuous_fst.mul (hι.comp continuous_snd))
  have horb : Continuous orb := by
    have h := continuous_parametric_integral_of_continuous (μ:=ν)
      (f:=fun g h=>F (g*ι h)) hpair (isCompact_univ : IsCompact (univ : Set H))
    simpa only [setIntegral_univ] using h
  have hconst (g:G) (hg : f g=0) : orb g = ∫ h, F (ι h) ∂ν := by
    obtain ⟨b,rfl⟩ := (zeros g).mp hg
    simp only [orb, ← map_mul]
    exact integral_mul_left_eq_self (μ:=ν) (fun h => F (ι h)) b
  have target := average_tendsto μ hf hn 1 ((zeros 1).mpr ⟨1,map_one ι⟩) horb hconst
  apply target.congr
  intro K
  unfold average
  congr 1
  have heach (h:H) : (∫ g, weight f K g • F (g*ι h) ∂μ) = ∫ g, weight f K g • F g ∂μ := by
    have hshift := integral_mul_right_eq_self (μ:=μ) (fun g => weight f K g • F g) (ι h)
    simpa only [weight,right] using hshift
  have continuousPair : Continuous (fun gh : G × H => weight f K gh.1 • F (gh.1*ι gh.2)) :=
    ((contWeight hf K).comp continuous_fst).smul hpair
  calc
    (∫ g, weight f K g • orb g ∂μ) =
        ∫ g, ∫ h, weight f K g • F (g*ι h) ∂ν ∂μ := by simp only [orb,integral_smul]
    _ = ∫ h, ∫ g, weight f K g • F (g*ι h) ∂μ ∂ν := by
      exact integral_integral_swap_of_hasCompactSupport (μ:=μ) (ν:=ν)
        (f:=fun g h=>weight f K g • F (g*ι h)) continuousPair
        (HasCompactSupport.of_compactSpace _)
    _ = _ := by simp only [heach,integral_const,probReal_univ,one_smul]
end Subgroup

section Haar
open TopologicalSpace
variable (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [CompactSpace G]
  [MeasurableSpace G] [BorelSpace G] [SecondCountableTopology G]

def whole : PositiveCompacts G := ⟨⟨Set.univ,isCompact_univ⟩,by simp⟩
def probabilityHaar : Measure G := Measure.haarMeasure (whole G)
instance probabilityHaar_isHaar : (probabilityHaar G).IsHaarMeasure := by
  unfold probabilityHaar; infer_instance
instance probabilityHaar_isProbability : IsProbabilityMeasure (probabilityHaar G) where
  measure_univ := @Measure.haarMeasure_self G _ _ _ _ _ (whole G)
instance probabilityHaar_right : (probabilityHaar G).IsMulRightInvariant := by
  constructor
  intro u
  apply Eq.symm
  refine (Measure.haarMeasure_eq_iff (whole G) _).2 ?_
  change (Measure.map _ (probabilityHaar G)) Set.univ = 1
  rw [Measure.map_apply (measurable_mul_const u) MeasurableSet.univ]
  simp
end Haar

section MatrixGroup
open scoped Matrix.Norms.Frobenius
variable (ι : Type*) [Fintype ι] [DecidableEq ι]

scoped instance suMeasurable : MeasurableSpace (Matrix.specialUnitaryGroup ι ℂ) := borel _
scoped instance suBorel : BorelSpace (Matrix.specialUnitaryGroup ι ℂ) := ⟨rfl⟩
scoped instance suSecond : SecondCountableTopology (Matrix.specialUnitaryGroup ι ℂ) := by
  letI : SecondCountableTopology (Matrix ι ι ℂ) :=
    inferInstanceAs (SecondCountableTopology (ι → ι → ℂ))
  exact inferInstanceAs (SecondCountableTopology ↥((Matrix.specialUnitaryGroup ι ℂ : Set (Matrix ι ι ℂ))))
scoped instance suTopGroup : IsTopologicalGroup (Matrix.specialUnitaryGroup ι ℂ) where
  continuous_mul := continuous_mul
  continuous_inv := (continuous_subtype_val.star).subtype_mk _

private theorem unitary_frob {A : Matrix ι ι ℂ} (h : A*star A=1) :
    ‖A‖ = Real.sqrt (Fintype.card ι : ℝ) := by
  have hf : ‖A‖^2 = (A*star A).trace.re := by
    rw [Matrix.frobenius_norm_def,← Real.sqrt_eq_rpow,Real.sq_sqrt]
    · simp_rw [Real.rpow_two,Matrix.trace,Complex.re_sum,Matrix.diag_apply,Matrix.mul_apply,
        Matrix.star_eq_conjTranspose,Matrix.conjTranspose_apply,Complex.re_sum,Complex.star_def,
        Complex.mul_conj,Complex.ofReal_re,Complex.normSq_eq_norm_sq]
    · positivity
  rw [← sq_eq_sq₀ (norm_nonneg _) (Real.sqrt_nonneg _),hf,h,Matrix.trace_one,
    Complex.natCast_re,Real.sq_sqrt (by positivity)]

scoped instance suCompact : CompactSpace (Matrix.specialUnitaryGroup ι ℂ) := by
  apply isCompact_iff_compactSpace.mp
  letI : ProperSpace (Matrix ι ι ℂ) := FiniteDimensional.proper ℝ _
  have cl : IsClosed (Matrix.specialUnitaryGroup ι ℂ : Set (Matrix ι ι ℂ)) := by
    have e : (Matrix.specialUnitaryGroup ι ℂ : Set (Matrix ι ι ℂ)) =
        (Matrix.unitaryGroup ι ℂ : Set (Matrix ι ι ℂ)) ∩ {A | A.det=1} := by
      ext A; exact Matrix.mem_specialUnitaryGroup_iff
    rw [e]
    exact (show IsClosed (Matrix.unitaryGroup ι ℂ : Set (Matrix ι ι ℂ)) from isClosed_unitary).inter
      (isClosed_eq continuous_id.matrix_det continuous_const)
  refine (isCompact_closedBall (0 : Matrix ι ι ℂ) (Real.sqrt (Fintype.card ι : ℝ))).of_isClosed_subset cl ?_
  intro A hA
  rw [Metric.mem_closedBall,dist_zero_right]
  exact (unitary_frob ι (Matrix.mem_unitaryGroup_iff.mp
    (Matrix.mem_specialUnitaryGroup_iff.mp hA).1)).le
end MatrixGroup

section ActualLinks
open HeavyQuark.Frames
open scoped ChiralMass.Stiffness Matrix.Norms.Frobenius

/-- Squared displacements of both unit reference vectors, on a single link in unitary gauge. -/
def frameCost (U : SU5) : ℝ :=
  ∑ j : W, ∑ i : H, ‖U.1 i (Sum.inr j) - (1 : Matrix H H ℂ) i (Sum.inr j)‖^2

theorem frameCost_nonneg (U : SU5) : 0 ≤ frameCost U :=
  Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem frameCost_continuous : Continuous frameCost := by
  unfold frameCost
  apply continuous_finsetSum
  intro j _
  apply continuous_finsetSum
  intro i _
  exact (((continuous_subtype_val.matrix_elem i (Sum.inr j)).sub continuous_const).norm).pow 2

theorem frameCost_zero (U : SU5) :
    frameCost U = 0 ↔ ∃ V : SU3, suEmbed V=U := by
  rw [← stabilizer_exact]
  constructor
  · intro hf i j
    have hJ := (Finset.sum_eq_zero_iff_of_nonneg (fun j (_ : j ∈ (Finset.univ : Finset W)) =>
      Finset.sum_nonneg (fun i (_ : i ∈ (Finset.univ : Finset H)) =>
        sq_nonneg ‖U.1 i (Sum.inr j) - (1 : Matrix H H ℂ) i (Sum.inr j)‖))).mp hf j (Finset.mem_univ _)
    have hI := (Finset.sum_eq_zero_iff_of_nonneg (fun i (_ : i ∈ (Finset.univ : Finset H)) =>
      sq_nonneg ‖U.1 i (Sum.inr j) - (1 : Matrix H H ℂ) i (Sum.inr j)‖)).mp hJ i (Finset.mem_univ _)
    exact sub_eq_zero.mp (norm_eq_zero.mp ((sq_eq_zero_iff).mp hI))
  · intro h
    simp [frameCost,h]

theorem frameCost_right (U : SU5) (V : SU3) :
    frameCost (U*suEmbed V)=frameCost U := by
  have cols := (stabilizer_exact (suEmbed V)).mpr ⟨V,rfl⟩
  have eq (i : H) (j : W) : (U*suEmbed V).1 i (Sum.inr j) = U.1 i (Sum.inr j) := by
    change (U.1 * (suEmbed V).1) i (Sum.inr j) = _
    simp [Matrix.mul_apply,cols,Matrix.one_apply]
  simp only [frameCost,eq]

theorem frameCost_trace (U : SU5) :
    frameCost U = ∑ j : W, 2*(1-(U.1 (Sum.inr j) (Sum.inr j)).re) := by
  apply Finset.sum_congr rfl
  intro j _
  let k : H := Sum.inr j
  have hunit := Matrix.mem_unitaryGroup_iff'.mp (Matrix.mem_specialUnitaryGroup_iff.mp U.2).1
  have hcol : ∑ i : H, Complex.normSq (U.1 i k) = 1 := by
    have he := congrArg (fun M : Matrix H H ℂ => (M k k).re) hunit
    simpa [Matrix.star_eq_conjTranspose,Matrix.mul_apply,Matrix.conjTranspose_apply,
      Complex.re_sum,Complex.star_def,← Complex.normSq_eq_conj_mul_self] using he
  have at1 : ∑ i : H, Complex.normSq ((1 : Matrix H H ℂ) i k) = 1 := by
    simp [Matrix.one_apply]
  have mixed : ∑ i : H, ((U.1 i k)*star ((1 : Matrix H H ℂ) i k)).re = (U.1 k k).re := by
    rw [Finset.sum_eq_single k]
    · simp
    · intro i _ hi
      simp [hi]
    · simp
  change (∑ i : H, ‖U.1 i k - (1 : Matrix H H ℂ) i k‖^2) = 2*(1-(U.1 k k).re)
  simp_rw [← Complex.normSq_eq_norm_sq,Complex.normSq_sub]
  rw [Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.mul_sum,at1,hcol]
  change 1 + 1 - 2*(∑ i : H, ((U.1 i k)*star ((1 : Matrix H H ℂ) i k)).re) = _
  rw [mixed]
  ring

theorem frameCost_left (U : SU5) (V : SU3) : frameCost (suEmbed V*U)=frameCost U := by
  have rows := stabilizer_rows (suEmbed V) ((stabilizer_exact (suEmbed V)).mpr ⟨V,rfl⟩)
  rw [frameCost_trace,frameCost_trace]
  apply Finset.sum_congr rfl
  intro j _
  have e : (suEmbed V * U).1 (Sum.inr j) (Sum.inr j) = U.1 (Sum.inr j) (Sum.inr j) := by
    change ((suEmbed V).1 * U.1) _ _ = _
    simp [Matrix.mul_apply,rows,Matrix.one_apply]
  rw [e]

theorem suEmbed_continuous : Continuous suEmbed := by
  apply Continuous.subtype_mk
  apply continuous_matrix
  intro i j
  cases i <;> cases j <;>
    first | exact continuous_const | exact (continuous_subtype_val.matrix_elem _ _)

variable {E : Type*} [Fintype E]

def linkEmbed : (E → SU3) →* (E → SU5) where
  toFun h i := suEmbed (h i)
  map_one' := by ext i : 1; exact map_one suEmbed
  map_mul' a b := by ext i : 1; exact map_mul suEmbed (a i) (b i)

def totalCost (u : E → SU5) : ℝ := ∑ i, frameCost (u i)

/-- The finite-lattice SU(5) frame stiffness converges to the actual
embedded SU(3) Haar law, jointly on all links and for complex test functions. -/
theorem finite_links (F : (E → SU5) → ℂ) (hF : Continuous F) :
    Tendsto (fun K : ℝ => average (probabilityHaar (E → SU5)) totalCost K F) atTop
      (𝓝 (∫ h : E → SU3, F (linkEmbed h) ∂(probabilityHaar (E → SU3)))) := by
  have he : Continuous (linkEmbed (E:=E)) := continuous_pi fun i =>
    suEmbed_continuous.comp (continuous_apply i)
  have hc : Continuous (totalCost (E:=E)) := by
    apply continuous_finsetSum
    intro i _
    exact frameCost_continuous.comp (continuous_apply i)
  apply subgroup_average _ _ linkEmbed he totalCost hc
    (fun u => Finset.sum_nonneg fun _ _ => frameCost_nonneg _) _ _ F hF
  · intro g
    constructor
    · intro h
      have e (i : E) : frameCost (g i)=0 :=
        (Finset.sum_eq_zero_iff_of_nonneg (fun i (_ : i∈(Finset.univ : Finset E)) =>
          frameCost_nonneg (g i))).mp h i (Finset.mem_univ i)
      choose v hv using fun i => (frameCost_zero (g i)).mp (e i)
      exact ⟨v,funext hv⟩
    · rintro ⟨h,rfl⟩
      apply Finset.sum_eq_zero
      intro i _
      exact (frameCost_zero _).mpr ⟨h i,rfl⟩
  · intro g h
    exact Finset.sum_congr rfl fun i _ => frameCost_right (g i) (h i)

/-- Complex coupled matter weights and signed numerator insertions are
allowed. The nonzero limiting denominator makes normalized readings converge. -/
theorem finite_links_ratio (F Wg : (E → SU5) → ℂ) (hF : Continuous F) (hW : Continuous Wg)
    (hZ : (∫ h : E → SU3, Wg (linkEmbed h) ∂(probabilityHaar (E → SU3))) ≠ 0) :
    (∀ᶠ K : ℝ in atTop, average (probabilityHaar (E → SU5)) totalCost K Wg ≠ 0) ∧
    Tendsto (fun K : ℝ => average (probabilityHaar (E → SU5)) totalCost K F /
      average (probabilityHaar (E → SU5)) totalCost K Wg) atTop
      (𝓝 ((∫ h : E → SU3, F (linkEmbed h) ∂(probabilityHaar (E → SU3))) /
          (∫ h : E → SU3, Wg (linkEmbed h) ∂(probabilityHaar (E → SU3))))) :=
  ⟨(finite_links Wg hW).eventually_ne hZ, (finite_links F hF).div (finite_links Wg hW) hZ⟩

/-- Compact group Haar on all links is the product of the one-link
probability Haar measures. -/
theorem su5_product_Haar :
    probabilityHaar (E → SU5) = Measure.pi (fun _ : E => probabilityHaar SU5) :=
  Measure.isHaarMeasure_eq_of_isProbabilityMeasure _ _

theorem su3_product_Haar :
    probabilityHaar (E → SU3) = Measure.pi (fun _ : E => probabilityHaar SU3) :=
  Measure.isHaarMeasure_eq_of_isProbabilityMeasure _ _

def soft {I : Type*} [Fintype I] (K : ℝ) (f w : (I → SU5) → ℂ) : ℂ :=
  average (probabilityHaar (I → SU5)) totalCost K f /
  average (probabilityHaar (I → SU5)) totalCost K w

def hard {I : Type*} [Fintype I] (f w : (I → SU5) → ℂ) : ℂ :=
  (∫ h : I → SU3, f (linkEmbed h) ∂(probabilityHaar (I → SU3))) /
  (∫ h : I → SU3, w (linkEmbed h) ∂(probabilityHaar (I → SU3)))

/-- No fixed finite stiffness is asserted. On an arbitrary changing sequence
of finite tori one stiffness is chosen per row for its whole finite list of
calibrated numerator insertions and their common denominator. -/
theorem varying_row_diagonal (I : ℕ → Type*) [∀ n, Fintype (I n)]
    (count : ℕ → ℕ) (w : ∀ n, (I n → SU5) → ℂ) (hw : ∀ n, Continuous (w n))
    (f : ∀ n, Fin (count n) → (I n → SU5) → ℂ) (hf : ∀ n j, Continuous (f n j))
    (hZ : ∀ n, (∫ h : I n → SU3, w n (linkEmbed h) ∂(probabilityHaar (I n → SU3))) ≠ 0)
    (err : ℕ → ℝ) (herr : ∀ n, 0<err n) :
    ∃ K : ℕ → ℝ, Tendsto K atTop atTop ∧ ∀ n,
      average (probabilityHaar (I n → SU5)) totalCost (K n) (w n) ≠ 0 ∧
      ∀ j, dist (soft (K n) (f n j) (w n)) (hard (f n j) (w n)) < err n := by
  classical
  have row (n : ℕ) : ∃ k : ℝ, (n:ℝ) ≤ k ∧
      average (probabilityHaar (I n → SU5)) totalCost k (w n) ≠ 0 ∧
      ∀ j, dist (soft k (f n j) (w n)) (hard (f n j) (w n)) < err n := by
    have each (j : Fin (count n)) : ∀ᶠ k : ℝ in atTop,
        dist (soft k (f n j) (w n)) (hard (f n j) (w n)) < err n :=
      Metric.tendsto_nhds.mp (finite_links_ratio _ _ (hf n j) (hw n) (hZ n)).2 _ (herr n)
    exact ((eventually_ge_atTop (n:ℝ)).and (((finite_links _ (hw n)).eventually_ne (hZ n)).and
      (Filter.eventually_all.mpr each))).exists
  choose K h using row
  exact ⟨K,tendsto_atTop_mono (fun n => (h n).1) tendsto_natCast_atTop_atTop, fun n => (h n).2⟩

/-- Control of every coefficient also controls all linear smearings with a
prescribed l1 bound on their coefficients. -/
theorem smearing_comparison {ι : Type*} [Fintype ι] (a b c : ι → ℂ) (η : ℝ)
    (h : ∀ i, ‖a i-b i‖ ≤ η) :
    ‖(∑ i, c i*a i) - ∑ i, c i*b i‖ ≤ (∑ i, ‖c i‖) * η := by
  rw [← Finset.sum_sub_distrib,Finset.sum_mul]
  calc
    _ ≤ ∑ i, ‖c i*a i-c i*b i‖ := norm_sum_le _ _
    _ ≤ _ := Finset.sum_le_sum fun i _ => by
      rw [← mul_sub,norm_mul]
      exact mul_le_mul_of_nonneg_left (h i) (norm_nonneg _)

end ActualLinks

end ChiralMass.Stiffness

#print axioms ChiralMass.Stiffness.average_tendsto
#print axioms ChiralMass.Stiffness.normalized_tail
#print axioms ChiralMass.Stiffness.subgroup_average
#print axioms ChiralMass.Stiffness.finite_links
#print axioms ChiralMass.Stiffness.finite_links_ratio
#print axioms ChiralMass.Stiffness.frameCost_left
#print axioms ChiralMass.Stiffness.varying_row_diagonal
#print axioms ChiralMass.Stiffness.smearing_comparison
