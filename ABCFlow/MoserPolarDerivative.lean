/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCircleAnalyticTrace
import Mathlib.Analysis.Complex.RealDeriv

/-! Real polar differentiation, with quantitative nonvanishing from its angle. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

theorem real_polar_hasDerivAt {θ ρ : ℝ → ℝ} {θ' ρ' u : ℝ}
    (hθ : HasDerivAt θ θ' u) (hρ : HasDerivAt ρ ρ' u) :
    HasDerivAt (fun v : ℝ => (ρ v : ℂ)*Complex.exp ((θ v : ℂ)*Complex.I))
      (((ρ' : ℂ)+(ρ u : ℂ)*(θ' : ℂ)*Complex.I)*Complex.exp ((θ u : ℂ)*Complex.I)) u := by
  have hd : HasDerivAt (fun v : ℝ => (ρ v : ℂ)*Complex.exp ((θ v : ℂ)*Complex.I))
      ((ρ' : ℂ)*Complex.exp ((θ u : ℂ)*Complex.I)+(ρ u : ℂ)*
        (Complex.exp ((θ u : ℂ)*Complex.I)*((θ' : ℂ)*Complex.I))) u :=
    hρ.ofReal_comp.mul ((hθ.ofReal_comp.mul_const Complex.I).cexp)
  convert hd using 1 <;> ring

theorem real_polar_derivative_norm {R ρ ρ' θ θ' : ℝ}
    (hR : 0≤R) (hρ : R≤ρ) (hθ : 1/2≤θ') :
    R/2≤‖((ρ' : ℂ)+(ρ : ℂ)*(θ' : ℂ)*Complex.I)*Complex.exp ((θ : ℂ)*Complex.I)‖ := by
  have hunit : ‖Complex.exp ((θ : ℂ)*Complex.I)‖=1 := by
    rw [← Circle.coe_exp]
    exact Circle.norm_coe _
  rw [norm_mul,hunit,mul_one]
  have hh := Complex.abs_im_le_norm ((ρ' : ℂ)+(ρ : ℂ)*(θ' : ℂ)*Complex.I)
  have hi : (((ρ' : ℂ)+(ρ : ℂ)*(θ' : ℂ)*Complex.I)).im=ρ*θ' := by simp
  rw [hi] at hh
  have hm := mul_le_mul_of_nonneg_left hθ (hR.trans hρ)
  have hl : R/2≤ρ*θ' := by linarith
  exact hl.trans ((le_abs_self _).trans hh)

end ABCFlow.Moser

