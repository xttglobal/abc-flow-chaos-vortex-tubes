/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ResonantRealityAlgebra

/-! A smaller finite target for twist certification. Area preservation removes
the mixed quadratic coefficient; positive squared gaps clear the two divisors.
The original oriented coefficient remains the object whose sign is decided. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.NormalForm

theorem twistExpression_reduced (z A B C D : ℂ) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0)
    (hlin : 2*star z*A+z*star B=0) :
    twistExpression z ![A,B,C,D]=(star z*D).im-
      6*z.im*Complex.normSq A/Complex.normSq (z-1)-
      2*(z^3).im*Complex.normSq C/Complex.normSq (z^3-1) := by
  have hu := EllipticSpectralGaps.unit_mul_star z hz
  have he := correction_reduction z A B C hu hd (area_quadratic_elimination z A B hu hlin)
  have hres : resonantExpression z ![A,B,C,D] =
      D+(2*A*(B/(1-z))+B*(A/(z^2-z))+B*star (B/(1-z))+
        2*C*star (C/((star z)^2-z))) := by
    have h := corrected_resonant_eq_expression z ![A,B,C] ![0,D,0,0]
    change D+2*A*(B/(1-z))+B*(A/(z^2-z))+B*star (B/(1-z))+
      2*C*star (C/((star z)^2-z))=resonantExpression z ![A,B,C,D] at h
    linear_combination -h
  rw [twistExpression,hres,mul_add,he]
  have h4 : (4:ℂ)*(Complex.normSq A:ℂ)=((4*Complex.normSq A:ℝ):ℂ) := by push_cast; rfl
  have h6 : (6:ℂ)*(Complex.normSq A:ℂ)=((6*Complex.normSq A:ℝ):ℂ) := by push_cast; rfl
  have h2 : (2:ℂ)*(Complex.normSq C:ℂ)=((2*Complex.normSq C:ℝ):ℂ) := by push_cast; rfl
  rw [h4,h6,h2]
  simp only [Complex.add_im,Complex.im_ofReal_mul,Complex.ofReal_im,
    one_div,Complex.inv_im,Complex.sub_im,Complex.one_im]
  ring

def clearedTwist (z A C D : ℂ) : ℝ :=
  Complex.normSq (z-1)*Complex.normSq (z^3-1)*(star z*D).im-
    6*z.im*Complex.normSq (z^3-1)*Complex.normSq A-
    2*(z^3).im*Complex.normSq (z-1)*Complex.normSq C

theorem twist_gap_product_pos (z : ℂ) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0) :
    0 < Complex.normSq (z-1)*Complex.normSq (z^3-1) := by
  have hu := EllipticSpectralGaps.unit_mul_star z hz
  have h1 : z-1 ≠ 0 := by
    intro he
    apply hd 1
    change 1-z=0
    linear_combination -he
  have h3 : z^3-1 ≠ 0 := by
    intro he
    apply hd 4
    change z^2-star z=0
    linear_combination star z*he-z^2*hu
  exact mul_pos (Complex.normSq_pos.mpr h1) (Complex.normSq_pos.mpr h3)

theorem twistExpression_cleared (z A B C D : ℂ) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0)
    (hlin : 2*star z*A+z*star B=0) :
    Complex.normSq (z-1)*Complex.normSq (z^3-1)*twistExpression z ![A,B,C,D]=
      clearedTwist z A C D := by
  have hp := twist_gap_product_pos z hz hd
  have h1 : Complex.normSq (z-1) ≠ 0 := (mul_ne_zero_iff.mp hp.ne').1
  have h3 : Complex.normSq (z^3-1) ≠ 0 := (mul_ne_zero_iff.mp hp.ne').2
  rw [twistExpression_reduced z A B C D hz hd hlin]
  unfold clearedTwist
  field_simp [h1,h3]

theorem twistExpression_ne_zero_iff_cleared (z A B C D : ℂ) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0)
    (hlin : 2*star z*A+z*star B=0) :
    twistExpression z ![A,B,C,D] ≠ 0 ↔ clearedTwist z A C D ≠ 0 := by
  rw [← twistExpression_cleared z A B C D hz hd hlin]
  exact (mul_ne_zero_iff_left (twist_gap_product_pos z hz hd).ne').symm

theorem twistExpression_pos_iff_cleared (z A B C D : ℂ) (hz : ‖z‖=1)
    (hd : ∀ j : Fin 8, denominator z j ≠ 0)
    (hlin : 2*star z*A+z*star B=0) :
    0 < twistExpression z ![A,B,C,D] ↔ 0 < clearedTwist z A C D := by
  rw [← twistExpression_cleared z A B C D hz hd hlin]
  exact (mul_pos_iff_of_pos_left (twist_gap_product_pos z hz hd)).symm

end ABCFlow.NormalForm

