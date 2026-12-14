/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Optimization.Perron
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! # Finite Perron data of the eight-state renewal graph

Vertex order is N0, M-3, ..., M3; edge order is the self-loop followed by the
eight edges of the long loop. These finite identities do not construct the
two-sided path measure or a roof integral.
-/

noncomputable section
namespace Foundations.Entropy.Renewal
open Matrix Foundations.Optimization
open scoped BigOperators

/-- The actual zero-one adjacency matrix of the renewal graph. -/
def adjacency : Matrix (Fin 8) (Fin 8) ℝ := ![
  ![1, 1, 0, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 0, 0, 0],
  ![0, 0, 0, 1, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0, 0, 0],
  ![0, 0, 0, 0, 0, 1, 0, 0], ![0, 0, 0, 0, 0, 0, 1, 0],
  ![0, 0, 0, 0, 0, 0, 0, 1], ![1, 0, 0, 0, 0, 0, 0, 0]]

def source : Fin 9 → Fin 8 := ![0, 0, 1, 2, 3, 4, 5, 6, 7]
def target : Fin 9 → Fin 8 := ![0, 1, 2, 3, 4, 5, 6, 7, 0]

def rightVector (ρ : ℝ) : Fin 8 → ℝ := ![ρ^7, 1, ρ, ρ^2, ρ^3, ρ^4, ρ^5, ρ^6]
def leftRaw (ρ : ℝ) : Fin 8 → ℝ := ![1, ρ⁻¹, (ρ^2)⁻¹, (ρ^3)⁻¹,
  (ρ^4)⁻¹, (ρ^5)⁻¹, (ρ^6)⁻¹, (ρ^7)⁻¹]
def normalizer (ρ : ℝ) : ℝ := ρ^7 + 7 / ρ
def leftVector (ρ : ℝ) : Fin 8 → ℝ := (normalizer ρ)⁻¹ • leftRaw ρ

theorem adjacency_zero_one (i j : Fin 8) : adjacency i j = 0 ∨ adjacency i j = 1 := by
  fin_cases i <;> fin_cases j <;> norm_num [adjacency]

theorem adjacency_nonneg (i j : Fin 8) : 0 ≤ adjacency i j := by
  rcases adjacency_zero_one i j with h | h <;> simp [h]

theorem edge_present (e : Fin 9) : adjacency (source e) (target e) = 1 := by
  fin_cases e <;> rfl

theorem cycle_edge (i : Fin 8) : adjacency i (i + 1) = 1 := by
  fin_cases i <;> rfl

/-- Each cycle segment contributes positively to the actual matrix power. -/
theorem cycle_power (i : Fin 8) (k : ℕ) : 0 < (adjacency ^ k) i (i + Fin.ofNat 8 k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, Matrix.mul_apply]
    have h := Finset.single_le_sum
      (f := fun j => (adjacency ^ k) i j * adjacency j (i + Fin.ofNat 8 (k + 1)))
      (fun j _ => mul_nonneg (Matrix.pow_apply_nonneg adjacency_nonneg k i j)
        (adjacency_nonneg j _)) (Finset.mem_univ (i + Fin.ofNat 8 k))
    have he : i + Fin.ofNat 8 (k + 1) = (i + Fin.ofNat 8 k) + 1 := by
      calc
        _ = i + (Fin.ofNat 8 k + 1) :=
          congrArg (fun x : Fin 8 => i + x) (Fin.ofNat_add k (1 : Fin 8)).symm
        _ = _ := (add_assoc _ _ _).symm
    rw [he, cycle_edge, mul_one] at h
    simpa only [he] using ih.trans_le h

/-- Positive-length connectivity is proved on the displayed eight-cycle. -/
theorem adjacency_irreducible : adjacency.IsIrreducible := by
  apply (Matrix.isIrreducible_iff_exists_pow_pos adjacency_nonneg).2
  intro i j
  refine ⟨8 + (j - i).val, by omega, ?_⟩
  have h := cycle_power i (8 + (j - i).val)
  have he : i + Fin.ofNat 8 (8 + (j - i).val) = j := by
    fin_cases i <;> fin_cases j <;> rfl
  rwa [he] at h

theorem right_pos {ρ : ℝ} (hρ : 0 < ρ) (i : Fin 8) : 0 < rightVector ρ i := by
  fin_cases i <;> norm_num [rightVector] <;> positivity

theorem leftRaw_pos {ρ : ℝ} (hρ : 0 < ρ) (i : Fin 8) : 0 < leftRaw ρ i := by
  fin_cases i <;> norm_num [leftRaw] <;> positivity

theorem normalizer_pos {ρ : ℝ} (hρ : 0 < ρ) : 0 < normalizer ρ := by
  unfold normalizer
  positivity

theorem left_pos {ρ : ℝ} (hρ : 0 < ρ) (i : Fin 8) : 0 < leftVector ρ i :=
  mul_pos (inv_pos.mpr (normalizer_pos hρ)) (leftRaw_pos hρ i)

theorem right_equation {ρ : ℝ} (heq : ρ^8 = ρ^7 + 1) :
    adjacency *ᵥ rightVector ρ = ρ • rightVector ρ := by
  ext i
  fin_cases i <;> simp [adjacency, rightVector, Matrix.mulVec, dotProduct, Fin.sum_univ_succ]
  all_goals nlinarith [heq]

