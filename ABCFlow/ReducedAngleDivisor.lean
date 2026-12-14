/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierStripOperator
import Mathlib.Algebra.Order.Round
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.Complex.Trigonometric

/-! Exact reduction modulo a full turn and a lower bound for the actual divisor. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

theorem exists_reduced_angle (x : ℝ) :
    ∃ p : ℤ, |x - 2 * Real.pi * (p : ℝ)| ≤ Real.pi := by
  refine ⟨round (x / (2 * Real.pi)), ?_⟩
  have hp : 0 < 2 * Real.pi := mul_pos (by norm_num) Real.pi_pos
  have h := mul_le_mul_of_nonneg_left (abs_sub_round (x / (2 * Real.pi))) hp.le
  have he (p : ℤ) : x - 2 * Real.pi * (p : ℝ) =
      (2 * Real.pi) * (x / (2 * Real.pi) - (p : ℝ)) := by
    field_simp
    <;> ring
  rw [he, abs_mul, abs_of_pos hp]
  nlinarith [h]

theorem divisor_reduced_angle (ω : ℝ) (k p : ℤ) :
    divisor ω k = Complex.exp (Complex.I *
      (((k : ℝ) * ω - 2 * Real.pi * (p : ℝ) : ℝ) : ℂ)) - 1 := by
  unfold divisor mode
  have he : Complex.I * (k : ℂ) * (ω : ℂ) =
      Complex.I * (((k : ℝ) * ω - 2 * Real.pi * (p : ℝ) : ℝ) : ℂ) +
      (p : ℂ) * (2 * (Real.pi : ℂ) * Complex.I) := by
    push_cast
    ring
  rw [he, Complex.exp_add, Complex.exp_int_mul_two_pi_mul_I, mul_one]

theorem divisor_norm_lower_reduced {ω : ℝ} {k p : ℤ}
    (ht : |(k : ℝ) * ω - 2 * Real.pi * (p : ℝ)| ≤ Real.pi) :
    (2 / Real.pi) * |(k : ℝ) * ω - 2 * Real.pi * (p : ℝ)| ≤ ‖divisor ω k‖ := by
  let t : ℝ := (k : ℝ) * ω - 2 * Real.pi * (p : ℝ)
  have hhalf : |t / 2| ≤ Real.pi / 2 := by
    rw [abs_div, abs_of_pos (show (0 : ℝ) < 2 by norm_num)]
    exact div_le_div_of_nonneg_right ht (by norm_num)
  have hs := Real.mul_abs_le_abs_sin hhalf
  rw [abs_div, abs_of_pos (show (0 : ℝ) < 2 by norm_num)] at hs
  rw [divisor_reduced_angle ω k p, Complex.norm_exp_I_mul_ofReal_sub_one,
    Real.norm_eq_abs, abs_mul, abs_of_pos (show (0 : ℝ) < 2 by norm_num)]
  change (2 / Real.pi) * |t| ≤ 2 * |Real.sin (t / 2)|
  nlinarith

end ABCFlow.Cohomological

