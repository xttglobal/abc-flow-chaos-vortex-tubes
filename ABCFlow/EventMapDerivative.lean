/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventLegData
import ABCFlow.HSetCoordinateDerivative

/-!
The actual event-coordinate map has its corrected derivative within the
entire closed source square. Boundary points use the ambient implicit
event extension; no openness of a certificate domain is assumed.
-/

set_option autoImplicit false

namespace ABCFlow.SectionLegWindow

open Filter Set
open scoped Topology

variable {e : Fin 9}

noncomputable def mapDerivative (B : SectionLegWindow e) (u : Plane) : Plane →L[ℝ] Plane := by
  classical
  exact if hu : u ∈ HSet.square then
    (Geometry.rectangles (Geometry.target e)).coordinatesDerivative.comp
      ((eventPointDerivative (B.time ⟨u, hu⟩)
        ((Geometry.rectangles (Geometry.source e)).chart u)).comp
          (Geometry.rectangles (Geometry.source e)).chartDerivative)
  else 0

theorem mapDerivative_on_square (B : SectionLegWindow e) (u : HSet.square) :
    B.mapDerivative u =
      (Geometry.rectangles (Geometry.target e)).coordinatesDerivative.comp
        ((eventPointDerivative (B.time u)
          ((Geometry.rectangles (Geometry.source e)).chart u)).comp
            (Geometry.rectangles (Geometry.source e)).chartDerivative) := by
  simp only [mapDerivative, dif_pos u.property]

theorem map_hasFDerivWithinAt (B : SectionLegWindow e) (u : HSet.square) :
    HasFDerivWithinAt B.map (B.mapDerivative u) HSet.square u := by
  let N := Geometry.rectangles (Geometry.source e)
  let M := Geometry.rectangles (Geometry.target e)
  obtain ⟨τ, h0, _, he, hd⟩ := B.window.hitTime_has_differentiable_extension (B.input u)
  let g : Plane → Plane := fun v =>
    M.coordinates (coverFlow (τ (N.chart v)) (N.chart v) - deck B.offset)
  have hg : HasFDerivAt g (B.mapDerivative u) u := by
    rw [B.mapDerivative_on_square]
    have hp := (hd.hasFDerivAt.comp (u : Plane) (N.chart_hasFDerivAt u)).sub_const (deck B.offset)
    convert! (M.coordinates_hasFDerivAt _).comp (u : Plane) hp using 1
  have he' : ∀ᶠ v : HSet.square in 𝓝 u, B.map v = g v := by
    filter_upwards [B.input_continuous.continuousAt.eventually he] with v hv
    rw [B.map_on_square]
    change M.coordinates (B.point v - deck B.offset) =
      M.coordinates (coverFlow (τ (N.chart v)) (N.chart v) - deck B.offset)
    rw [show τ (N.chart v) = B.time v from hv]
    rfl
  have he'' : B.map =ᶠ[𝓝[HSet.square] (u : Plane)] g := by
    rw [← map_nhds_subtype_val u]
    exact he'
  exact hg.hasFDerivWithinAt.congr_of_eventuallyEq he'' he'.self_of_nhds

noncomputable def targetRow (e : Fin 9) (i : Fin 2) : Space →L[ℝ] ℝ :=
  (ContinuousLinearMap.proj i).comp (Geometry.rectangles (Geometry.target e)).coordinatesDerivative

noncomputable def sourceDirection (e : Fin 9) (j : Fin 2) : Space :=
  (Geometry.rectangles (Geometry.source e)).chartDerivative (HSet.coordinateDirection j)

theorem mapDerivative_coordinate (B : SectionLegWindow e) (u : HSet.square) (i j : Fin 2) :
    B.mapDerivative u (HSet.coordinateDirection j) i = targetRow e i
      (eventPointDerivative (B.time u) ((Geometry.rectangles (Geometry.source e)).chart u)
        (sourceDirection e j)) := by
  rw [B.mapDerivative_on_square]
  rfl

/-- The interval checker bounds the actual derivative of the target chart
coordinate, with row cancellation performed before interval boxing. -/
theorem mapDerivative_coordinate_mem (B : SectionLegWindow e) (u : HSet.square) (i j : Fin 2)
    (c : EventInterval.RowCertificate) (hc : c.check = true)
    (hUrow : targetRow e i (flowDerivative (B.time u)
      ((Geometry.rectangles (Geometry.source e)).chart u) (sourceDirection e j)) ∈ c.directionRow)
    (hUz : flowDerivative (B.time u) ((Geometry.rectangles (Geometry.source e)).chart u)
      (sourceDirection e j) 2 ∈ c.directionVertical)
    (hFrow : targetRow e i (field (B.point u)) ∈ c.fieldRow)
    (hFz : field (B.point u) 2 ∈ c.fieldVertical) :
    B.mapDerivative u (HSet.coordinateDirection j) i ∈ c.output := by
  rw [B.mapDerivative_coordinate]
  exact c.sound hc (targetRow e i) (B.time u) _ (sourceDirection e j) hUrow hUz hFrow hFz

end ABCFlow.SectionLegWindow
