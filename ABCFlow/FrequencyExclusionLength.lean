/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.Topology.Algebra.InfiniteSum.ENNReal
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Finite and countable length estimates for resonance exclusions.
No Diophantine or exponential-divisor premise is assumed or proved here. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory
open scoped ENNReal

namespace ABCFlow.FrequencyExclusion

theorem sum_reciprocal_successors (B : ℝ) (N : ℕ) :
    (∑ n ∈ Finset.range N, B / (((n : ℝ) + 1) * ((n : ℝ) + 2))) =
      B - B / ((N : ℝ) + 1) := by
  induction N with
  | zero => simp
  | succ N ih =>
    rw [Finset.sum_range_succ, ih]
    simp only [Nat.cast_succ, Nat.cast_add, Nat.cast_one]
    have h₁ : (N : ℝ) + 1 ≠ 0 := ne_of_gt (by positivity)
    have h₂ : (N : ℝ) + 2 ≠ 0 := ne_of_gt (by positivity)
    have h₃ : (N : ℝ) + 1 + 1 ≠ 0 := ne_of_gt (by positivity)
    field_simp [h₁, h₂, h₃]
    <;> ring

theorem sum_reciprocal_successors_le {B : ℝ} (hB : 0 ≤ B) (N : ℕ) :
    (∑ n ∈ Finset.range N, B / (((n : ℝ) + 1) * ((n : ℝ) + 2))) ≤ B := by
  rw [sum_reciprocal_successors]
  exact sub_le_self _ (div_nonneg hB (by positivity))

theorem tsum_ofReal_reciprocal_successors_le {B : ℝ} (hB : 0 ≤ B) :
    (∑' n : ℕ, ENNReal.ofReal
      (B / (((n : ℝ) + 1) * ((n : ℝ) + 2)))) ≤ ENNReal.ofReal B := by
  apply ENNReal.tsum_le_of_sum_range_le
  intro N
  rw [← ENNReal.ofReal_sum_of_nonneg (fun (n : ℕ) _ =>
    div_nonneg hB (show 0 ≤ ((n : ℝ) + 1) * ((n : ℝ) + 2) by positivity))]
  exact ENNReal.ofReal_le_ofReal (sum_reciprocal_successors_le hB N)

theorem volume_iUnion_le_of_reciprocal_successors {B : ℝ} (hB : 0 ≤ B)
    (U : ℕ → Set ℝ)
    (hU : ∀ n : ℕ, volume (U n) ≤ ENNReal.ofReal
      (B / (((n : ℝ) + 1) * ((n : ℝ) + 2)))) :
    volume (⋃ n : ℕ, U n) ≤ ENNReal.ofReal B := by
  calc
    volume (⋃ n : ℕ, U n) ≤ ∑' n : ℕ, volume (U n) := measure_iUnion_le U
    _ ≤ ∑' n : ℕ, ENNReal.ofReal
        (B / (((n : ℝ) + 1) * ((n : ℝ) + 2))) := ENNReal.tsum_le_tsum hU
    _ ≤ ENNReal.ofReal B := tsum_ofReal_reciprocal_successors_le hB

theorem volume_finite_equal_radius_intervals_le (P : Finset ℤ) (center : ℤ → ℝ)
    {r : ℝ} (hr : 0 ≤ r) :
    volume (⋃ p ∈ P, Set.Ioo (center p - r) (center p + r)) ≤
      ENNReal.ofReal ((P.card : ℝ) * (2 * r)) := by
  classical
  have hi (p : ℤ) : volume (Set.Ioo (center p - r) (center p + r)) =
      ENNReal.ofReal (2 * r) := by
    rw [Real.volume_Ioo]
    congr 1
    ring
  calc
    volume (⋃ p ∈ P, Set.Ioo (center p - r) (center p + r)) ≤
        ∑ p ∈ P, volume (Set.Ioo (center p - r) (center p + r)) :=
      measure_biUnion_finset_le P _
    _ = ∑ _p ∈ P, ENNReal.ofReal (2 * r) := by simp only [hi]
    _ = ENNReal.ofReal (∑ _p ∈ P, (2 * r)) :=
      (ENNReal.ofReal_sum_of_nonneg (fun _ _ => mul_nonneg (by norm_num) hr)).symm
    _ = ENNReal.ofReal ((P.card : ℝ) * (2 * r)) := by simp [nsmul_eq_mul]

end ABCFlow.FrequencyExclusion

