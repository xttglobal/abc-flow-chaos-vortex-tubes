/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticEnclosure
import ABCFlow.VariationalChecker

/-! # Exact rational pads for quadratic spatial transport -/

set_option autoImplicit false

namespace ABCFlow.RationalQuadraticBounds

open JetChecker

def thirdRadius (T : Interval) : ℚ :=
  let r := 2 * TrigInterval.magnitude T
  r * (1 + r) / (1 - r) ^ 3

def secondRadius (T : Interval) : ℚ :=
  let r := 2 * TrigInterval.magnitude T
  r / (1 - r) ^ 2

theorem magnitude_cast_lt {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2) :
    (TrigInterval.magnitude T : ℝ) < 1 / 2 := by
  have hh : (TrigInterval.magnitude T : ℝ) < ((1 / 2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
  norm_num at hh ⊢
  exact hh

theorem thirdRadius_nonneg {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2) :
    0 ≤ thirdRadius T := by
  have hm := VariationalChecker.magnitude_nonneg T
  have hd : 0 < 1 - 2 * TrigInterval.magnitude T := by linarith
  unfold thirdRadius
  positivity

theorem secondRadius_nonneg (T : Interval) : 0 ≤ secondRadius T :=
  div_nonneg (mul_nonneg (by norm_num) (VariationalChecker.magnitude_nonneg T)) (sq_nonneg _)

theorem third_le {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2)
    {t : ℝ} (ht : t ∈ T) : thirdSpatialMajorant (2 * |t|) ≤ (thirdRadius T : ℝ) := by
  unfold thirdRadius
  push_cast
  exact thirdSpatialMajorant_mono (by positivity)
    (mul_le_mul_of_nonneg_left (TrigInterval.abs_le_magnitude ht) (by norm_num))
    (by linarith [magnitude_cast_lt hT])

theorem second_le {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2)
    {t : ℝ} (ht : t ∈ T) : TimeTaylor.secondTail 0 (2 * |t|) ≤ (secondRadius T : ℝ) := by
  have h := TimeTaylor.secondTail_mono 0 (show 0 ≤ 2 * |t| by positivity)
    (mul_le_mul_of_nonneg_left (TrigInterval.abs_le_magnitude ht) (by norm_num : (0 : ℝ) ≤ 2))
    (show 2 * (TrigInterval.magnitude T : ℝ) < 1 by linarith [magnitude_cast_lt hT])
  apply h.trans_eq
  unfold TimeTaylor.secondTail secondRadius
  push_cast
  have hd : 1 - 2 * (TrigInterval.magnitude T : ℝ) ≠ 0 := by linarith [magnitude_cast_lt hT]
  field_simp
  ring

def quadraticPad (T : Interval) (D : Box) : ℚ :=
  thirdRadius T / 6 * VariationalChecker.boxMagnitude D ^ 3

theorem quadratic_error_le {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2)
    {t : ℝ} (ht : t ∈ T) (x : Space) {D : Box} {δ : Space} (hδ : ∀ i, δ i ∈ D i) :
    ‖coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ -
        (1 / 2 : ℝ) • flowHessian t x δ δ‖ ≤ (quadraticPad T D : ℝ) := by
  apply (coverFlow_quadratic_error x δ ((TrigInterval.abs_le_magnitude ht).trans_lt
    (magnitude_cast_lt hT))).trans
  unfold quadraticPad
  push_cast
  have hc : (0 : ℝ) ≤ thirdRadius T := by exact_mod_cast thirdRadius_nonneg hT
  exact mul_le_mul (div_le_div_of_nonneg_right (third_le hT ht) (by norm_num))
    (pow_le_pow_left₀ (norm_nonneg _) (VariationalChecker.norm_le_boxMagnitude hδ) 3)
    (by positivity) (by positivity)

def quadraticLinearPad (T : Interval) (L W : Box) : ℚ :=
  let a := VariationalChecker.boxMagnitude L
  let b := VariationalChecker.boxMagnitude W
  thirdRadius T / 6 * (a + b) ^ 3 + secondRadius T * (a * b + b ^ 2 / 2)

/-- `L` bounds the linear source displacement and `W` bounds the sum of
the existing quadratic part and the remainder. Both are retained when
computing the cubic tail and mixed-curvature error. -/
theorem quadratic_linear_error_le {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2)
    {t : ℝ} (ht : t ∈ T) (x : Space) {L W : Box} {l w : Space}
    (hl : ∀ i, l i ∈ L i) (hw : ∀ i, w i ∈ W i) :
    ‖coverFlow t (x + (l + w)) - coverFlow t x - flowDerivative t x (l + w) -
        (1 / 2 : ℝ) • flowHessian t x l l‖ ≤ (quadraticLinearPad T L W : ℝ) := by
  apply (coverFlow_quadratic_linear_error x l w ((TrigInterval.abs_le_magnitude ht).trans_lt
    (magnitude_cast_lt hT))).trans
  have ha := VariationalChecker.norm_le_boxMagnitude hl
  have hb := VariationalChecker.norm_le_boxMagnitude hw
  have ha0 : (0 : ℝ) ≤ VariationalChecker.boxMagnitude L :=
    Rat.cast_nonneg.mpr (VariationalChecker.boxMagnitude_nonneg L)
  have hb0 : (0 : ℝ) ≤ VariationalChecker.boxMagnitude W :=
    Rat.cast_nonneg.mpr (VariationalChecker.boxMagnitude_nonneg W)
  have hc : (0 : ℝ) ≤ thirdRadius T := Rat.cast_nonneg.mpr (thirdRadius_nonneg hT)
  have hd : (0 : ℝ) ≤ secondRadius T := Rat.cast_nonneg.mpr (secondRadius_nonneg T)
  unfold quadraticLinearPad
  push_cast
  apply add_le_add
  · exact mul_le_mul (div_le_div_of_nonneg_right (third_le hT ht) (by norm_num))
      (pow_le_pow_left₀ (norm_nonneg _) ((norm_add_le l w).trans (add_le_add ha hb)) 3)
      (by positivity) (by positivity)
  · exact mul_le_mul (second_le hT ht)
      (add_le_add (mul_le_mul ha hb (norm_nonneg _) ha0)
        (div_le_div_of_nonneg_right (pow_le_pow_left₀ (norm_nonneg _) hb 2) (by norm_num)))
      (by positivity) hd

end ABCFlow.RationalQuadraticBounds
