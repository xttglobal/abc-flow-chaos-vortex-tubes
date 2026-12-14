/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.Fundamental
import Mathlib.Algebra.Ring.GeomSum

/-! # Exact averaged finite transition identity

Walters, finite Markov shifts.
The geometric sum and the actual fundamental inverse give a quantitative
identity that includes irreducible periodic transition matrices.
-/
noncomputable section
open scoped BigOperators
open Matrix
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]

theorem transition_projection (D : Data I) : (transitionMatrix D) * stationaryProjection D = stationaryProjection D := by
  ext i j
  simp only [Matrix.mul_apply, stationaryProjection, transitionMatrix, Matrix.of_apply, ← Finset.sum_mul, D.hrow, one_mul]

theorem projection_transition (D : Data I) : stationaryProjection D * transitionMatrix D = stationaryProjection D := by
  ext i j
  exact D.hstat j

theorem projection_idempotent (D : Data I) :
    stationaryProjection D * stationaryProjection D = stationaryProjection D := by
  ext i j
  simp only [Matrix.mul_apply, stationaryProjection, ← Finset.sum_mul, D.hmass, one_mul]

theorem projection_fundamental (D : Data I) :
    stationaryProjection D * fundamentalMatrix D = stationaryProjection D := by
  rw [fundamentalMatrix, mul_add, mul_sub, mul_one, projection_transition, projection_idempotent]
  simp

theorem power_projection (D : Data I) (n : ℕ) : (transitionMatrix D) ^ n * stationaryProjection D = stationaryProjection D := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, mul_assoc, transition_projection, ih]

/-- The zero-length average is zero; positive-length identities are stated separately. -/
def transitionAverage (D : Data I) (N : ℕ) : Matrix I I ℝ :=
  (N : ℝ)⁻¹ • ∑ k ∈ Finset.range N, (transitionMatrix D) ^ k

theorem average_projection (D : Data I) (N : ℕ) (hN : 0 < N) :
    transitionAverage D N * stationaryProjection D = stationaryProjection D := by
  rw [transitionAverage, smul_mul_assoc, Finset.sum_mul]
  simp only [power_projection, Finset.sum_const, Finset.card_range]
  have hn : (N : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  simpa only [← Nat.cast_smul_eq_nsmul ℝ, smul_smul, inv_mul_cancel₀ hn, one_smul]

/-- The stationary component cancels from the telescoping identity. -/
theorem average_fundamental (D : Data I) (N : ℕ) (hN : 0 < N) :
    (transitionAverage D N - stationaryProjection D) * fundamentalMatrix D =
      (N : ℝ)⁻¹ • (1 - (transitionMatrix D) ^ N) := by
  rw [sub_mul, projection_fundamental]
  conv_lhs => arg 1; rw [fundamentalMatrix, mul_add, average_projection D N hN]
  rw [add_sub_cancel_right]
  exact (smul_mul_assoc _ _ _).trans (congrArg ((N : ℝ)⁻¹ • ·) (geom_sum_mul_neg (transitionMatrix D) N))

/-- Exact averaged transition error in terms of the actual fundamental inverse. -/
theorem average_sub_projection (D : Data I) (hP : Matrix.IsIrreducible (transitionMatrix D))
    (N : ℕ) (hN : 0 < N) :
    transitionAverage D N - stationaryProjection D =
      (N : ℝ)⁻¹ • ((1 - (transitionMatrix D) ^ N) * (fundamentalMatrix D)⁻¹) := by
  have h := congrArg (fun M : Matrix I I ℝ => M * (fundamentalMatrix D)⁻¹)
    (average_fundamental D N hN)
  rw [Matrix.mul_nonsing_inv_cancel_right _ _
    ((Matrix.isUnit_iff_isUnit_det _).mp (fundamental_isUnit D hP)), smul_mul_assoc] at h
  exact h

end Foundations.Entropy.Markov.Ergodic
