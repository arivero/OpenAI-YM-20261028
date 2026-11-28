import ChiralMass.GenerationLift
import YM.CF.Fock.Track
set_option autoImplicit false
noncomputable section
namespace ChiralMass.GenerationPhase
open YM YM.CF YM.CF.Fock Matrix
open scoped Matrix MatrixOrder Matrix.Norms.L2Operator Topology Kronecker BigOperators
attribute [local instance] opCStarAlgebra
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def replicate (n : ℕ) (A : Op ι) : Op (Fin n × ι) := (1 : Op (Fin n)) ⊗ₖ A

lemma replicate_mul (n : ℕ) (A B : Op ι) : replicate n (A*B) = replicate n A * replicate n B := by
  unfold replicate
  rw [op_kron_mul,mul_one]

omit [Fintype ι] in
lemma replicate_one (n : ℕ) : replicate n (1 : Op ι) = 1 := Matrix.one_kronecker_one

lemma replicate_inv (n : ℕ) (A : Op ι) (h : IsUnit A) :
    (replicate n A)⁻¹ = replicate n A⁻¹ := by
  apply Matrix.inv_eq_left_inv
  rw [← replicate_mul, (live h).2, replicate_one]

lemma replicate_beam (n : ℕ) (A : Op ι) (t : ℂ) :
    beam (replicate n A) t = replicate n (beam A t) := by
  unfold beam replicate
  rw [Matrix.kronecker_add, op_kron_smul, Matrix.one_kronecker_one]

theorem invoice_replicate (n : ℕ) (A : Op ι) (h : ‖A‖ < 1) :
    invoice (replicate n A) = (n : ℂ) * invoice A := by
  unfold invoice
  rw [← intervalIntegral.integral_const_mul]
  apply intervalIntegral.integral_congr
  intro t ht
  have hu := beam_active h t ht
  unfold YM.CF.Fock.slope
  rw [replicate_beam, replicate_inv n _ hu, ← replicate_mul]
  unfold replicate
  rw [Matrix.trace_kronecker, Matrix.trace_one]
  simp


lemma replicate_cc (n : ℕ) (A : Op ι) : cc (replicate n A) = replicate n (cc A) := by
  simp only [replicate, op_cc_kron, cc_one]

lemma replicate_sub (n : ℕ) (A B : Op ι) : replicate n (A-B) = replicate n A - replicate n B := by
  exact op_kron_sub _ _ _

omit [Fintype ι] [DecidableEq ι] in
lemma replicate_add (n : ℕ) (A B : Op ι) : replicate n (A+B) = replicate n A + replicate n B := by
  exact Matrix.kronecker_add _ _ _

lemma replicate_body (n : ℕ) (P A : Op ι) :
    body (replicate n P) (replicate n A) = replicate n (body P A) := by
  unfold body
  rw [replicate_cc, ← replicate_mul, ← replicate_mul]

lemma replicate_stage (n : ℕ) (P A : Op ι) :
    stage (replicate n P) (replicate n A) = replicate n (stage P A) := by
  unfold stage
  rw [← replicate_one (ι:=ι) n, ← replicate_sub, replicate_body, replicate_body, ← replicate_add]

lemma replicate_relay (n : ℕ) (P A C : Op ι) (h : IsUnit (stage P A)) :
    relay (replicate n P) (replicate n A) (replicate n C) = replicate n (relay P A C) := by
  unfold relay
  rw [replicate_body, replicate_stage, replicate_inv n _ h, ← replicate_mul,
    ← replicate_one (ι:=ι) n, ← replicate_sub, ← replicate_add]

theorem spark_replicate (n : ℕ) (P A C : Op ι) (h : IsUnit (stage P A))
    (hsmall : ‖relay P A C - 1‖ < 1) :
    spark (replicate n P) (replicate n A) (replicate n C) = (n : ℂ) * spark P A C := by
  unfold spark
  rw [replicate_relay n P A C h, ← replicate_one (ι:=ι) n, ← replicate_sub,
    invoice_replicate n _ hsmall]
  ring


section Projector
variable [Nonempty ι]

omit [Fintype ι] [DecidableEq ι] [Nonempty ι] in
lemma replicate_smul (n : ℕ) (r : ℝ) (A : Op ι) :
    replicate n (r • A) = r • replicate n A := by
  unfold replicate
  exact Matrix.kronecker_smul _ _ _

def replicateLinear (n : ℕ) : Op ι →ₗ[ℝ] Op (Fin n × ι) where
  toFun := replicate n
  map_add' := replicate_add n
  map_smul' r A := replicate_smul n r A

omit [Nonempty ι] in
lemma replicate_pow (n : ℕ) (A : Op ι) (k : ℕ) :
    replicate n (A^k) = (replicate n A)^k := by
  induction k with
  | zero => simp [replicate_one]
  | succ k ih => rw [pow_succ, replicate_mul, ih, pow_succ]

omit [Nonempty ι] in
lemma replicate_slack (n : ℕ) [NeZero n] (A : Op ι) :
    slack (replicate n A) = replicate n (slack A) := by
  unfold slack
  rw [replicate_sub, replicate_one, replicate_smul, replicate_pow]

omit [Nonempty ι] in
lemma replicate_rsTerm (n : ℕ) [NeZero n] (A : Op ι) (k : ℕ) :
    rsTerm (replicate n A) k = replicate n (rsTerm A k) := by
  unfold rsTerm
  rw [replicate_smul, replicate_pow, ← replicate_slack]

theorem projector_replicate (n : ℕ) [NeZero n] (A : Op ι) (h : Safe A) :
    projector (replicate n A) = replicate n (projector A) := by
  have hh : ‖slack A‖ < 1 := h.good.trans_lt rho_lt
  have hh' : ‖slack (replicate n A)‖ < 1 := by
    rw [replicate_slack]
    exact (replicas_bound (X:=Fin n) (slack A)).trans_lt hh
  let L : Op ι →ₗ[ℝ] Op (Fin n × ι) := replicateLinear n
  have hm := (rs_sum hh).map L L.continuous_of_finiteDimensional
  have hs : rsEval (replicate n A) = replicate n (rsEval A) := by
    apply (rs_sum hh').unique
    convert hm using 1
    · funext k
      exact replicate_rsTerm n A k
    · rfl
  unfold projector polarity
  rw [hs, replicate_smul, replicate_add, replicate_one, replicate_mul, replicate_smul]
end Projector


/-- The squared overlap/relay determinant factors exactly across copies;
this identity alone does not select an unsquared phase. -/
theorem determinant_replicate (n : ℕ) (A : Op ι) :
    (replicate n A).det = A.det ^ n := by
  unfold replicate
  rw [Matrix.det_kronecker, Matrix.det_one]
  simp

#print axioms determinant_replicate
#print axioms projector_replicate
#print axioms spark_replicate
#print axioms invoice_replicate
end ChiralMass.GenerationPhase
