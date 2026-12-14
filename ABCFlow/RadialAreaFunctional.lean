/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RotationGapIntegral

/-! Scalar enclosed-area functional and ordered-gap estimates. Identifying
this integral with planar Lebesgue area remains a separate geometric theorem. -/
set_option autoImplicit false
noncomputable section
open MeasureTheory

namespace ABCFlow.RotationAverage

def radialArea (T : ℝ) (ρ : ℝ → ℝ) : ℝ := (1/2)*(∫ θ in 0..T, (ρ θ)^2)

theorem radial_area_difference {T : ℝ} {ρ₁ ρ₂ : ℝ → ℝ}
    (h₁ : Continuous ρ₁) (h₂ : Continuous ρ₂) :
    radialArea T ρ₂-radialArea T ρ₁=(1/2)*(∫ θ in 0..T, (ρ₂ θ)^2-(ρ₁ θ)^2) := by
  unfold radialArea
  have hi₂ : IntervalIntegrable (fun θ => (ρ₂ θ)^2) volume 0 T :=
    (h₂.pow 2).intervalIntegrable _ _
  have hi₁ : IntervalIntegrable (fun θ => (ρ₁ θ)^2) volume 0 T :=
    (h₁.pow 2).intervalIntegrable _ _
  rw [intervalIntegral.integral_sub hi₂ hi₁]
  ring

theorem radial_area_gap_lower {T m : ℝ} {ρ₁ ρ₂ : ℝ → ℝ} (hT : 0≤T)
    (h₁ : Continuous ρ₁) (h₂ : Continuous ρ₂)
    (hlower : ∀ θ, m≤ρ₁ θ) (horder : ∀ θ, ρ₁ θ≤ρ₂ θ) :
    m*(∫ θ in 0..T, ρ₂ θ-ρ₁ θ)≤radialArea T ρ₂-radialArea T ρ₁ := by
  have hleft : Continuous (fun θ => m*(ρ₂ θ-ρ₁ θ)) := continuous_const.mul (h₂.sub h₁)
  have hright : Continuous (fun θ => (1/2)*((ρ₂ θ)^2-(ρ₁ θ)^2)) :=
    continuous_const.mul ((h₂.pow 2).sub (h₁.pow 2))
  have hp (θ : ℝ) : m*(ρ₂ θ-ρ₁ θ)≤(1/2)*((ρ₂ θ)^2-(ρ₁ θ)^2) := by
    have hh : 0≤(ρ₂ θ-ρ₁ θ)*(ρ₂ θ+ρ₁ θ-2*m) :=
      mul_nonneg (sub_nonneg.mpr (horder θ)) (by linarith [hlower θ,horder θ])
    nlinarith
  have hh := intervalIntegral.integral_mono (μ := volume) hT
    (hleft.intervalIntegrable _ _) (hright.intervalIntegrable _ _) hp
  rw [intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul,
    ← radial_area_difference h₁ h₂] at hh
  exact hh

theorem radial_area_mono {T : ℝ} {ρ₁ ρ₂ : ℝ → ℝ} (hT : 0≤T)
    (h₁ : Continuous ρ₁) (h₂ : Continuous ρ₂)
    (hpos : ∀ θ, 0≤ρ₁ θ) (horder : ∀ θ, ρ₁ θ≤ρ₂ θ) :
    radialArea T ρ₁≤radialArea T ρ₂ := by
  have hh := radial_area_gap_lower hT h₁ h₂ hpos horder
  simp only [zero_mul] at hh
  exact sub_nonneg.mp hh

theorem frequency_area_of_gap {T m Q ω₁ ω₂ : ℝ} {ρ₁ ρ₂ : ℝ → ℝ}
    (hT : 0≤T) (hm : 0<m) (hQ : 0≤Q)
    (h₁ : Continuous ρ₁) (h₂ : Continuous ρ₂)
    (hlower : ∀ θ, m≤ρ₁ θ) (horder : ∀ θ, ρ₁ θ≤ρ₂ θ)
    (hgap : |ω₂-ω₁|≤Q*(∫ θ in 0..T, ρ₂ θ-ρ₁ θ)) :
    |ω₂-ω₁|≤(Q/m)*(radialArea T ρ₂-radialArea T ρ₁) := by
  have hg := radial_area_gap_lower hT h₁ h₂ hlower horder
  have hb : m*|ω₂-ω₁|≤Q*(radialArea T ρ₂-radialArea T ρ₁) := by
    calc
      _ ≤ m*(Q*(∫ θ in 0..T, ρ₂ θ-ρ₁ θ)) := mul_le_mul_of_nonneg_left hgap hm.le
      _ = Q*(m*(∫ θ in 0..T, ρ₂ θ-ρ₁ θ)) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left hg hQ
  calc
    _ ≤ (Q*(radialArea T ρ₂-radialArea T ρ₁))/m :=
      (le_div_iff₀ hm).mpr (by simpa only [mul_comm] using hb)
    _ = _ := by ring

end ABCFlow.RotationAverage

