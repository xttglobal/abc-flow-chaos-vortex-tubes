/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Differential

/-! Spatial derivatives of the ABC field descend through the same deck
translations as the field. The direction vectors are not translated. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow

theorem jacobian_deck (x : Space) (k : Fin 3 → ℤ) :
    jacobian (x + deck k) = jacobian x := by
  apply ContinuousLinearMap.ext
  intro v
  funext i
  fin_cases i <;>
    simp [jacobian_apply, deck, Real.sin_add_int_mul_two_pi,
      Real.cos_add_int_mul_two_pi]

theorem hessian_deck (x u : Space) (k : Fin 3 → ℤ) :
    hessian (x + deck k) u = hessian x u := by
  apply ContinuousLinearMap.ext
  intro v
  funext i
  fin_cases i <;>
    simp [hessian_apply, deck, Real.sin_add_int_mul_two_pi,
      Real.cos_add_int_mul_two_pi]

end ABCFlow

