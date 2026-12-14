/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SpatialJets
import Mathlib.Analysis.Calculus.SmoothSeries

/-!
# Differentiability of the actual flow in its initial state

For `|t| < 1/2`, the physical-time Taylor series and its spatial derivative
series converge. The proved remainder identifies this series with the
actual ODE solution. Composition of short-time maps then gives spatial
differentiability at arbitrary positive and negative physical times.
-/

set_option autoImplicit false

namespace ABCFlow

open Filter
open scoped Topology

namespace TimeTaylor

theorem coefficient_term_norm_le (n : ℕ) (x : Space) (i : Fin 3) (t : ℝ) :
    ‖coefficient (n + 1) x i * t ^ (n + 1)‖ ≤ (2 * |t|) ^ (n + 1) := by
  rw [Real.norm_eq_abs, abs_mul, abs_pow, mul_pow]
  exact mul_le_mul_of_nonneg_right
    ((position_coefficient_abs_le n x i).trans
      (div_le_self (by positivity) (by linarith [Nat.cast_nonneg (α := ℝ) n]))) (by positivity)

theorem coefficient_series_summable (x : Space) (i : Fin 3) {t : ℝ} (ht : |t| < 1 / 2) :
    Summable (fun n => coefficient n x i * t ^ n) := by
  have hr : 2 * |t| < 1 := by linarith
  apply (summable_geometric_of_lt_one (by positivity) hr).of_norm_bounded_eventually_nat
  filter_upwards [eventually_ge_atTop 1] with n hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  exact coefficient_term_norm_le k x i t

theorem polynomial_tendsto (x : Space) (i : Fin 3) {t : ℝ} (ht : |t| < 1 / 2) :
    Tendsto (fun n => polynomial n x t i) atTop (𝓝 (coverFlow t x i)) := by
  rw [tendsto_iff_dist_tendsto_zero]
  have hr : 2 * |t| < 1 := by linarith
  have hlim := (tendsto_pow_atTop_nhds_zero_of_lt_one (by positivity) hr).comp
    (tendsto_add_atTop_nat 1)
  refine squeeze_zero (fun n => dist_nonneg) (fun n => ?_) hlim
  rw [Real.dist_eq, abs_sub_comm]
  exact (coverFlow_uniform_taylor_error_signed n x i t).trans <| by
    change _ ≤ (2 * |t|) ^ (n + 1)
    rw [mul_pow]
    exact mul_le_mul_of_nonneg_right
      (div_le_self (by positivity) (by linarith [Nat.cast_nonneg (α := ℝ) n])) (by positivity)

/-- Equality with the actual solution, not a definition of a replacement
flow by a formal power series. -/
theorem coverFlow_eq_tsum (x : Space) (i : Fin 3) {t : ℝ} (ht : |t| < 1 / 2) :
    coverFlow t x i = ∑' n, coefficient n x i * t ^ n := by
  exact tendsto_nhds_unique (polynomial_tendsto x i ht)
    ((coefficient_series_summable x i ht).hasSum.tendsto_sum_nat.comp (tendsto_add_atTop_nat 1))

theorem coefficient_term_fderiv_norm_le (n : ℕ) (x : Space) (i : Fin 3) (t : ℝ) :
    ‖fderiv ℝ (fun y => coefficient n y i * t ^ n) x‖ ≤ (2 * |t|) ^ n := by
  rw [fderiv_mul_const (position_coefficient_differentiable n i x), norm_smul,
    Real.norm_eq_abs, abs_pow, mul_pow]
  calc
    _ ≤ |t| ^ n * 2 ^ n := mul_le_mul_of_nonneg_left
      (position_coefficient_fderiv_norm_le n x i) (by positivity)
    _ = _ := mul_comm _ _

