/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledProjectedPolynomial
import ABCFlow.ScaledIntervalFastMul
import ABCFlow.ScaledHigherOrderedSteps

/-! Exact evaluation at point one for ordinary steps. The denominator,
coefficient lookup, rescaling, and summation order remain unchanged. This
specialization is not the shorter final step's time numerator. -/
set_option autoImplicit false

namespace ABCFlow.ScaledProjectedPointOne
open ScaledJetChecker ScaledHigherOrderedSteps

theorem point_one_pow (k : ℕ) :
    (ScaledInterval.point 1).pow k = ScaledInterval.point 1 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [ScaledInterval.pow, ih]
    rfl

theorem point_one_mul (I : ScaledInterval) (hI : Ordered I) :
    (ScaledInterval.point 1).mul I = I := by
  rcases I with ⟨lo, hi⟩
  change lo ≤ hi at hI
  simp [ScaledInterval.mul, ScaledInterval.point, min_eq_left hI, max_eq_right hI]

theorem rowBox_ordered (A : Fin 3 → ℤ) (B : Fin 3 → ScaledInterval) :
    Ordered (ScaledProjectedPolynomial.rowBox A B) :=
  add_ordered (add_ordered (mul_ordered _ _) (mul_ordered _ _)) (mul_ordered _ _)

def rowBox (A : Fin 3 → ℤ) (B : Fin 3 → ScaledInterval) : ScaledInterval :=
  ((ScaledIntervalFastMul.mul (ScaledInterval.point (A 0)) (B 0)).add
    (ScaledIntervalFastMul.mul (ScaledInterval.point (A 1)) (B 1))).add
    (ScaledIntervalFastMul.mul (ScaledInterval.point (A 2)) (B 2))

theorem rowBox_eq (A : Fin 3 → ℤ) (B : Fin 3 → ScaledInterval) :
    rowBox A B = ScaledProjectedPolynomial.rowBox A B := by
  simp only [rowBox, ScaledProjectedPolynomial.rowBox, ScaledIntervalFastMul.mul_eq]

def polynomial (n : ℕ) (A : Fin 3 → ℤ) (r : ℕ) (S C : Table)
    (d e : ℕ) : ScaledInterval :=
  ScaledInterval.sumRange (n+1) (fun k =>
    (rowBox A (ScaledPolynomial.coefficient ScaledProjectedPolynomial.zeroBox S C k)).rescale
      (ScaledProjectedPolynomial.denominator n r d e /
        (e^k * (r * ScaledProjectedPolynomial.coefficientScale d k))))

theorem polynomial_eq (n : ℕ) (A : Fin 3 → ℤ) (r : ℕ) (S C : Table)
    (d e : ℕ) :
    polynomial n A r S C d e =
      ScaledProjectedPolynomial.polynomial n A r S C d (ScaledInterval.point 1) e := by
  simp only [polynomial, ScaledProjectedPolynomial.polynomial, rowBox_eq,
    point_one_pow, point_one_mul _ (rowBox_ordered _ _)]

end ABCFlow.ScaledProjectedPointOne

