/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserPolynomialContraction

/-! The scalar contraction threshold also supplies the local radial and
displacement smallness gates. The angular reserve remains independent. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

theorem polynomial_local_smallness {x m J G : ℝ}
    (hx : 0≤x) (hx1 : x≤1) (hm : 1≤m) (hJ : 1≤J) (hG : 0≤G)
    (hsmall : 6*((192+8*G)*J)*m*x≤1) :
    J*x^9≤x^6/16 ∧ m^2*x^8≤x^6/8 ∧ x^6≤1 := by
  let M : ℝ := (192+8*G)*J
  have hJ0 : 0≤J := le_trans (by norm_num) hJ
  have hm0 : 0≤m := le_trans (by norm_num) hm
  have hGJ : 0≤G*J := mul_nonneg hG hJ0
  have hcoef : 16*J≤6*M := by dsimp [M]; nlinarith only [hJ,hGJ]
  have hcoef4 : 4≤6*M := by dsimp [M]; nlinarith only [hJ,hGJ]
  have hx2 : x^2≤1 := pow_le_one₀ hx hx1
  have hx3 : x^3≤x := by nlinarith only [mul_le_mul_of_nonneg_right hx2 hx]
  have hxmx : x≤m*x := by nlinarith only [hm,hx]
  have hgate : 16*J*x^3≤1 := by
    calc
      _≤(16*J)*x := mul_le_mul_of_nonneg_left hx3 (by positivity)
      _≤(16*J)*(m*x) := mul_le_mul_of_nonneg_left hxmx (by positivity)
      _≤(6*M)*(m*x) := mul_le_mul_of_nonneg_right hcoef (by positivity)
      _≤1 := by simpa only [M,mul_assoc] using hsmall
  have hmx : 4*(m*x)≤1 := by
    calc
      _≤(6*M)*(m*x) := mul_le_mul_of_nonneg_right hcoef4 (by positivity)
      _≤1 := by simpa only [M,mul_assoc] using hsmall
  have hmx0 : 0≤4*(m*x) := by positivity
  have hsquare := mul_self_le_mul_self hmx0 hmx
  have hrad : 8*m^2*x^2≤1 := by nlinarith only [hsquare,sq_nonneg (m*x)]
  have hu := mul_le_mul_of_nonneg_right hgate (show 0≤x^6 by positivity)
  have hv := mul_le_mul_of_nonneg_right hrad (show 0≤x^6 by positivity)
  exact ⟨by nlinarith only [hu],by nlinarith only [hv],pow_le_one₀ hx hx1⟩

end ABCFlow.Moser