theorem coefficient_fderiv_series_summable (x : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    Summable (fun n => (t ^ n) • fderiv ℝ (fun y => coefficient n y i) x) := by
  have hr : 2 * |t| < 1 := by linarith
  apply (summable_geometric_of_lt_one (by positivity) hr).of_norm_bounded
  intro n
  simpa only [fderiv_mul_const (position_coefficient_differentiable n i x)] using!
    coefficient_term_fderiv_norm_le n x i t

end TimeTaylor

theorem coverFlow_coordinate_hasFDerivAt_small {t : ℝ} (ht : |t| < 1 / 2)
    (x : Space) (i : Fin 3) :
    HasFDerivAt (fun y => coverFlow t y i)
      (∑' n, (t ^ n) • fderiv ℝ (fun y => TimeTaylor.coefficient n y i) x) x := by
  have hr : 2 * |t| < 1 := by linarith
  have h := hasFDerivAt_tsum (summable_geometric_of_lt_one (by positivity) hr)
    (f := fun n y => TimeTaylor.coefficient n y i * t ^ n)
    (fun n y => (position_coefficient_differentiable n i y).hasFDerivAt.mul_const (t ^ n))
    (fun n y => by
      simpa only [fderiv_mul_const (position_coefficient_differentiable n i y)] using
        TimeTaylor.coefficient_term_fderiv_norm_le n y i t)
    (TimeTaylor.coefficient_series_summable x i ht) x
  have he : (fun y => coverFlow t y i) =
      (fun y => ∑' n, TimeTaylor.coefficient n y i * t ^ n) :=
    funext fun y => TimeTaylor.coverFlow_eq_tsum y i ht
  rw [he]
  exact h

theorem coverFlow_differentiable_small {t : ℝ} (ht : |t| < 1 / 2) :
    Differentiable ℝ (coverFlow t) := by
  rw [differentiable_pi]
  exact fun i x => (coverFlow_coordinate_hasFDerivAt_small ht x i).differentiableAt

theorem coverFlow_coordinate_contDiff_one_small {t : ℝ} (ht : |t| < 1 / 2)
    (i : Fin 3) : ContDiff ℝ 1 (fun x => coverFlow t x i) := by
  rw [contDiff_one_iff_hasFDerivAt]
  refine ⟨fun x => ∑' n, (t ^ n) • fderiv ℝ (fun y => TimeTaylor.coefficient n y i) x,
    ?_, fun x => coverFlow_coordinate_hasFDerivAt_small ht x i⟩
  have hr : 2 * |t| < 1 := by linarith
  apply continuous_tsum (fun n =>
    ((position_coefficient_contDiff n i 1).continuous_fderiv (by simp)).const_smul (t ^ n))
    (summable_geometric_of_lt_one (by positivity) hr)
  intro n x
  simpa only [fderiv_mul_const (position_coefficient_differentiable n i x)] using!
    TimeTaylor.coefficient_term_fderiv_norm_le n x i t

theorem coverFlow_contDiff_one_small {t : ℝ} (ht : |t| < 1 / 2) :
    ContDiff ℝ 1 (coverFlow t) :=
  contDiff_pi.mpr fun i => coverFlow_coordinate_contDiff_one_small ht i

/-- The spatial derivative is continuous for every fixed physical time. -/
theorem coverFlow_contDiff_one (t : ℝ) : ContDiff ℝ 1 (coverFlow t) := by
  obtain ⟨n, hn⟩ := exists_nat_gt (2 * |t|)
  have hnpos : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) hn
  have hsmall : |t / n| < 1 / 2 := by
    rw [abs_div, abs_of_pos hnpos, div_lt_iff₀ hnpos]
    linarith
  have hd (k : ℕ) : ContDiff ℝ 1 (coverFlow ((k : ℝ) * (t / n))) := by
    induction k with
    | zero => simpa using (contDiff_id : ContDiff ℝ 1 (id : Space → Space))
    | succ k ih =>
      have he : ((k + 1 : ℕ) : ℝ) * (t / n) = t / n + (k : ℝ) * (t / n) := by
        push_cast
        ring
      rw [he]
      change ContDiff ℝ 1 (fun x => coverFlow (t / n + (k : ℝ) * (t / n)) x)
      simp_rw [Flow.map_add]
      exact (coverFlow_contDiff_one_small hsmall).comp ih
  simpa only [mul_div_cancel₀ t hnpos.ne'] using hd n

/-- Spatial differentiability for every physical time. -/
theorem coverFlow_differentiable (t : ℝ) : Differentiable ℝ (coverFlow t) :=
  (coverFlow_contDiff_one t).differentiable (by simp)

theorem coverFlow_continuous_fderiv (t : ℝ) : Continuous (fderiv ℝ (coverFlow t)) :=
  (coverFlow_contDiff_one t).continuous_fderiv (by simp)

end ABCFlow
