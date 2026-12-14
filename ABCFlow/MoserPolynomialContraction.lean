/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Polynomial scale coordinates avoid fractional powers in the one-step
contraction. All coefficient powers are retained. This is scalar algebra;
the analytic residual majorant and infinite schedule are separate obligations. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

theorem polynomial_scale (x m : ℝ) :
    (x^6)^3=(x^9)^2 ∧ (m^2*x^8)^3=(m^3*x^12)^2 := by
  constructor <;> ring

theorem polynomial_residual_scale {x : ℝ} (hx : x≠0) (m : ℝ) :
    x^9*(m^2*x^8)+(x^9)^2/x^6+x^9*((m^2*x^8)/x^6)^2=
      m^2*x^17+x^12+m^4*x^13 := by
  field_simp

theorem polynomial_contraction {x m M : ℝ}
    (hx : 0≤x) (hx1 : x≤1) (hm : 1≤m) (hM : 0≤M)
    (hcoef : 6*M≤m^3) (hsmall : 6*M*m*x≤1) :
    M*(m^2*x^17+x^12+m^4*x^13)≤(m^3*x^12)/2 := by
  have hm0 : 0≤m := le_trans (by norm_num) hm
  have hx4 : x^4≤m^2 := (pow_le_one₀ hx hx1).trans (by nlinarith [sq_nonneg (m-1)])
  have hfirst : M*m^2*x^17≤M*m^4*x^13 := by
    calc
      M*m^2*x^17=(M*m^2*x^13)*x^4 := by ring
      _≤(M*m^2*x^13)*m^2 := mul_le_mul_of_nonneg_left hx4 (by positivity)
      _=M*m^4*x^13 := by ring
  have hthird : 6*(M*m^4*x^13)≤m^3*x^12 := by
    calc
      6*(M*m^4*x^13)=(6*M*m*x)*(m^3*x^12) := by ring
      _≤1*(m^3*x^12) := mul_le_mul_of_nonneg_right hsmall (by positivity)
      _=m^3*x^12 := one_mul _
  have hmiddle : 6*(M*x^12)≤m^3*x^12 := by
    calc
      6*(M*x^12)=(6*M)*x^12 := by ring
      _≤m^3*x^12 := mul_le_mul_of_nonneg_right hcoef (by positivity)
  calc
    M*(m^2*x^17+x^12+m^4*x^13)=M*m^2*x^17+M*x^12+M*m^4*x^13 := by ring
    _≤(m^3*x^12)/2 := by linarith only [hfirst,hthird,hmiddle]

theorem scaled_residual_contraction {x m M : ℝ}
    (hx : 0<x) (hx1 : x≤1) (hm : 1≤m) (hM : 0≤M)
    (hcoef : 6*M≤m^3) (hsmall : 6*M*m*x≤1) :
    M*(x^9*(m^2*x^8)+(x^9)^2/x^6+x^9*((m^2*x^8)/x^6)^2)≤
      (m^3*x^12)/2 := by
  rw [polynomial_residual_scale (ne_of_gt hx)]
  exact polynomial_contraction hx.le hx1 hm hM hcoef hsmall

end ABCFlow.Moser

