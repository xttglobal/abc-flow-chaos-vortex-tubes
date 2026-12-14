/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Markov.Ergodic.Cesaro
import Mathlib.Analysis.SpecificLimits.Basic

/-! # Quantitative averaged transition convergence

Walters, finite Markov shifts.
The bound is entrywise and permits every period of an irreducible chain.
-/
noncomputable section
open scoped BigOperators Topology
open Matrix Filter
namespace Foundations.Entropy.Markov.Ergodic
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]

theorem transition_rowStochastic (D : Data I) :
    transitionMatrix D ∈ Matrix.rowStochastic ℝ I :=
  Matrix.mem_rowStochastic_iff_sum.mpr ⟨D.hP, D.hrow⟩

theorem power_bounds (D : Data I) (n : ℕ) (i j : I) :
    0 ≤ (transitionMatrix D ^ n) i j ∧ (transitionMatrix D ^ n) i j ≤ 1 := by
  have h := (Matrix.rowStochastic ℝ I).pow_mem (transition_rowStochastic D) n
  exact ⟨Matrix.nonneg_of_mem_rowStochastic h, Matrix.le_one_of_mem_rowStochastic h⟩

theorem one_sub_power_bound (D : Data I) (n : ℕ) (i j : I) :
    |(1 - transitionMatrix D ^ n) i j| ≤ 1 := by
  have hp := power_bounds D n i j
  have hi : 0 ≤ (1 : Matrix I I ℝ) i j ∧ (1 : Matrix I I ℝ) i j ≤ 1 := by
    simp only [Matrix.one_apply]
    split_ifs <;> norm_num
  rw [Matrix.sub_apply]
  exact abs_le.mpr ⟨by linarith, by linarith⟩

/-- A finite constant read from the actual inverse column. -/
def inverseColumnMass (D : Data I) (j : I) : ℝ :=
  ∑ k, |(fundamentalMatrix D)⁻¹ k j|

/-- The exact transition average has an explicit O(1/N) error for every entry. -/
theorem average_error_bound (D : Data I) (hP : Matrix.IsIrreducible (transitionMatrix D))
    (N : ℕ) (hN : 0 < N) (i j : I) :
    |transitionAverage D N i j - D.pi j| ≤ (N : ℝ)⁻¹ * inverseColumnMass D j := by
  have he := congrFun (congrFun (average_sub_projection D hP N hN) i) j
  change transitionAverage D N i j - D.pi j =
    (N : ℝ)⁻¹ * ∑ k, (1 - transitionMatrix D ^ N) i k * (fundamentalMatrix D)⁻¹ k j at he
  rw [he, abs_mul, abs_of_nonneg (inv_nonneg.mpr (Nat.cast_nonneg N))]
  apply mul_le_mul_of_nonneg_left _ (inv_nonneg.mpr (Nat.cast_nonneg N))
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  apply Finset.sum_le_sum
  intro k _
  rw [abs_mul]
  exact mul_le_of_le_one_left (abs_nonneg _) (one_sub_power_bound D N i k)

/-- Every entry of the averaged powers converges to the actual stationary coordinate. -/
theorem transitionAverage_tendsto_entry (D : Data I)
    (hP : Matrix.IsIrreducible (transitionMatrix D)) (i j : I) :
    Tendsto (fun N => transitionAverage D N i j) atTop (𝓝 (D.pi j)) := by
  have hb : Tendsto (fun N : ℕ => (N : ℝ)⁻¹ * inverseColumnMass D j) atTop (𝓝 0) := by
    simpa only [one_div, zero_mul] using
      (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)).mul_const (inverseColumnMass D j)
  have he : Tendsto (fun N => transitionAverage D N i j - D.pi j) atTop (𝓝 0) := by
    apply squeeze_zero_norm' _ hb
    filter_upwards [eventually_ge_atTop 1] with N hN
    exact average_error_bound D hP N (by omega) i j
  have h := he.add_const (D.pi j)
  simpa using h

/-- Convergence holds for the full actual matrix, not only a selected stationary row. -/
theorem transitionAverage_tendsto (D : Data I) (hP : Matrix.IsIrreducible (transitionMatrix D)) :
    Tendsto (transitionAverage D) atTop (𝓝 (stationaryProjection D)) := by
  apply tendsto_pi_nhds.mpr
  intro i
  apply tendsto_pi_nhds.mpr
  intro j
  exact transitionAverage_tendsto_entry D hP i j

end Foundations.Entropy.Markov.Ergodic
