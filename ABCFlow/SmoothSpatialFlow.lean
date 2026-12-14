/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HigherSpatialJets
import ABCFlow.SpatialFlow

/-!
# Smooth dependence of the actual flow on the initial state

All spatial derivatives of the Taylor series have summable polynomial
times geometric majorants. Termwise differentiation to every finite order
and the flow composition law prove spatial smoothness at every real time.
-/

set_option autoImplicit false

namespace ABCFlow

open Filter
open scoped Topology ContDiff

namespace TimeTaylor

theorem coefficient_term_iteratedFDeriv_norm_le (n m : ℕ) (x : Space) (i : Fin 3) (t : ℝ) :
    ‖iteratedFDeriv ℝ m (fun y => coefficient (n + 1) y i * t ^ (n + 1)) x‖ ≤
      (n + 1 : ℝ) ^ m * (2 * |t|) ^ (n + 1) := by
  have he : (fun y => coefficient (n + 1) y i * t ^ (n + 1)) =
      fun y => t ^ (n + 1) • coefficient (n + 1) y i := by
    funext y
    exact mul_comm _ _
  rw [he, iteratedFDeriv_const_smul_apply'
    (position_coefficient_contDiff (n + 1) i m).contDiffAt,
    norm_smul, Real.norm_eq_abs, abs_pow, mul_pow]
  calc
    _ ≤ |t| ^ (n + 1) * (((n + 1 : ℝ) ^ m * 2 ^ (n + 1)) / (n + 1)) :=
      mul_le_mul_of_nonneg_left (position_coefficient_iteratedFDeriv_norm_le n m x i)
        (by positivity)
    _ ≤ |t| ^ (n + 1) * ((n + 1 : ℝ) ^ m * 2 ^ (n + 1)) :=
      mul_le_mul_of_nonneg_left
        (div_le_self (by positivity) (by linarith [Nat.cast_nonneg (α := ℝ) n])) (by positivity)
    _ = _ := by ring

end TimeTaylor

theorem coverFlow_coordinate_contDiff_spatial_small {t : ℝ} (ht : |t| < 1 / 2)
    (i : Fin 3) (r : ℕ∞) : ContDiff ℝ r (fun x => coverFlow t x i) := by
  have he : (fun x => coverFlow t x i) =
      fun x => ∑' n, TimeTaylor.coefficient n x i * t ^ n :=
    funext fun x => TimeTaylor.coverFlow_eq_tsum x i ht
  rw [he]
  have hr : ‖2 * |t|‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]; linarith
  apply contDiff_tsum_of_eventually
    (f := fun n x => TimeTaylor.coefficient n x i * t ^ n)
    (v := fun m (n : ℕ) => (n : ℝ) ^ m * (2 * |t|) ^ n)
    (fun n => (position_coefficient_contDiff n i r).mul contDiff_const)
    (fun m _ => summable_pow_mul_geometric_of_norm_lt_one m hr)
  intro m _
  rw [Nat.cofinite_eq_atTop]
  filter_upwards [eventually_ge_atTop 1] with n hn
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  intro x
  simpa only [Nat.succ_eq_add_one, Nat.cast_add, Nat.cast_one] using
    TimeTaylor.coefficient_term_iteratedFDeriv_norm_le k m x i t

theorem coverFlow_contDiff_spatial_small {t : ℝ} (ht : |t| < 1 / 2) (r : ℕ∞) :
    ContDiff ℝ r (coverFlow t) :=
  contDiff_pi.mpr fun i => coverFlow_coordinate_contDiff_spatial_small ht i r

/-- Smooth spatial dependence of the actual flow, for every physical time. -/
theorem coverFlow_contDiff_spatial (t : ℝ) (r : ℕ∞) : ContDiff ℝ r (coverFlow t) := by
  obtain ⟨n, hn⟩ := exists_nat_gt (2 * |t|)
  have hnpos : (0 : ℝ) < n := lt_of_le_of_lt (by positivity) hn
  have hsmall : |t / n| < 1 / 2 := by
    rw [abs_div, abs_of_pos hnpos, div_lt_iff₀ hnpos]
    linarith
  have hd (k : ℕ) : ContDiff ℝ r (coverFlow ((k : ℝ) * (t / n))) := by
    induction k with
    | zero => simpa using (contDiff_id : ContDiff ℝ r (id : Space → Space))
    | succ k ih =>
      have he : ((k + 1 : ℕ) : ℝ) * (t / n) = t / n + (k : ℝ) * (t / n) := by
        push_cast
        ring
      rw [he]
      change ContDiff ℝ r (fun x => coverFlow (t / n + (k : ℝ) * (t / n)) x)
      simp_rw [Flow.map_add]
      exact (coverFlow_contDiff_spatial_small hsmall r).comp ih
  simpa only [mul_div_cancel₀ t hnpos.ne'] using hd n

end ABCFlow
