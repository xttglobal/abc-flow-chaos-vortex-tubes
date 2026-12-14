/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserPolynomialMargins
import ABCFlow.MoserCoefficientBudget

/-! Integer-power coordinates match both next error and next radius exactly.
No fractional-power identities or division by a zero error root are used. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

theorem integer_scale_identities {x : ℝ} (hx : x≠0) (z : ℝ) :
    (z^3/x)*x=z^3 ∧ (z^3/x)^3*x^12=(z*x)^9 ∧ (z^3/x)^2*x^8=(z*x)^6 := by
  refine ⟨div_mul_cancel₀ _ hx,?_,?_⟩ <;> field_simp <;> ring

theorem integer_scale_invariant {x z : ℝ}
    (hz : 0≤z) (hzsmall : z≤1/4096) (hx : x≤z^4) : z*x≤(z/8)^4 := by
  calc
    z*x≤z*z^4 := mul_le_mul_of_nonneg_left hx hz
    _≤(1/4096)*z^4 := mul_le_mul_of_nonneg_right hzsmall (pow_nonneg hz 4)
    _=(z/8)^4 := by ring

theorem integer_scale_contraction_gates {x z M : ℝ}
    (hx : 0<x) (hz : 0≤z) (hz1 : z≤1) (hxz : x≤z^4) (hM : 0≤M)
    (hsmall : 6*M*z^3≤1) :
    x≤1 ∧ 1≤z^3/x ∧ 6*M≤(z^3/x)^3 ∧ 6*M*(z^3/x)*x≤1 := by
  have hx1 : x≤1 := hxz.trans (pow_le_one₀ hz hz1)
  have h43 : z^4≤z^3 := pow_le_pow_of_le_one hz hz1 (by norm_num)
  have hm : 1≤z^3/x := (le_div_iff₀ hx).2 (by simpa only [one_mul] using hxz.trans h43)
  have hx3 : x^3≤z^12 := by
    calc
      x^3≤(z^4)^3 := pow_le_pow_left₀ hx.le hxz 3
      _=z^12 := by ring
  have hcoef : 6*M≤(z^3/x)^3 := by
    have hh : 6*M*x^3≤z^9 := by
      calc
        _≤6*M*z^12 := mul_le_mul_of_nonneg_left hx3 (by positivity)
        _=(6*M*z^3)*z^9 := by ring
        _≤1*z^9 := mul_le_mul_of_nonneg_right hsmall (pow_nonneg hz 9)
        _=z^9 := one_mul _
    calc
      _≤z^9/x^3 := (le_div_iff₀ (pow_pos hx 3)).2 hh
      _=(z^3/x)^3 := by rw [div_pow]; ring
  have hs : 6*M*(z^3/x)*x≤1 := by
    calc
      _=6*M*z^3 := by rw [mul_assoc,div_mul_cancel₀ _ (ne_of_gt hx)]
      _≤1 := hsmall
  exact ⟨hx1,hm,hcoef,hs⟩

theorem integer_scale_contraction {x z M : ℝ}
    (hx : 0<x) (hz : 0≤z) (hz1 : z≤1) (hxz : x≤z^4) (hM : 0≤M)
    (hsmall : 6*M*z^3≤1) :
    M*(x^9*(z*x)^6+(x^9)^2/x^6+x^9*((z*x)^6/x^6)^2)≤(z*x)^9/2 := by
  have hg := integer_scale_contraction_gates hx hz hz1 hxz hM hsmall
  have hi := integer_scale_identities (ne_of_gt hx) z
  simpa only [hi.2.1,hi.2.2] using
    scaled_residual_contraction hx hg.1 hg.2.1 hM hg.2.2.1 hg.2.2.2

theorem integer_scale_local_margins {x z J G : ℝ}
    (hx : 0<x) (hz : 0≤z) (hz1 : z≤1) (hxz : x≤z^4) (hJ : 1≤J) (hG : 0≤G)
    (hsmall : 6*((192+8*G)*J)*z^3≤1) :
    J*x^9≤x^6/16 ∧ (z*x)^6≤x^6/8 ∧ x^6≤1 := by
  have hJ0 : 0≤J := le_trans (by norm_num) hJ
  have hg := integer_scale_contraction_gates hx hz hz1 hxz (by positivity) hsmall
  have hi := integer_scale_identities (ne_of_gt hx) z
  simpa only [hi.2.2] using polynomial_local_smallness hx.le hg.1 hg.2.1 hJ hG hg.2.2.2

theorem coefficient_budget_halving (C γ q : ℝ) :
    coefficientBudget C γ (q/2)=128*coefficientBudget C γ q := by
  unfold coefficientBudget
  rw [div_pow,div_div_eq_mul_div]
  norm_num
  ring

end ABCFlow.Moser

