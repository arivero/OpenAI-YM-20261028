import HeavyQuark.Weight
open scoped BigOperators
noncomputable section
namespace HeavyQuark.Frames
abbrev C := Fin 3
abbrev W := Fin 2
abbrev H := C ⊕ W

def embed (V : Matrix C C ℂ) : Matrix H H ℂ := Matrix.fromBlocks V 0 0 1

theorem embed_mul (A B : Matrix C C ℂ) : embed (A * B) = embed A * embed B := by
  simp [embed, Matrix.fromBlocks_multiply]

theorem embed_one : embed 1 = 1 := by simp [embed, Matrix.fromBlocks_one]

theorem embed_det (V : Matrix C C ℂ) : (embed V).det = V.det := by
  simp [embed]

theorem embed_unitary (V : Matrix C C ℂ) (h : V ∈ Matrix.unitaryGroup C ℂ) :
    embed V ∈ Matrix.unitaryGroup H ℂ := by
  rw [Matrix.mem_unitaryGroup_iff] at h ⊢
  change embed V * Matrix.conjTranspose (embed V) = 1
  rw [Matrix.star_eq_conjTranspose] at h
  simp [embed, Matrix.fromBlocks_conjTranspose, Matrix.fromBlocks_multiply, h]

def link (gx gyInv : Matrix H H ℂ) (V : Matrix C C ℂ) := gx * embed V * gyInv

theorem join (gx gyInv gy gzInv : Matrix H H ℂ) (A B : Matrix C C ℂ)
    (h : gyInv * gy = 1) : link gx gyInv A * link gy gzInv B = link gx gzInv (A * B) := by
  simp only [link, embed_mul]
  calc
    (gx * embed A * gyInv) * (gy * embed B * gzInv) = gx * embed A * (gyInv * gy) * embed B * gzInv := by noncomm_ring
    _ = gx * (embed A * embed B) * gzInv := by rw [h]; simp [Matrix.mul_assoc]

theorem link_frame (gx gy gyInv : Matrix H H ℂ) (V : Matrix C C ℂ) (h : gyInv * gy = 1)
    (j : W) (i : H) : (link gx gyInv V * gy) i (Sum.inr j) = gx i (Sum.inr j) := by
  have he : link gx gyInv V * gy = gx * embed V := by simp [link, Matrix.mul_assoc, h]
  rw [he]
  fin_cases j <;> simp [Matrix.mul_apply, embed, Fintype.sum_sum_type]

theorem embed_trace (V : Matrix C C ℂ) : (embed V).trace = V.trace + 2 := by
  simp [Matrix.trace, embed, Fintype.sum_sum_type]

theorem loop_trace (g gi : Matrix H H ℂ) (V : Matrix C C ℂ) (h : gi * g = 1) :
    (g * embed V * gi).trace = V.trace + 2 := by
  rw [Matrix.trace_mul_comm, ← Matrix.mul_assoc, h, Matrix.one_mul, embed_trace]

def normalized3 (V : Matrix C C ℂ) : ℝ := 1 - V.trace.re / 3
def normalized5 (V : Matrix H H ℂ) : ℝ := 1 - V.trace.re / 5

theorem action_scale (g gi : Matrix H H ℂ) (V : Matrix C C ℂ) (h : gi * g = 1) :
    normalized5 (g * embed V * gi) = (3 / 5 : ℝ) * normalized3 V := by
  simp [normalized5, normalized3, loop_trace g gi V h]
  ring

abbrev SU3 := Matrix.specialUnitaryGroup C ℂ
abbrev SU5 := Matrix.specialUnitaryGroup H ℂ

def suEmbed : SU3 →* SU5 where
  toFun V := ⟨embed V.1, Matrix.mem_specialUnitaryGroup_iff.mpr
    ⟨embed_unitary V.1 (Matrix.mem_specialUnitaryGroup_iff.mp V.2).1,
      by rw [embed_det]; exact (Matrix.mem_specialUnitaryGroup_iff.mp V.2).2⟩⟩
  map_one' := by apply Subtype.ext; exact embed_one
  map_mul' A B := by apply Subtype.ext; exact embed_mul A.1 B.1

theorem suEmbed_injective : Function.Injective suEmbed := by
  intro A B h
  apply Subtype.ext
  ext i j
  have he := congrArg (fun M : SU5 => M.1 (Sum.inl i) (Sum.inl j)) h
  simpa [suEmbed, embed] using he

theorem stabilizer_rows (U : SU5) (hfix : ∀ i j, U.1 i (Sum.inr j) = (1 : Matrix H H ℂ) i (Sum.inr j)) :
    ∀ i j, U.1 (Sum.inr j) i = (1 : Matrix H H ℂ) (Sum.inr j) i := by
  intro i j
  have hu : star U.1 * U.1 = 1 := Matrix.mem_unitaryGroup_iff'.mp (Matrix.mem_specialUnitaryGroup_iff.mp U.2).1
  have hh := congrArg (fun M : Matrix H H ℂ => M i (Sum.inr j)) hu
  simp only [Matrix.mul_apply, hfix] at hh
  have hh' : star (U.1 (Sum.inr j) i) = (1 : Matrix H H ℂ) i (Sum.inr j) := by
    fin_cases j <;> simpa [Matrix.star_eq_conjTranspose, Matrix.conjTranspose_apply, Fintype.sum_sum_type, Fin.sum_univ_two, Matrix.one_apply] using hh
  have hhh := congrArg star hh'
  simpa [Matrix.one_apply, eq_comm] using hhh

theorem stabilizer_exact (U : SU5) :
    (∀ i j, U.1 i (Sum.inr j) = (1 : Matrix H H ℂ) i (Sum.inr j)) ↔ ∃ V : SU3, suEmbed V = U := by
  constructor
  · intro hf
    let A : Matrix C C ℂ := fun i j => U.1 (Sum.inl i) (Sum.inl j)
    have hr := stabilizer_rows U hf
    have hb : U.1 = embed A := by
      ext i j
      cases i <;> cases j <;> simp [embed, A, hf, hr, Matrix.one_apply]
    have hu := (Matrix.mem_specialUnitaryGroup_iff.mp U.2).1
    have hd := (Matrix.mem_specialUnitaryGroup_iff.mp U.2).2
    rw [hb] at hu hd
    have hA : A ∈ Matrix.unitaryGroup C ℂ := by
      rw [Matrix.mem_unitaryGroup_iff] at hu ⊢
      have hx := congrArg (fun M : Matrix H H ℂ => Matrix.toBlocks₁₁ M) hu
      ext i j
      have hi := congrFun (congrFun hx i) j
      simpa [embed, Matrix.star_eq_conjTranspose, Matrix.fromBlocks_conjTranspose, Matrix.fromBlocks_multiply, Matrix.toBlocks₁₁, Matrix.one_apply] using hi
    have hdet : A.det = 1 := by simpa [embed_det] using hd
    refine ⟨⟨A, Matrix.mem_specialUnitaryGroup_iff.mpr ⟨hA,hdet⟩⟩, ?_⟩
    apply Subtype.ext
    exact hb.symm
  · rintro ⟨V, rfl⟩
    intro i j
    cases i <;> simp [suEmbed, embed, Matrix.one_apply]

#print axioms stabilizer_exact
#print axioms stabilizer_rows
#print axioms suEmbed_injective
#print axioms action_scale
#print axioms embed_unitary
#print axioms join
#print axioms link_frame
end HeavyQuark.Frames
