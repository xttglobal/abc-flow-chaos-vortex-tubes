/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SmoothSpatialFlow

/-!
# Higher spatial derivatives of the physical-time remainder

Removing a finite position polynomial leaves a series whose spatial
derivatives converge uniformly at every order. This supplies in particular
the second spatial derivative of the small-time remainder.
-/

set_option autoImplicit false

namespace ABCFlow.TimeTaylor

open Filter
open scoped Topology ContDiff

theorem remainder_eq_tsum (n : ℕ) (x : Space) (i : Fin 3) {t : ℝ} (ht : |t| < 1 / 2) :
    coverFlow t x i - polynomial n x t i =
      ∑' k, coefficient (k + (n + 1)) x i * t ^ (k + (n + 1)) := by
  rw [coverFlow_eq_tsum x i ht,
    ← (coefficient_series_summable x i ht).sum_add_tsum_nat_add (n + 1)]
  exact add_sub_cancel_left _ _

theorem remainder_iteratedFDeriv_eq_tsum (n m : ℕ) (x : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    iteratedFDeriv ℝ m (fun y => coverFlow t y i - polynomial n y t i) x =
      ∑' k, iteratedFDeriv ℝ m
        (fun y => coefficient (k + (n + 1)) y i * t ^ (k + (n + 1))) x := by
  have he : (fun y => coverFlow t y i - polynomial n y t i) =
      fun y => ∑' k, coefficient (k + (n + 1)) y i * t ^ (k + (n + 1)) :=
    funext fun y => remainder_eq_tsum n y i ht
  rw [he]
  have hr : ‖2 * |t|‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]; linarith
  apply iteratedFDeriv_tsum_apply (N := (m : ℕ∞))
    (f := fun (k : ℕ) (y : Space) => coefficient (k + (n + 1)) y i * t ^ (k + (n + 1)))
    (v := fun l (k : ℕ) => ((k + (n + 1) : ℕ) : ℝ) ^ l * (2 * |t|) ^ (k + (n + 1)))
    (fun k => (position_coefficient_contDiff (k + (n + 1)) i m).mul contDiff_const)
    (fun l _ => (summable_nat_add_iff (f := fun j : ℕ => (j : ℝ) ^ l * (2 * |t|) ^ j) (n + 1)).mpr
      (summable_pow_mul_geometric_of_norm_lt_one l hr))
    ?_ le_rfl x
  intro l k y _
  simpa only [← Nat.add_assoc, Nat.cast_add, Nat.cast_one] using
    coefficient_term_iteratedFDeriv_norm_le (k + n) l y i t

/-- The second spatial derivative of the linear-time remainder is
quadratic in time, uniformly over every initial state. -/
theorem remainder_one_second_derivative_bound (x : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 4) :
    ‖iteratedFDeriv ℝ 2 (fun y => coverFlow t y i - polynomial 1 y t i) x‖ ≤
      24 * |t| ^ 2 := by
  rw [remainder_iteratedFDeriv_eq_tsum 1 2 x i (by linarith)]
  have hgeom : HasSum (fun k : ℕ => (k + 2 : ℝ) * (1 / 2 : ℝ) ^ k) 6 := by
    have ha := hasSum_coe_mul_geometric_of_norm_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
    have hb := (hasSum_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
      (by norm_num : (1 / 2 : ℝ) < 1)).mul_left 2
    convert! ha.add hb using 1
    · funext k
      ring
    · norm_num
  have hb (k : ℕ) :
      ‖iteratedFDeriv ℝ 2 (fun y => coefficient (k + (1 + 1)) y i * t ^ (k + (1 + 1))) x‖ ≤
        ((k + 2 : ℝ) * (1 / 2 : ℝ) ^ k) * (2 * |t|) ^ 2 := by
    have he : (fun y => coefficient (k + (1 + 1)) y i * t ^ (k + (1 + 1))) =
        fun y => t ^ (k + 2) • coefficient ((k + 1) + 1) y i := by
      funext y
      simp only [smul_eq_mul, Nat.add_assoc]
      ring
    rw [he, iteratedFDeriv_const_smul_apply'
      (position_coefficient_contDiff ((k + 1) + 1) i 2).contDiffAt,
      norm_smul, Real.norm_eq_abs, abs_pow]
    calc
      _ ≤ |t| ^ (k + 2) * ((((k + 1 : ℕ) : ℝ) + 1) ^ 2 * 2 ^ ((k + 1) + 1) /
          (((k + 1 : ℕ) : ℝ) + 1)) :=
        mul_le_mul_of_nonneg_left (position_coefficient_iteratedFDeriv_norm_le (k + 1) 2 x i)
          (by positivity)
      _ = (k + 2 : ℝ) * (2 * |t|) ^ k * (2 * |t|) ^ 2 := by
        push_cast
        rw [show k + 1 + 1 = k + 2 by omega]
        have hk : (k + 1 + 1 : ℝ) ≠ 0 := by positivity
        field_simp
        rw [mul_pow, pow_add, pow_add]
        ring
      _ ≤ ((k + 2 : ℝ) * (1 / 2 : ℝ) ^ k) * (2 * |t|) ^ 2 := by
        gcongr
        linarith
  have hmajor := hgeom.mul_right ((2 * |t|) ^ 2)
  have hs : Summable (fun k =>
      ‖iteratedFDeriv ℝ 2 (fun y => coefficient (k + (1 + 1)) y i * t ^ (k + (1 + 1))) x‖) :=
    Summable.of_nonneg_of_le (fun _ => norm_nonneg _) hb hmajor.summable
  calc
    _ ≤ ∑' k, ‖iteratedFDeriv ℝ 2
        (fun y => coefficient (k + (1 + 1)) y i * t ^ (k + (1 + 1))) x‖ := norm_tsum_le_tsum_norm hs
    _ ≤ ∑' k : ℕ, ((k + 2 : ℝ) * (1 / 2 : ℝ) ^ k) * (2 * |t|) ^ 2 :=
      hs.tsum_le_tsum hb hmajor.summable
    _ = 24 * |t| ^ 2 := by rw [hmajor.tsum_eq]; ring

end ABCFlow.TimeTaylor
