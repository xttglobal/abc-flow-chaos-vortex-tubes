/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ThirdSpatialBounds

/-! A uniform rational majorant for actual fourth spatial derivatives of the
ABC flow. It bounds the derivative needed to transport third-derivative data
from a numerical center to every point of an actual source family. No new ODE
integration or numerical certificate is asserted here. -/

set_option autoImplicit false

namespace ABCFlow

noncomputable def fourthSpatialMajorant (r : ℝ) : ℝ :=
  r * (1 + 4 * r + r ^ 2) / (1 - r) ^ 4

theorem fourthSpatialMajorant_nonneg {r : ℝ} (hr0 : 0 ≤ r) (hr : r < 1) :
    0 ≤ fourthSpatialMajorant r := by
  unfold fourthSpatialMajorant
  have hd : 0 < 1 - r := by linarith
  positivity

theorem fourthSpatialMajorant_mono {a b : ℝ} (ha0 : 0 ≤ a) (hab : a ≤ b) (hb : b < 1) :
    fourthSpatialMajorant a ≤ fourthSpatialMajorant b := by
  have hb0 := ha0.trans hab
  have hpoly : 1 + 4 * a + a ^ 2 ≤ 1 + 4 * b + b ^ 2 := by
    have hsquare := pow_le_pow_left₀ ha0 hab 2
    nlinarith
  unfold fourthSpatialMajorant
  exact div_le_div₀ (by positivity)
    (mul_le_mul hab hpoly (by positivity) hb0) (by positivity)
    (pow_le_pow_left₀ (by linarith) (by linarith) 4)

private theorem cube_choose_identity (k : ℕ) :
    (k + 1 : ℝ) ^ 3 =
      6 * ((k + 3).choose 3 : ℝ) - 6 * ((k + 2).choose 2 : ℝ) + (k + 1) := by
  have h : (k + 3 : ℝ) * ((k + 2).choose 2 : ℝ) =
      ((k + 3).choose 3 : ℝ) * 3 := by
    exact_mod_cast Nat.add_one_mul_choose_eq (k + 2) 2
  rw [Nat.cast_choose_two] at h ⊢
  push_cast at h ⊢
  nlinarith

/-- Exact cubic-weighted geometric series; absolute convergence is inherited
from the three binomial-geometric series of orders three, two and one. -/
theorem fourthSpatialMajorant_hasSum {r : ℝ} (hr : ‖r‖ < 1) :
    HasSum (fun k : ℕ => (k + 1 : ℝ) ^ 3 * r ^ (k + 1))
      (fourthSpatialMajorant r) := by
  have ha := (hasSum_choose_mul_geometric_of_norm_lt_one 3 hr).mul_left 6
  have hb := (hasSum_choose_mul_geometric_of_norm_lt_one 2 hr).mul_left 6
  have hc := hasSum_choose_mul_geometric_of_norm_lt_one 1 hr
  have hd : 1 - r ≠ 0 := by
    have hh := le_abs_self r
    rw [← Real.norm_eq_abs] at hh
    linarith
  convert! ((ha.sub hb).add hc).mul_right r using 1
  · funext k
    rw [cube_choose_identity]
    simp only [Nat.choose_one_right, Nat.cast_add, Nat.cast_one, pow_succ]
    ring
  · unfold fourthSpatialMajorant
    field_simp
    ring

theorem fourth_coefficient_term_norm_le (n : ℕ) (x : Space) (i : Fin 3) (t : ℝ) :
    ‖iteratedFDeriv ℝ 4
      (fun y => TimeTaylor.coefficient (n + 1) y i * t ^ (n + 1)) x‖ ≤
      (n + 1 : ℝ) ^ 3 * (2 * |t|) ^ (n + 1) := by
  have he : (fun y => TimeTaylor.coefficient (n + 1) y i * t ^ (n + 1)) =
      fun y => t ^ (n + 1) • TimeTaylor.coefficient (n + 1) y i := by
    funext y
    exact mul_comm _ _
  rw [he, iteratedFDeriv_const_smul_apply'
    (position_coefficient_contDiff (n + 1) i 4).contDiffAt,
    norm_smul, Real.norm_eq_abs, abs_pow]
  calc
    _ ≤ |t| ^ (n + 1) * (((n + 1 : ℝ) ^ 4 * 2 ^ (n + 1)) / (n + 1)) :=
      mul_le_mul_of_nonneg_left (position_coefficient_iteratedFDeriv_norm_le n 4 x i)
        (by positivity)
    _ = _ := by
      have hn : (n + 1 : ℝ) ≠ 0 := by positivity
      field_simp
      rw [mul_pow]
      ring

/-- Actual fourth coordinate derivative, uniformly over every initial point
in physical coordinates, with the original signed physical time. -/
theorem coverFlow_fourth_coordinate_norm_le (x : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    ‖iteratedFDeriv ℝ 4 (fun y => coverFlow t y i) x‖ ≤
      fourthSpatialMajorant (2 * |t|) := by
  have hp : iteratedFDeriv ℝ 4 (fun y : Space => y i) x = 0 := by
    ext v
    rw [iteratedFDeriv_succ_apply_right]
    simp only [(hasFDerivAt_apply i _).fderiv, iteratedFDeriv_succ_const]
    rfl
  have hf : ContDiff ℝ 4 (fun y => coverFlow t y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp
      (coverFlow_contDiff_spatial t 4)
  have hpr : ContDiff ℝ 4 (fun y : Space => y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff
  have he := TimeTaylor.remainder_iteratedFDeriv_eq_tsum 0 4 x i ht
  simp only [TimeTaylor.polynomial, Nat.zero_add, Finset.range_one, Finset.sum_singleton,
    TimeTaylor.coefficient_zero, pow_zero, mul_one] at he
  rw [fun_iteratedFDeriv_sub_apply hf.contDiffAt hpr.contDiffAt, hp, sub_zero] at he
  rw [he]
  have hr : ‖2 * |t|‖ < 1 := by
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    linarith
  have hsum := fourthSpatialMajorant_hasSum hr
  have hb (k : ℕ) := fourth_coefficient_term_norm_le k x i t
  have hs := Summable.of_nonneg_of_le (fun k => norm_nonneg _) hb hsum.summable
  exact (norm_tsum_le_tsum_norm hs).trans
    ((hs.tsum_le_tsum hb hsum.summable).trans_eq hsum.tsum_eq)

end ABCFlow

