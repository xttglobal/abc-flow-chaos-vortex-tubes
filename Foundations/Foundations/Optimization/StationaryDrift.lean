/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Optimization.Stationary

/-! # Stationary drift and positive overlap

Finite summation identities for a stationary drift bound, and the elementary
positive pairing of a strictly positive covector with a nonzero nonnegative
vector. The latter does not construct Perron eigenvectors or supply a
physical-matrix bridge.
-/

namespace Foundations.Optimization
open scoped BigOperators
open Matrix
variable {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]

/-- Stationarity cancels the mean drift of any real function. No irreducibility,
positivity of the stationary vector, or normalization is required. -/
theorem stationary_drift_eq_zero (P : Matrix ι ι ℝ)
    (hP : P ∈ Matrix.rowStochastic ℝ ι) (π f : ι → ℝ)
    (hfix : π ᵥ* P = π) :
    ∑ i, π i * (∑ j, P i j * (f j - f i)) = 0 := by
  have hrow (i : ι) : (∑ j, P i j * (f j - f i)) = (P *ᵥ f) i - f i := by
    simp only [mul_sub, Finset.sum_sub_distrib, ← Finset.sum_mul,
      Matrix.sum_row_of_mem_rowStochastic hP, one_mul]
    rfl
  simp_rw [hrow, mul_sub]
  rw [Finset.sum_sub_distrib]
  change π ⬝ᵥ (P *ᵥ f) - π ⬝ᵥ f = 0
  rw [Matrix.dotProduct_mulVec, hfix, sub_self]

/-- A pointwise drift upper bound gives the stationary mean bound, including
reducible chains. The normalization makes the constant contribution exactly ε. -/
theorem stationary_bound_of_drift (P : Matrix ι ι ℝ)
    (hP : P ∈ Matrix.rowStochastic ℝ ι) (π f g : ι → ℝ)
    (hπ : π ∈ stdSimplex ℝ ι) (hfix : π ᵥ* P = π)
    (ε : ℝ)
    (hpoint : ∀ i, g i + ε ≤ ∑ j, P i j * (f j - f i)) :
    ∑ i, π i * g i ≤ -ε := by
  have h := Finset.sum_le_sum (s := Finset.univ)
    (fun i _ => mul_le_mul_of_nonneg_left (hpoint i) (hπ.1 i))
  rw [stationary_drift_eq_zero P hP π f hfix] at h
  simp only [mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, hπ.2, one_mul] at h
  linarith

/-- A strictly positive covector pairs positively with every nonzero nonnegative
real vector. -/
theorem dotProduct_pos_of_nonneg_ne_zero (l v : ι → ℝ)
    (hl : ∀ i, 0 < l i) (hv : ∀ i, 0 ≤ v i) (hv0 : v ≠ 0) :
    0 < l ⬝ᵥ v := by
  obtain ⟨j, hj⟩ := Function.ne_iff.mp hv0
  exact Finset.sum_pos' (fun i _ => mul_nonneg (hl i).le (hv i))
    ⟨j, Finset.mem_univ j, mul_pos (hl j) ((hv j).lt_of_ne (Ne.symm hj))⟩

end Foundations.Optimization
