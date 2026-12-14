/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HSet
import ABCFlow.VariationalODE

/-! # Derivatives of the exact section charts and their physical-time images -/

set_option autoImplicit false

namespace ABCFlow.HSet

noncomputable def chartDerivative (N : HSet) : Plane →L[ℝ] Space :=
  ContinuousLinearMap.pi ![
    N.exit 0 • ContinuousLinearMap.proj 0 + N.entry 0 • ContinuousLinearMap.proj 1,
    N.exit 1 • ContinuousLinearMap.proj 0 + N.entry 1 • ContinuousLinearMap.proj 1,
    0]

theorem chart_eq_affine (N : HSet) (u : Plane) :
    N.chart u = N.chart 0 + N.chartDerivative u := by
  ext i
  fin_cases i <;> simp [chart, chartDerivative] <;> ring

theorem chart_hasFDerivAt (N : HSet) (u : Plane) :
    HasFDerivAt N.chart N.chartDerivative u := by
  convert! ((hasFDerivAt_const (N.chart 0) u).add N.chartDerivative.hasFDerivAt) using 1
  · exact funext N.chart_eq_affine
  · simp

def coordinateDirection (j : Fin 2) : Plane := fun k => if k = j then 1 else 0

theorem flow_chart_hasFDerivAt (N : HSet) (t : ℝ) (u : Plane) :
    HasFDerivAt (fun v => coverFlow t (N.chart v))
      ((flowDerivative t (N.chart u)).comp N.chartDerivative) u :=
  (coverFlow_differentiable t (N.chart u)).hasFDerivAt.comp u (N.chart_hasFDerivAt u)

theorem flow_chart_fderiv_coordinate (N : HSet) (t : ℝ) (u : Plane) (j : Fin 2) :
    fderiv ℝ (fun v => coverFlow t (N.chart v)) u (coordinateDirection j) =
      flowDerivative t (N.chart u) (N.chartDerivative (coordinateDirection j)) := by
  rw [(N.flow_chart_hasFDerivAt t u).fderiv]
  rfl

end ABCFlow.HSet
