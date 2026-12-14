/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialAreaFunctional
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.MeasureTheory.Integral.Bochner.Set

/-! The angular polar integral equals the original scalar radial-area difference. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set MeasureTheory
open scoped ENNReal

theorem angular_area_difference {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ) :
    (∫ θ in Ioo (-Real.pi) Real.pi,
      ((σ (Circle.exp θ)) ^ 2 - (ρ (Circle.exp θ)) ^ 2) / 2) =
    RotationAverage.radialArea (2 * Real.pi) (fun θ => σ (Circle.exp θ)) -
      RotationAverage.radialArea (2 * Real.pi) (fun θ => ρ (Circle.exp θ)) := by
  let f : ℝ → ℝ := fun θ =>
    ((σ (Circle.exp θ)) ^ 2 - (ρ (Circle.exp θ)) ^ 2) / 2
  have hp : Function.Periodic f (2 * Real.pi) := by
    intro θ
    simp only [f, Circle.exp_add_two_pi]
  have hs := hp.intervalIntegral_add_eq (-Real.pi) 0
  rw [show -Real.pi + 2 * Real.pi = Real.pi by ring, zero_add] at hs
  rw [← integral_Ioc_eq_integral_Ioo,
    ← intervalIntegral.integral_of_le (by linarith [Real.pi_pos] : -Real.pi ≤ Real.pi)]
  change (∫ θ in -Real.pi..Real.pi, f θ) = _
  rw [hs]
  change (∫ θ in 0..2 * Real.pi,
    ((σ (Circle.exp θ)) ^ 2 - (ρ (Circle.exp θ)) ^ 2) / 2) = _
  rw [intervalIntegral.integral_div,
    RotationAverage.radial_area_difference
      (ρ₁ := fun θ => ρ (Circle.exp θ)) (ρ₂ := fun θ => σ (Circle.exp θ))
      (hρ.comp Circle.exp.continuous)
      (hσ.comp Circle.exp.continuous)]
  ring

theorem angular_lintegral_area_difference {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ)
    (hp : ∀ u, 0 ≤ ρ u) (ho : ∀ u, ρ u ≤ σ u) :
    (∫⁻ θ in Ioo (-Real.pi) Real.pi,
      ENNReal.ofReal (((σ (Circle.exp θ)) ^ 2 - (ρ (Circle.exp θ)) ^ 2) / 2)) =
    ENNReal.ofReal
      (RotationAverage.radialArea (2 * Real.pi) (fun θ => σ (Circle.exp θ)) -
        RotationAverage.radialArea (2 * Real.pi) (fun θ => ρ (Circle.exp θ))) := by
  have hc : Continuous (fun θ =>
      ((σ (Circle.exp θ)) ^ 2 - (ρ (Circle.exp θ)) ^ 2) / 2) :=
    ((hσ.comp Circle.exp.continuous).pow 2 |>.sub
      ((hρ.comp Circle.exp.continuous).pow 2)).div_const 2
  have hi : Integrable (fun θ =>
      ((σ (Circle.exp θ)) ^ 2 - (ρ (Circle.exp θ)) ^ 2) / 2)
      (volume.restrict (Ioo (-Real.pi) Real.pi)) :=
    hc.integrableOn_Icc.mono_set Ioo_subset_Icc_self
  have hn : 0 ≤ᵐ[volume.restrict (Ioo (-Real.pi) Real.pi)] (fun θ =>
      ((σ (Circle.exp θ)) ^ 2 - (ρ (Circle.exp θ)) ^ 2) / 2) := by
    apply Filter.Eventually.of_forall
    intro θ
    apply div_nonneg _ (by norm_num)
    have h := mul_nonneg (sub_nonneg.mpr (ho (Circle.exp θ)))
      (show 0 ≤ σ (Circle.exp θ) + ρ (Circle.exp θ) by
        linarith [hp (Circle.exp θ), ho (Circle.exp θ)])
    nlinarith
  rw [← ofReal_integral_eq_lintegral_ofReal hi hn, angular_area_difference hρ hσ]

end ABCFlow.RadialGeometry

