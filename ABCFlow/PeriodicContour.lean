/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FourierHolomorphic

/-! Actual horizontal contour invariance on an open strip. Periodicity is
required only on the strip, and negative heights use oriented integrals. -/
set_option autoImplicit false
noncomputable section
open Complex

namespace ABCFlow.Cohomological

theorem abs_le_of_mem_uIcc_zero {t y : ℝ} (ht : t∈Set.uIcc 0 y) : |t|≤|y| := by
  rcases Set.mem_uIcc.mp ht with ht | ht
  · apply abs_le.mpr
    constructor <;> linarith [le_abs_self y,abs_nonneg y]
  · apply abs_le.mpr
    constructor <;> linarith [neg_le_abs y,abs_nonneg y]

theorem horizontal_integral_shift {F : ℂ → ℂ} {r T y : ℝ}
    (hf : DifferentiableOn ℂ F (strip r))
    (hp : ∀ z∈strip r, F (z+(T : ℂ))=F z) (hy : |y|<r) :
    (∫ x : ℝ in 0..T, F (x : ℂ))=
      ∫ x : ℝ in 0..T, F ((x : ℂ)+(y : ℂ)*I) := by
  have hrect : DifferentiableOn ℂ F ((Set.uIcc 0 T) ×ℂ (Set.uIcc 0 y)) := by
    apply hf.mono
    intro w hw
    exact (abs_le_of_mem_uIcc_zero hw.2).trans_lt hy
  have hh := Complex.integral_boundary_rect_eq_zero_of_differentiableOn
    F 0 (⟨T,y⟩ : ℂ) (by simpa using hrect)
  simp only [Complex.zero_re,Complex.zero_im,
    Complex.ofReal_zero,zero_mul,add_zero,zero_add] at hh
  have hv : (∫ t : ℝ in 0..y, F ((T : ℂ)+(t : ℂ)*I))=
      ∫ t : ℝ in 0..y, F ((t : ℂ)*I) := by
    apply intervalIntegral.integral_congr
    intro t ht
    have htstrip : (t : ℂ)*I∈strip r := by
      simpa [strip] using (abs_le_of_mem_uIcc_zero ht).trans_lt hy
    simpa [add_comm] using hp ((t : ℂ)*I) htstrip
  rw [hv] at hh
  exact sub_eq_zero.mp (by simpa using hh)

def fourierInputCoeff (f : ℂ → ℂ) (k : ℤ) : ℂ :=
  (1/(2*Real.pi) : ℝ) • ∫ x : ℝ in 0..2*Real.pi,
    f (x : ℂ)*mode (-k) (x : ℂ)

theorem fourierInputCoeff_shift {f : ℂ → ℂ} {r y : ℝ}
    (hf : DifferentiableOn ℂ f (strip r))
    (hp : ∀ z∈strip r, f (z+((2*Real.pi : ℝ) : ℂ))=f z)
    (hy : |y|<r) (k : ℤ) :
    fourierInputCoeff f k=(1/(2*Real.pi) : ℝ) •
      ∫ x : ℝ in 0..2*Real.pi,
        f ((x : ℂ)+(y : ℂ)*I)*mode (-k) ((x : ℂ)+(y : ℂ)*I) := by
  unfold fourierInputCoeff
  congr 1
  apply horizontal_integral_shift (hf.mul (mode_differentiable (-k)).differentiableOn) _ hy
  intro z hz
  simp only [Pi.mul_apply]
  rw [hp z hz,mode_periodic (-k) z]

end ABCFlow.Cohomological

