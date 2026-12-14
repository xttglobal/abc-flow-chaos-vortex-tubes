/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Three interior real-direction samples control a complex affine function.
Coefficients and center need not be real; no boundary limiting argument. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.ComplexAffine

theorem disk_bound {a b c z : ℂ} {β Q : ℝ}
    (hβ : 0<β) (hcenter : ‖a‖≤Q)
    (hplus : ‖a+b*((β/2 : ℝ) : ℂ)‖≤Q)
    (hminus : ‖a-b*((β/2 : ℝ) : ℂ)‖≤Q)
    (hz : ‖z-c‖≤β) : ‖a+b*(z-c)‖≤3*Q := by
  have he : b*(β : ℂ)=(a+b*((β/2 : ℝ) : ℂ))-(a-b*((β/2 : ℝ) : ℂ)) := by
    push_cast
    ring
  have hs : ‖b‖*β≤2*Q := by
    have hh := (norm_sub_le (a+b*((β/2 : ℝ) : ℂ)) (a-b*((β/2 : ℝ) : ℂ))).trans
      (add_le_add hplus hminus)
    rw [← he,norm_mul,Complex.norm_real,Real.norm_eq_abs,abs_of_pos hβ] at hh
    linarith
  calc
    _ ≤ ‖a‖+‖b*(z-c)‖ := norm_add_le _ _
    _ = ‖a‖+‖b‖*‖z-c‖ := by rw [norm_mul]
    _ ≤ Q+2*Q := add_le_add hcenter
      ((mul_le_mul_of_nonneg_left hz (norm_nonneg b)).trans hs)
    _ = _ := by ring

theorem disk_bound_of_real_interval {a b z : ℂ} {c β Q : ℝ}
    (hβ : 0<β)
    (hreal : ∀ y : ℝ, |y-c|<β → ‖a+b*((y : ℂ)-(c : ℂ))‖≤Q)
    (hz : ‖z-(c : ℂ)‖≤β) : ‖a+b*(z-(c : ℂ))‖≤3*Q := by
  have hc : ‖a‖≤Q := by
    simpa using hreal c (by simpa using hβ)
  have hplus : ‖a+b*((β/2 : ℝ) : ℂ)‖≤Q := by
    have hp : |(c+β/2)-c|<β := by
      rw [add_sub_cancel_left,abs_of_pos (half_pos hβ)]
      linarith
    simpa using hreal (c+β/2) hp
  have hminus : ‖a-b*((β/2 : ℝ) : ℂ)‖≤Q := by
    have hm : |(c-β/2)-c|<β := by
      have he : (c-β/2)-c=-(β/2) := by ring
      rw [he,abs_neg,abs_of_pos (half_pos hβ)]
      linarith
    have hh := hreal (c-β/2) hm
    simpa [mul_neg,sub_eq_add_neg] using hh
  exact disk_bound hβ hc hplus hminus hz

end ABCFlow.ComplexAffine

