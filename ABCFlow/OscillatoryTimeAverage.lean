/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecificLimits.Basic

/-! Exact nonzero-frequency time averages at real positive infinity.
No natural-time subsequence or ergodic theorem is used. -/
set_option autoImplicit false
noncomputable section
open Filter MeasureTheory
open scoped Topology
namespace ABCFlow

theorem oscillatory_integral_bound {β : ℝ} (hβ : β ≠ 0) (t : ℝ) :
    ‖∫ s in (0:ℝ)..t, Complex.exp ((Complex.I*(β:ℂ))*(s:ℂ))‖ ≤ 2/|β| := by
  have hc : Complex.I*(β:ℂ) ≠ 0 := mul_ne_zero Complex.I_ne_zero
    (Complex.ofReal_ne_zero.mpr hβ)
  have he : ‖Complex.exp ((Complex.I*(β:ℂ))*(t:ℂ))‖=1 := by
    simpa only [Complex.ofReal_mul,mul_assoc] using Complex.norm_exp_I_mul_ofReal (β*t)
  rw [integral_exp_mul_complex hc]
  simp only [Complex.ofReal_zero,mul_zero,Complex.exp_zero,norm_div,norm_mul,
    Complex.norm_I,Complex.norm_real,Real.norm_eq_abs,one_mul]
  apply div_le_div_of_nonneg_right _ (abs_nonneg β)
  calc
    ‖Complex.exp ((Complex.I*(β:ℂ))*(t:ℂ))-1‖ ≤
      ‖Complex.exp ((Complex.I*(β:ℂ))*(t:ℂ))‖+‖(1:ℂ)‖ := norm_sub_le _ _
    _ = 2 := by rw [he,norm_one]; norm_num

theorem oscillatory_time_average_zero {β : ℝ} (hβ : β ≠ 0) :
    Tendsto (fun t : ℝ => t⁻¹ •
      ∫ s in (0:ℝ)..t, Complex.exp ((Complex.I*(β:ℂ))*(s:ℂ))) atTop (𝓝 (0:ℂ)) := by
  apply squeeze_zero_norm' _ (tendsto_const_nhds.div_atTop tendsto_id :
    Tendsto (fun t : ℝ => (2/|β|)/t) atTop (𝓝 0))
  filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht
  rw [norm_smul,norm_inv,Real.norm_eq_abs,abs_of_pos ht]
  calc
    t⁻¹ * ‖∫ s in (0:ℝ)..t, Complex.exp ((Complex.I*(β:ℂ))*(s:ℂ))‖ ≤
      t⁻¹*(2/|β|) := mul_le_mul_of_nonneg_left (oscillatory_integral_bound hβ t)
        (inv_nonneg.mpr ht.le)
    _ = (2/|β|)/t := by ring

theorem phase_oscillatory_time_average_zero (phase : ℂ) {β : ℝ} (hβ : β ≠ 0) :
    Tendsto (fun t : ℝ => t⁻¹ •
      ∫ s in (0:ℝ)..t, phase*Complex.exp ((Complex.I*(β:ℂ))*(s:ℂ)))
      atTop (𝓝 (0:ℂ)) := by
  have hid : (fun t : ℝ => t⁻¹ •
      ∫ s in (0:ℝ)..t, phase*Complex.exp ((Complex.I*(β:ℂ))*(s:ℂ)))=
      (fun t : ℝ => phase*(t⁻¹ •
        ∫ s in (0:ℝ)..t, Complex.exp ((Complex.I*(β:ℂ))*(s:ℂ)))) := by
    funext t
    simp only [intervalIntegral.integral_const_mul,Complex.real_smul,smul_eq_mul]
    ring
  rw [hid]
  simpa only [mul_zero] using tendsto_const_nhds.mul (oscillatory_time_average_zero hβ)

theorem constant_time_average (phase : ℂ) :
    Tendsto (fun t : ℝ => t⁻¹ • ∫ _ in (0:ℝ)..t, phase) atTop (𝓝 phase) := by
  have he : (fun t : ℝ => t⁻¹ • ∫ _ in (0:ℝ)..t, phase)=ᶠ[atTop] (fun _ => phase) := by
    filter_upwards [eventually_gt_atTop (0:ℝ)] with t ht
    simp only [intervalIntegral.integral_const,sub_zero,smul_smul,inv_mul_cancel₀ ht.ne',one_smul]
  exact (tendsto_congr' he).2 tendsto_const_nhds

end ABCFlow

