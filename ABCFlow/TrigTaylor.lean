/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Taylor
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic

/-! # Rigorous polynomial enclosures of sine and cosine -/

namespace ABCFlow.TrigTaylor

open Set

noncomputable def sinPoly (x : ℝ) : ℝ := x - x ^ 3 / 6 + x ^ 5 / 120 - x ^ 7 / 5040
noncomputable def cosPoly (x : ℝ) : ℝ := 1 - x ^ 2 / 2 + x ^ 4 / 24 - x ^ 6 / 720 + x ^ 8 / 40320

theorem sin_taylor_eq {x : ℝ} (hx : 0 < x) :
    taylorWithinEval Real.sin 8 (Icc 0 x) 0 x = sinPoly x := by
  rw [taylor_within_apply]
  simp_rw [Real.iteratedDerivWithin_sin_Icc _ hx (left_mem_Icc.mpr hx.le)]
  norm_num [Finset.sum_range_succ, Real.iteratedDeriv_add_one_sin,
    Real.iteratedDeriv_add_one_cos, sinPoly]
  ring

theorem cos_taylor_eq {x : ℝ} (hx : 0 < x) :
    taylorWithinEval Real.cos 8 (Icc 0 x) 0 x = cosPoly x := by
  rw [taylor_within_apply]
  simp_rw [Real.iteratedDerivWithin_cos_Icc _ hx (left_mem_Icc.mpr hx.le)]
  norm_num [Finset.sum_range_succ, Real.iteratedDeriv_add_one_sin,
    Real.iteratedDeriv_add_one_cos, cosPoly]
  ring

theorem abs_sin_sub_poly_le {x : ℝ} (hx : 0 ≤ x) :
    |Real.sin x - sinPoly x| ≤ x ^ 9 / 362880 := by
  rcases hx.eq_or_lt with h | h
  · subst x; norm_num [sinPoly]
  obtain ⟨y, _, hy⟩ := taylor_mean_remainder_lagrange_iteratedDeriv
    (n := 8) h.ne (Real.contDiff_sin.contDiffOn)
  rw [uIcc_of_le h.le, sin_taylor_eq h] at hy
  rw [hy]
  have hb := Real.abs_iteratedDeriv_sin_le_one 9 y
  simpa [abs_mul, abs_div, abs_pow, abs_of_nonneg hx, Nat.factorial] using!
    div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hb (pow_nonneg hx 9))
      (by norm_num : (0 : ℝ) ≤ 362880)

theorem abs_cos_sub_poly_le {x : ℝ} (hx : 0 ≤ x) :
    |Real.cos x - cosPoly x| ≤ x ^ 9 / 362880 := by
  rcases hx.eq_or_lt with h | h
  · subst x; norm_num [cosPoly]
  obtain ⟨y, _, hy⟩ := taylor_mean_remainder_lagrange_iteratedDeriv
    (n := 8) h.ne (Real.contDiff_cos.contDiffOn)
  rw [uIcc_of_le h.le, cos_taylor_eq h] at hy
  rw [hy]
  have hb := Real.abs_iteratedDeriv_cos_le_one 9 y
  simpa [abs_mul, abs_div, abs_pow, abs_of_nonneg hx, Nat.factorial] using!
    div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_right hb (pow_nonneg hx 9))
      (by norm_num : (0 : ℝ) ≤ 362880)

theorem sin_lower_of_le {a x : ℝ} (ha : 0 ≤ a) (hax : a ≤ x)
    (hx : x ≤ Real.pi / 2) : sinPoly a - a ^ 9 / 362880 ≤ Real.sin x := by
  have hp := (abs_le.mp (abs_sin_sub_poly_le ha)).1
  have hm := Real.sin_le_sin_of_le_of_le_pi_div_two
    (show -(Real.pi / 2) ≤ a by linarith [Real.pi_pos]) hx hax
  linarith

theorem cos_lower_of_le {x b : ℝ} (hx : 0 ≤ x) (hxb : x ≤ b)
    (hb : b ≤ Real.pi) : cosPoly b - b ^ 9 / 362880 ≤ Real.cos x := by
  have hp := (abs_le.mp (abs_cos_sub_poly_le (hx.trans hxb))).1
  have hm := Real.cos_le_cos_of_nonneg_of_le_pi hx hb hxb
  linarith

end ABCFlow.TrigTaylor
