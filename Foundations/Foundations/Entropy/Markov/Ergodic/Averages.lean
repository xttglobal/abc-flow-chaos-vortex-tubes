/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Normed.Group.Continuity
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.MeasureTheory.Measure.Typeclasses.Probability

/-! Finite-prefix control of Cesàro averages; Walters, finite Markov shifts. -/
noncomputable section
open scoped BigOperators Topology
open Finset Filter
namespace Foundations.Entropy.Markov.Ergodic

/-- The totalized average is zero at length zero. -/
def scalarAverage (f : ℕ → ℝ) (N : ℕ) : ℝ := (N : ℝ)⁻¹ * ∑ k ∈ range N, f k

@[simp] theorem scalarAverage_zero (f : ℕ → ℝ) : scalarAverage f 0 = 0 := by simp [scalarAverage]

theorem scalarAverage_const (c : ℝ) (N : ℕ) (hN : 0 < N) :
    scalarAverage (fun _ => c) N = c := by
  simp [scalarAverage, inv_mul_cancel_left₀ (show (N : ℝ) ≠ 0 by exact_mod_cast hN.ne')]

/-- Removing a fixed prefix changes an average of [0,1]-valued terms by at most q/N. -/
theorem scalarAverage_shift_bound (f : ℕ → ℝ) (hf : ∀ n, 0 ≤ f n ∧ f n ≤ 1)
    (q N : ℕ) :
    |scalarAverage f N - scalarAverage (fun k => f (k+q)) N| ≤ (N : ℝ)⁻¹ * q := by
  have h1 := Finset.sum_range_add f N q
  have h2 := Finset.sum_range_add f q N
  simp_rw [Nat.add_comm q] at h2
  have he : (∑ k ∈ range N, f k) - (∑ k ∈ range N, f (k+q)) =
      (∑ k ∈ range q, f k) - (∑ k ∈ range q, f (N+k)) := by linarith
  have hlo : 0 ≤ ∑ k ∈ range q, f k := Finset.sum_nonneg (fun k _ => (hf k).1)
  have hhi : (∑ k ∈ range q, f k) ≤ (q : ℝ) := by
    simpa using Finset.sum_le_sum (s := range q) (fun k _ => (hf k).2)
  have hlo' : 0 ≤ ∑ k ∈ range q, f (N+k) := Finset.sum_nonneg (fun k _ => (hf (N+k)).1)
  have hhi' : (∑ k ∈ range q, f (N+k)) ≤ (q : ℝ) := by
    simpa using Finset.sum_le_sum (s := range q) (fun k _ => (hf (N+k)).2)
  unfold scalarAverage
  rw [← mul_sub, he, abs_mul, abs_of_nonneg (inv_nonneg.mpr (Nat.cast_nonneg N))]
  exact mul_le_mul_of_nonneg_left (abs_le.mpr ⟨by linarith, by linarith⟩)
    (inv_nonneg.mpr (Nat.cast_nonneg N))

/-- A fixed shift of a bounded sequence has the same Cesàro limit. -/
theorem scalarAverage_tendsto_of_shift (f : ℕ → ℝ) (hf : ∀ n, 0 ≤ f n ∧ f n ≤ 1)
    (q : ℕ) (L : ℝ)
    (h : Tendsto (scalarAverage (fun k => f (k+q))) atTop (𝓝 L)) :
    Tendsto (scalarAverage f) atTop (𝓝 L) := by
  have hz : Tendsto (fun N : ℕ => (N : ℝ)⁻¹ * q) atTop (𝓝 0) := by
    simpa only [one_div, zero_mul] using (tendsto_one_div_atTop_nhds_zero_nat (𝕜 := ℝ)).mul_const (q : ℝ)
  have he : Tendsto (fun N => scalarAverage f N - scalarAverage (fun k => f (k+q)) N)
      atTop (𝓝 0) := by
    exact squeeze_zero_norm' (f := fun N => scalarAverage f N -
      scalarAverage (fun k => f (k+q)) N)
      (Filter.Eventually.of_forall (fun N => by
        simpa only [Real.norm_eq_abs] using (scalarAverage_shift_bound f hf q N))) hz
  simpa using he.add h

end Foundations.Entropy.Markov.Ergodic
