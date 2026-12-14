/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HSetCoordinates
import ABCFlow.SectionDerivative

/-! Exact derivatives of the inverse affine section coordinates. -/

set_option autoImplicit false

namespace ABCFlow.HSet

noncomputable def coordinatesDerivative (N : HSet) : Space →L[ℝ] Plane :=
  ContinuousLinearMap.pi ![
    N.determinant⁻¹ • (N.entry 1 • ContinuousLinearMap.proj 0 -
      N.entry 0 • ContinuousLinearMap.proj 1),
    N.determinant⁻¹ • (N.exit 0 • ContinuousLinearMap.proj 1 -
      N.exit 1 • ContinuousLinearMap.proj 0)]

theorem coordinatesDerivative_apply (N : HSet) (v : Space) :
    N.coordinatesDerivative v = ![
      (v 0 * N.entry 1 - v 1 * N.entry 0) / N.determinant,
      (N.exit 0 * v 1 - N.exit 1 * v 0) / N.determinant] := by
  ext i
  fin_cases i <;> simp [coordinatesDerivative, div_eq_mul_inv] <;> ring

theorem coordinates_eq_affine (N : HSet) (x : Space) :
    N.coordinates x = N.coordinates 0 + N.coordinatesDerivative x := by
  rw [N.coordinatesDerivative_apply]
  ext i
  fin_cases i <;> simp [coordinates, div_eq_mul_inv] <;> ring

theorem coordinates_hasFDerivAt (N : HSet) (x : Space) :
    HasFDerivAt N.coordinates N.coordinatesDerivative x := by
  convert! ((hasFDerivAt_const (N.coordinates 0) x).add
    N.coordinatesDerivative.hasFDerivAt) using 1
  · exact funext N.coordinates_eq_affine
  · simp

theorem coordinates_sub (N : HSet) (x y : Space) :
    N.coordinates x - N.coordinates y = N.coordinatesDerivative (x - y) := by
  rw [N.coordinates_eq_affine x, N.coordinates_eq_affine y, map_sub]
  abel

end ABCFlow.HSet
