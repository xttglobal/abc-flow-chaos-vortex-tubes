/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity

/-! Quantitative logarithm cancellation for paired annular factors.
These scalar estimates do not assume or construct an ABC return map. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular

theorem log_quadratic_bound {z : ℂ} (hz : ‖z‖≤1/2) :
    ‖Complex.log (1+z)-z‖≤‖z‖^2 := by
  have hlt : ‖z‖<1 := by linarith
  have hi : (1-‖z‖)⁻¹≤2 := by
    rw [inv_eq_one_div, div_le_iff₀ (by linarith : 0<1-‖z‖)]
    linarith
  calc
    _ ≤ ‖z‖^2*(1-‖z‖)⁻¹/2 := Complex.norm_log_one_add_sub_self_le hlt
    _ ≤ ‖z‖^2*2/2 := div_le_div_of_nonneg_right
      (mul_le_mul_of_nonneg_left hi (sq_nonneg _)) (by norm_num)
    _ = ‖z‖^2 := by ring

theorem log_factor_error {A b : ℂ} {ε δ : ℝ}
    (hA : ‖A-1‖≤δ) (hδ : δ≤1/2) (herr : ‖A-(1+b)‖≤ε) :
    ‖Complex.log A-b‖≤ε+δ^2 := by
  have hq := log_quadratic_bound (hA.trans hδ)
  have he : 1+(A-1)=A := by ring
  rw [he] at hq
  have hs : ‖A-1‖^2≤δ^2 := by nlinarith [norm_nonneg (A-1)]
  have hid : Complex.log A-b=(Complex.log A-(A-1))+(A-(1+b)) := by ring
  rw [hid]
  exact (norm_add_le _ _).trans (by linarith)

theorem paired_log_cancellation {A B b : ℂ} {ε : ℝ}
    (hA : ‖Complex.log A-b‖≤ε) (hB : ‖Complex.log B+b‖≤ε) :
    ‖Complex.log A+Complex.log B‖≤2*ε ∧
      ‖Complex.log A-Complex.log B-2*b‖≤2*ε := by
  constructor
  · have he : Complex.log A+Complex.log B=
        (Complex.log A-b)+(Complex.log B+b) := by ring
    rw [he]
    exact (norm_add_le _ _).trans (by linarith)
  · have he : Complex.log A-Complex.log B-2*b=
        (Complex.log A-b)-(Complex.log B+b) := by ring
    rw [he]
    exact (norm_sub_le _ _).trans (by linarith)

theorem half_sum_log_bound {A B b : ℂ} {ε : ℝ}
    (hA : ‖Complex.log A-b‖≤ε) (hB : ‖Complex.log B+b‖≤ε) :
    ‖(Complex.log A+Complex.log B)/2‖≤ε := by
  rw [norm_div]
  norm_num only [Complex.norm_ofNat]
  exact (div_le_iff₀ (by norm_num : (0 : ℝ)<2)).mpr
    (by linarith [(paired_log_cancellation hA hB).1])

theorem near_one_re_pos {A : ℂ} (hA : ‖A-1‖≤1/2) : 0<A.re := by
  have hh := (Complex.abs_re_le_norm (A-1)).trans hA
  simp only [Complex.sub_re, Complex.one_re] at hh
  linarith [(abs_le.mp hh).1]

end ABCFlow.Annular

