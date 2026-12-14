/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SecondVariationalTaylor
import Mathlib.Data.Nat.Choose.Cast

/-! # A rational majorant for the third spatial derivative of the actual flow -/

set_option autoImplicit false

namespace ABCFlow

noncomputable def thirdSpatialMajorant (r : ℝ) : ℝ := r * (1 + r) / (1 - r) ^ 3

theorem thirdSpatialMajorant_nonneg {r : ℝ} (hr0 : 0 ≤ r) (hr : r < 1) :
    0 ≤ thirdSpatialMajorant r := by
  unfold thirdSpatialMajorant
  have hd : 0 < 1 - r := by linarith
  positivity

theorem thirdSpatialMajorant_mono {a b : ℝ} (ha0 : 0 ≤ a) (hab : a ≤ b) (hb : b < 1) :
    thirdSpatialMajorant a ≤ thirdSpatialMajorant b := by
  have hb0 := ha0.trans hab
  unfold thirdSpatialMajorant
  exact div_le_div₀ (by positivity)
    (mul_le_mul hab (by linarith) (by positivity) hb0) (by positivity)
    (pow_le_pow_left₀ (by linarith) (by linarith) 3)

/-- The second derivative of the time-zero map vanishes, so the complete
Hessian is the degree-zero time-series remainder. -/
theorem coverFlow_second_coordinate_norm_le (x : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    ‖iteratedFDeriv ℝ 2 (fun y => coverFlow t y i) x‖ ≤ TimeTaylor.secondTail 0 (2 * |t|) := by
  have hp : iteratedFDeriv ℝ 2 (fun y : Space => y i) x = 0 := by
    ext v
    rw [iteratedFDeriv_succ_apply_right]
    simp only [(hasFDerivAt_apply i _).fderiv, iteratedFDeriv_succ_const]
    rfl
  have hf : ContDiff ℝ 2 (fun y => coverFlow t y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t 2)
  have hpr : ContDiff ℝ 2 (fun y : Space => y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff
  have h := TimeTaylor.remainder_second_derivative_bound 0 x i ht
  simp only [TimeTaylor.polynomial, Nat.zero_add, Finset.range_one, Finset.sum_singleton,
    TimeTaylor.coefficient_zero, pow_zero, mul_one] at h
  rwa [fun_iteratedFDeriv_sub_apply hf.contDiffAt hpr.contDiffAt, hp, sub_zero] at h

theorem flowHessian_supNorm_le (x u v : Space) {t : ℝ} (ht : |t| < 1 / 2) :
    ‖flowHessian t x u v‖ ≤ TimeTaylor.secondTail 0 (2 * |t|) * (‖u‖ * ‖v‖) := by
  have hB := TimeTaylor.secondTail_nonneg 0 (show 0 ≤ 2 * |t| by positivity)
    (show 2 * |t| < 1 by linarith)
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  rw [flowHessian_coordinate]
  have h := (iteratedFDeriv ℝ 2 (fun y => coverFlow t y i) x).le_opNorm ![u, v]
  have h' := mul_le_mul_of_nonneg_right (coverFlow_second_coordinate_norm_le x i ht)
    (show 0 ≤ ∏ j : Fin 2, ‖(![u, v] j)‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
  simpa only [Fin.prod_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.prod_univ_zero, mul_one] using h.trans h'

theorem thirdSpatialMajorant_hasSum {r : ℝ} (hr : ‖r‖ < 1) :
    HasSum (fun k : ℕ => (k + 1 : ℝ) ^ 2 * r ^ (k + 1)) (thirdSpatialMajorant r) := by
  have ha := (hasSum_choose_mul_geometric_of_norm_lt_one 2 hr).mul_left 2
  have hb := hasSum_choose_mul_geometric_of_norm_lt_one 1 hr
  have hd : 1 - r ≠ 0 := by
    have hh := le_abs_self r
    rw [← Real.norm_eq_abs] at hh
    linarith
  convert! (ha.sub hb).mul_right r using 1
  · funext k
    rw [Nat.cast_choose_two]
    simp only [Nat.choose_one_right, Nat.cast_add, Nat.cast_ofNat, Nat.cast_one, pow_succ]
    ring
  · unfold thirdSpatialMajorant
    field_simp
    ring

theorem third_coefficient_term_norm_le (n : ℕ) (x : Space) (i : Fin 3) (t : ℝ) :
    ‖iteratedFDeriv ℝ 3 (fun y => TimeTaylor.coefficient (n + 1) y i * t ^ (n + 1)) x‖ ≤
      (n + 1 : ℝ) ^ 2 * (2 * |t|) ^ (n + 1) := by
  have he : (fun y => TimeTaylor.coefficient (n + 1) y i * t ^ (n + 1)) =
      fun y => t ^ (n + 1) • TimeTaylor.coefficient (n + 1) y i := by
    funext y
    exact mul_comm _ _
  rw [he, iteratedFDeriv_const_smul_apply'
    (position_coefficient_contDiff (n + 1) i 3).contDiffAt,
    norm_smul, Real.norm_eq_abs, abs_pow]
  calc
    _ ≤ |t| ^ (n + 1) * (((n + 1 : ℝ) ^ 3 * 2 ^ (n + 1)) / (n + 1)) :=
      mul_le_mul_of_nonneg_left (position_coefficient_iteratedFDeriv_norm_le n 3 x i) (by positivity)
    _ = _ := by
      have hn : (n + 1 : ℝ) ≠ 0 := by positivity
      field_simp
      rw [mul_pow]
      ring

/-- Uniform third-derivative bound in the coordinate sup norm, for every
initial point. Its rational expression is finite when `|t| < 1/2`. -/
theorem coverFlow_third_coordinate_norm_le (x : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    ‖iteratedFDeriv ℝ 3 (fun y => coverFlow t y i) x‖ ≤ thirdSpatialMajorant (2 * |t|) := by
  have hp : iteratedFDeriv ℝ 3 (fun y : Space => y i) x = 0 := by
    ext v
    rw [iteratedFDeriv_succ_apply_right]
    simp only [(hasFDerivAt_apply i _).fderiv, iteratedFDeriv_succ_const]
    rfl
  have hf : ContDiff ℝ 3 (fun y => coverFlow t y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t 3)
  have he := TimeTaylor.remainder_iteratedFDeriv_eq_tsum 0 3 x i ht
  have hpr : ContDiff ℝ 3 (fun y : Space => y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff
  simp only [TimeTaylor.polynomial, Nat.zero_add, Finset.range_one, Finset.sum_singleton,
    TimeTaylor.coefficient_zero, pow_zero, mul_one] at he
  rw [fun_iteratedFDeriv_sub_apply hf.contDiffAt hpr.contDiffAt, hp, sub_zero] at he
  rw [he]
  have hr : ‖2 * |t|‖ < 1 := by rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]; linarith
  have hsum := thirdSpatialMajorant_hasSum hr
  have hb (k : ℕ) := third_coefficient_term_norm_le k x i t
  have hs := Summable.of_nonneg_of_le (fun k => norm_nonneg _) hb hsum.summable
  exact (norm_tsum_le_tsum_norm hs).trans ((hs.tsum_le_tsum hb hsum.summable).trans_eq hsum.tsum_eq)

end ABCFlow
