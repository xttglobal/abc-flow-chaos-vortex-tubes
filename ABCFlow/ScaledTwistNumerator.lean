/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ReducedTwistExpression

/-! Clear the coordinate normalization symbolically before interval arithmetic.
Coefficient scaling remains an explicit semantic premise for actual germs. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.NormalForm

def scaledTwistNumerator (σ : ℝ) (z A C D : ℂ) : ℝ :=
  σ*Complex.normSq (z-1)*Complex.normSq (z^3-1)*(star z*D).im-
    6*z.im*Complex.normSq (z^3-1)*Complex.normSq A-
    2*(z^3).im*Complex.normSq (z-1)*Complex.normSq C

theorem scale_clearedTwist (s : ℝ) (hs : s ≠ 0) (z A C D : ℂ) :
    s^6*clearedTwist z (A/(s:ℂ)^3) (C/(s:ℂ)^3) (D/(s:ℂ)^4)=
      scaledTwistNumerator (s^2) z A C D := by
  simp only [clearedTwist,scaledTwistNumerator,← Complex.ofReal_pow,
    Complex.normSq_div,Complex.normSq_ofReal,← mul_div_assoc,Complex.div_ofReal_im]
  field_simp [hs] <;> ring

theorem scaled_twist_identity (s : ℝ) (hs : s ≠ 0) (z a b c d A C D : ℂ)
    (hz : ‖z‖=1) (hd : ∀ j : Fin 8, denominator z j ≠ 0)
    (hlin : 2*star z*a+z*star b=0)
    (ha : a=A/(s:ℂ)^3) (hc : c=C/(s:ℂ)^3) (hdc : d=D/(s:ℂ)^4) :
    s^6*(Complex.normSq (z-1)*Complex.normSq (z^3-1))*twistExpression z ![a,b,c,d]=
      scaledTwistNumerator (s^2) z A C D := by
  rw [mul_assoc,twistExpression_cleared z a b c d hz hd hlin,ha,hc,hdc]
  exact scale_clearedTwist s hs z A C D

theorem scaled_twist_ne_zero_iff (s : ℝ) (hs : 0<s) (z a b c d A C D : ℂ)
    (hz : ‖z‖=1) (hd : ∀ j : Fin 8, denominator z j ≠ 0)
    (hlin : 2*star z*a+z*star b=0)
    (ha : a=A/(s:ℂ)^3) (hc : c=C/(s:ℂ)^3) (hdc : d=D/(s:ℂ)^4) :
    twistExpression z ![a,b,c,d] ≠ 0 ↔ scaledTwistNumerator (s^2) z A C D ≠ 0 := by
  rw [← scaled_twist_identity s hs.ne' z a b c d A C D hz hd hlin ha hc hdc]
  exact (mul_ne_zero_iff_left
    (mul_pos (pow_pos hs 6) (twist_gap_product_pos z hz hd)).ne').symm

theorem scaled_twist_pos_iff (s : ℝ) (hs : 0<s) (z a b c d A C D : ℂ)
    (hz : ‖z‖=1) (hd : ∀ j : Fin 8, denominator z j ≠ 0)
    (hlin : 2*star z*a+z*star b=0)
    (ha : a=A/(s:ℂ)^3) (hc : c=C/(s:ℂ)^3) (hdc : d=D/(s:ℂ)^4) :
    0 < twistExpression z ![a,b,c,d] ↔ 0 < scaledTwistNumerator (s^2) z A C D := by
  rw [← scaled_twist_identity s hs.ne' z a b c d A C D hz hd hlin ha hc hdc]
  exact (mul_pos_iff_of_pos_left
    (mul_pos (pow_pos hs 6) (twist_gap_product_pos z hz hd))).symm

end ABCFlow.NormalForm

