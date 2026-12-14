/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserActualShearResidual

/-! The literal sharp residual is bounded by the three scale terms used by
the contraction schedule. Actual correction value/angle budgets remain gates;
the mean radius is 3R/4, not the larger input radius R. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser

theorem mean_radius_budget {Kg d R β : ℝ}
    (hKg : 0≤Kg) (hKd : Kg≤d) (hR : 0<R) (hβ : β≤R/8) :
    Kg+(Kg/(3*R/4))*β≤2*d := by
  have hr : 0<3*R/4 := by positivity
  have hb : β≤3*R/4 := by linarith
  have hh := mul_le_mul_of_nonneg_left hb (div_nonneg hKg hr.le)
  rw [div_mul_cancel₀ _ (ne_of_gt hr)] at hh
  linarith

theorem mean_remainder_budget {Kg d R β : ℝ}
    (hKg : 0≤Kg) (hKd : Kg≤d) (hR : 0<R) (hβ : β≤R/8) :
    2*Kg*β^2/(3*R/4-β)^2≤6*d*(β/R)^2 := by
  have hd : 0≤d := hKg.trans hKd
  have hr : 0<3*R/4-β := by linarith
  have hlo : 5*R/8≤3*R/4-β := by linarith
  have hs := mul_self_le_mul_self (show 0≤5*R/8 by positivity) hlo
  have hratio : 2/(3*R/4-β)^2≤6/R^2 := by
    apply (div_le_div_iff₀ (sq_pos_of_pos hr) (sq_pos_of_pos hR)).2
    nlinarith only [hs]
  have hk := mul_le_mul_of_nonneg_right hKd (sq_nonneg β)
  calc
    2*Kg*β^2/(3*R/4-β)^2=(Kg*β^2)*(2/(3*R/4-β)^2) := by ring
    _≤(d*β^2)*(6/R^2) := mul_le_mul hk hratio (by positivity) (by positivity)
    _=6*d*(β/R)^2 := by rw [div_pow]; ring

theorem sharp_residual_three_terms {Kf Kg C γ r s t R β d J : ℝ} {κ ℓ : ℝ≥0}
    (hKg : 0≤Kg) (hKd : Kg≤d) (hJ : 0≤J) (hR : 0<R)
    (hβ0 : 0≤β) (hβ : β≤R/8)
    (hangle : max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)≤J*d)
    (hvalue : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤J*d)
    (hκ : (κ : ℝ)≤5*J*d/R) (hκhalf : (κ : ℝ)≤1/2)
    (hℓ : (ℓ : ℝ)≤8*d/R) :
    4*sharpResidualBound Kf Kg C γ r s t (R/2) (R/4) β κ ℓ≤
      8*|γ| * J*d*β+144*J*d^2/R+48*d*(β/R)^2 := by
  have hd : 0≤d := hKg.trans hKd
  have hm := mean_radius_budget hKg hKd hR hβ
  have he := mean_remainder_budget hKg hKd hR hβ
  have ha := mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right hangle (abs_nonneg γ)) hβ0
  have hk := mul_le_mul hκ hm (by positivity : 0≤Kg+(Kg/(3*R/4))*β)
    (by positivity : 0≤5*J*d/R)
  have hl := mul_le_mul_of_nonneg_left hvalue (show 0≤(ℓ : ℝ) from ℓ.coe_nonneg)
  have hl' := mul_le_mul_of_nonneg_right hℓ (show 0≤J*d by positivity)
  let W : ℝ := |γ| * J*d*β+18*J*d^2/R+6*d*(β/R)^2
  have hW : 0≤W := by dsimp [W]; positivity
  have hn : max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)*|γ| * β+
      (κ : ℝ)*(Kg+(Kg/(3*R/4))*β)+
      (ℓ : ℝ)*max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)+
      2*Kg*β^2/(3*R/4-β)^2≤W := by
    calc
      _≤(J*d)*|γ| * β+(5*J*d/R)*(2*d)+(8*d/R)*(J*d)+6*d*(β/R)^2 :=
        add_le_add (add_le_add (add_le_add ha hk) (hl.trans hl')) he
      _=W := by dsimp [W]; ring
  have hden : 0<1-(κ : ℝ) := by linarith
  have hq : sharpResidualBound Kf Kg C γ r s t (R/2) (R/4) β κ ℓ≤2*W := by
    have hrad : R/2+R/4=3*R/4 := by ring
    simp only [sharpResidualBound,hrad]
    apply (div_le_iff₀ hden).2
    exact hn.trans (by nlinarith only [hW,hκhalf])
  calc
    _≤4*(2*W) := mul_le_mul_of_nonneg_left hq (by norm_num)
    _=8*|γ| * J*d*β+144*J*d^2/R+48*d*(β/R)^2 := by dsimp [W]; ring

theorem sharp_residual_majorant {Kf Kg C γ r s t R β d J : ℝ} {κ ℓ : ℝ≥0}
    (hKg : 0≤Kg) (hKd : Kg≤d) (hJ : 1≤J) (hR : 0<R)
    (hβ0 : 0≤β) (hβ : β≤R/8)
    (hangle : max (uAngle Kf Kg C γ r s t) (vAngle Kg C r s)≤J*d)
    (hvalue : max (uValue Kf Kg C γ r s t) (vValue Kf Kg C γ r s)≤J*d)
    (hκ : (κ : ℝ)≤5*J*d/R) (hκhalf : (κ : ℝ)≤1/2)
    (hℓ : (ℓ : ℝ)≤8*d/R) :
    4*sharpResidualBound Kf Kg C γ r s t (R/2) (R/4) β κ ℓ≤
      ((192+8*|γ|)*J)*(d*β+d^2/R+d*(β/R)^2) := by
  have hd : 0≤d := hKg.trans hKd
  have hJ0 : 0≤J := le_trans (by norm_num) hJ
  have hG := abs_nonneg γ
  have ha : 8*|γ| * J≤(192+8*|γ|)*J := by nlinarith
  have hb : 144*J≤(192+8*|γ|)*J := by nlinarith
  have hc : 48≤(192+8*|γ|)*J := by nlinarith
  have hh := add_le_add
    (add_le_add (mul_le_mul_of_nonneg_right ha (show 0≤d*β by positivity))
      (mul_le_mul_of_nonneg_right hb (show 0≤d^2/R by positivity)))
    (mul_le_mul_of_nonneg_right hc (show 0≤d*(β/R)^2 by positivity))
  calc
    _≤8*|γ| * J*d*β+144*J*d^2/R+48*d*(β/R)^2 :=
      sharp_residual_three_terms hKg hKd hJ0 hR hβ0 hβ hangle hvalue hκ hκhalf hℓ
    _=8*|γ| * J*(d*β)+(144*J)*(d^2/R)+48*(d*(β/R)^2) := by ring
    _≤((192+8*|γ|)*J)*(d*β)+((192+8*|γ|)*J)*(d^2/R)+
        ((192+8*|γ|)*J)*(d*(β/R)^2) := hh
    _=((192+8*|γ|)*J)*(d*β+d^2/R+d*(β/R)^2) := by ring

end ABCFlow.Moser

