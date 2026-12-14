/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticEvent
import ABCFlow.EventMapDerivative
import ABCFlow.ABCGoal

/-! Analyticity of the actual certified section-leg maps on their closed squares.

At every point, including the boundary, an ambient analytic germ agrees with
the certified map on the source square. The total map is defined as zero
outside that square; no false ambient analyticity claim is made about it.
-/

set_option autoImplicit false

namespace ABCFlow

open Filter Set
open scoped Topology

namespace HSet

theorem chart_analyticAt (N : HSet) (u : Plane) : AnalyticAt ℝ N.chart u := by
  have he : N.chart = fun v => N.chart 0 + N.chartDerivative v :=
    funext N.chart_eq_affine
  rw [he]
  exact analyticAt_const.add (N.chartDerivative.analyticAt u)

theorem coordinates_analyticAt (N : HSet) (x : Space) :
    AnalyticAt ℝ N.coordinates x := by
  have he : N.coordinates = fun y => N.coordinates 0 + N.coordinatesDerivative y :=
    funext N.coordinates_eq_affine
  rw [he]
  exact analyticAt_const.add (N.coordinatesDerivative.analyticAt x)

end HSet

namespace SectionLegWindow

variable {e : Fin 9}

theorem map_has_analytic_extension (B : SectionLegWindow e) (u : HSet.square) :
    ∃ g : Plane → Plane, AnalyticAt ℝ g (u : Plane) ∧
      B.map =ᶠ[𝓝[HSet.square] (u : Plane)] g ∧ B.map u = g u := by
  let N := Geometry.rectangles (Geometry.source e)
  let M := Geometry.rectangles (Geometry.target e)
  obtain ⟨τ, _, _, he, hp⟩ := B.window.hitTime_has_analytic_extension (B.input u)
  let g : Plane → Plane := fun v =>
    M.coordinates (coverFlow (τ (N.chart v)) (N.chart v) - deck B.offset)
  have hg : AnalyticAt ℝ g (u : Plane) := by
    have hflow := hp.comp (f := N.chart) (x := (u : Plane)) (N.chart_analyticAt u)
    exact (M.coordinates_analyticAt _).comp
      (f := fun v => coverFlow (τ (N.chart v)) (N.chart v) - deck B.offset)
      (hflow.sub analyticAt_const)
  have he' : ∀ᶠ v : HSet.square in 𝓝 u, B.map v = g v := by
    filter_upwards [B.input_continuous.continuousAt.eventually he] with v hv
    rw [B.map_on_square]
    change M.coordinates (B.point v - deck B.offset) =
      M.coordinates (coverFlow (τ (N.chart v)) (N.chart v) - deck B.offset)
    rw [show τ (N.chart v) = B.time v from hv]
    rfl
  refine ⟨g, hg, ?_, he'.self_of_nhds⟩
  rw [← map_nhds_subtype_val u]
  exact he'

theorem map_analyticWithinAt (B : SectionLegWindow e) (u : HSet.square) :
    AnalyticWithinAt ℝ B.map HSet.square (u : Plane) := by
  obtain ⟨g, hg, he, h0⟩ := B.map_has_analytic_extension u
  exact hg.analyticWithinAt.congr_of_eventuallyEq he h0

theorem map_analyticOn (B : SectionLegWindow e) : AnalyticOn ℝ B.map HSet.square :=
  fun u hu => B.map_analyticWithinAt ⟨u, hu⟩

end SectionLegWindow

/-- All nine actual certified event-coordinate maps are analytic on their
whole closed source squares, in the ambient-extension sense above. -/
theorem legWindows_map_analyticOn (e : Fin 9) :
    AnalyticOn ℝ (legWindows e).map HSet.square :=
  (legWindows e).map_analyticOn

end ABCFlow