theorem leftRaw_equation {ρ : ℝ} (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) :
    leftRaw ρ ᵥ* adjacency = ρ • leftRaw ρ := by
  ext i
  fin_cases i <;> simp [adjacency, leftRaw, Matrix.vecMul, dotProduct, Fin.sum_univ_succ]
  all_goals field_simp [hρ.ne']
  all_goals nlinarith [heq]

theorem left_equation {ρ : ℝ} (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) :
    leftVector ρ ᵥ* adjacency = ρ • leftVector ρ := by
  rw [leftVector, Matrix.smul_vecMul, leftRaw_equation hρ heq, smul_comm]

theorem raw_pairing {ρ : ℝ} (hρ : 0 < ρ) : leftRaw ρ ⬝ᵥ rightVector ρ = normalizer ρ := by
  simp [leftRaw, rightVector, normalizer, dotProduct, Fin.sum_univ_succ]
  field_simp [hρ.ne']
  ring

theorem pairing {ρ : ℝ} (hρ : 0 < ρ) : leftVector ρ ⬝ᵥ rightVector ρ = 1 := by
  rw [leftVector, smul_dotProduct, raw_pairing hρ]
  exact inv_mul_cancel₀ (normalizer_pos hρ).ne'

theorem actual_spectral_radius {ρ : ℝ} (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) :
    spectralRadius ℂ (adjacency.map (algebraMap ℝ ℂ)) = ENNReal.ofReal ρ :=
  spectralRadius_eq_of_positive_eigenvector adjacency adjacency_nonneg hρ
    (rightVector ρ) (right_pos hρ) (right_equation heq)

theorem transition_stochastic {ρ : ℝ} (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) :
    parryTransition adjacency ρ (rightVector ρ) ∈ Matrix.rowStochastic ℝ (Fin 8) :=
  parry_rowStochastic adjacency adjacency_nonneg hρ _ (right_pos hρ) (right_equation heq)

theorem mass_stationary {ρ : ℝ} (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) :
    parryMass (rightVector ρ) (leftVector ρ) ∈ stdSimplex ℝ (Fin 8) ∧
    parryMass (rightVector ρ) (leftVector ρ) ᵥ* parryTransition adjacency ρ (rightVector ρ) =
      parryMass (rightVector ρ) (leftVector ρ) :=
  parry_stationary adjacency hρ _ _ (right_pos hρ) (left_pos hρ)
    (left_equation hρ heq) (pairing hρ)

/-- The actual Parry mass on each of the nine displayed edges. -/
def edgeWeight (ρ : ℝ) (e : Fin 9) : ℝ :=
  parryEdge adjacency ρ (rightVector ρ) (leftVector ρ) (source e) (target e)

theorem edgeWeight_eq {ρ : ℝ} (hρ : 0 < ρ) (e : Fin 9) :
    edgeWeight ρ e = if e = 0 then ρ^6 / normalizer ρ else ρ⁻¹ / normalizer ρ := by
  fin_cases e <;> simp [edgeWeight, parryEdge, adjacency, source, target,
    rightVector, leftVector, leftRaw]
  all_goals field_simp [hρ.ne', (normalizer_pos hρ).ne']

theorem normalizer_mul {ρ : ℝ} (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) :
    normalizer ρ * ρ = ρ^7 + 8 := by
  unfold normalizer
  field_simp [hρ.ne']
  nlinarith [heq]

theorem edgeWeight_nonneg {ρ : ℝ} (hρ : 0 < ρ) (e : Fin 9) : 0 ≤ edgeWeight ρ e := by
  have hz := normalizer_pos hρ
  rw [edgeWeight_eq hρ]
  split <;> positivity

theorem edgeWeight_total {ρ : ℝ} (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) :
    ∑ e, edgeWeight ρ e = 1 := by
  simp [edgeWeight_eq hρ, Fin.sum_univ_succ]
  have hz := normalizer_mul hρ heq
  field_simp [hρ.ne', (normalizer_pos hρ).ne']
  nlinarith [hz]

/-- Weighted mean of arbitrary nine real edge roof bounds. -/
theorem weighted_roof {ρ : ℝ} (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) (U : Fin 9 → ℝ) :
    (∑ e, edgeWeight ρ e * U e) =
      (ρ^7 * U 0 + ∑ k : Fin 8, U k.succ) / (ρ^7 + 8) := by
  have hz := normalizer_mul hρ heq
  rw [Fin.sum_univ_succ]
  simp only [edgeWeight_eq hρ, Fin.succ_ne_zero, if_false, ite_true]
  rw [← Finset.mul_sum]
  rw [← hz]
  field_simp [hρ.ne', (normalizer_pos hρ).ne']

/-- The finite conditional entropy identity; no path-measure interpretation is asserted. -/
theorem finite_entropy {ρ : ℝ} (hρ : 0 < ρ) (heq : ρ^8 = ρ^7 + 1) :
    -(∑ i, ∑ j, parryEdge adjacency ρ (rightVector ρ) (leftVector ρ) i j *
      Real.log (parryTransition adjacency ρ (rightVector ρ) i j)) = Real.log ρ :=
  parry_log_identity_zero_one adjacency adjacency_zero_one hρ _ _
    (right_pos hρ) (right_equation heq) (left_equation hρ heq) (pairing hρ)

end Foundations.Entropy.Renewal
