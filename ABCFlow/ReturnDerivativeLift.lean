/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CertifiedHyperbolicCocycle

/-! Exact physical derivative identities for lifting section directions.
The return-time covector is identified with an actual differentiable event
germ. No cone enclosure or invariant bundle is assumed by these identities.
-/

set_option autoImplicit false
namespace ABCFlow
open Set Filter
open scoped Topology

/-- The spatial derivative transports the actual generating vector field. -/
theorem flowDerivative_field (t : ℝ) (x : Space) :
    flowDerivative t x (field x) = field (coverFlow t x) := by
  have hzero : HasDerivAt (fun s => coverFlow s x) (field x) 0 := by
    simpa using coverFlow_hasDerivAt x 0
  have hf : HasFDerivAt (coverFlow t) (flowDerivative t x) (coverFlow 0 x) := by
    simpa only [Flow.map_zero, flowDerivative] using! (coverFlow_differentiable t x).hasFDerivAt
  have hcomp := hf.comp_hasDerivAt (f := fun s : ℝ => coverFlow s x) 0 hzero
  have hshift := (coverFlow_hasDerivAt x (0 + t)).scomp (h := fun s : ℝ => s + t)
    0 ((hasDerivAt_id 0).add_const t)
  have he : (fun s : ℝ => coverFlow (s + t) x) =
      (fun s => coverFlow t (coverFlow s x)) := by
    funext s
    rw [add_comm, Flow.map_add]
  have hshift' : HasDerivAt (fun s => coverFlow t (coverFlow s x))
      (field (coverFlow t x)) 0 := by
    simpa only [zero_add, one_smul, Function.comp_def, he] using hshift
  exact hcomp.unique hshift'

theorem eventTimeDerivative_apply_flowDerivative (t : ℝ) (x v : Space) :
    eventTimeDerivative t x v = -(flowDerivative t x v 2 / field (coverFlow t x) 2) := by
  have he : fderiv ℝ (fun y => coverFlow t y 2) x =
      (ContinuousLinearMap.proj 2).comp (flowDerivative t x) := by
    simpa only [Function.comp_apply] using!
      ((hasFDerivAt_apply 2 (coverFlow t x)).comp x
        (coverFlow_differentiable t x).hasFDerivAt).fderiv
  rw [eventTimeDerivative, he]
  simp [div_eq_mul_inv, mul_comm]

namespace HSet

theorem chartDerivative_coordinatesDerivative (N : HSet) (hN : N.determinant ≠ 0)
    (v : Space) (hv : v 2 = 0) : N.chartDerivative (N.coordinatesDerivative v) = v := by
  rw [N.coordinatesDerivative_apply]
  ext i
  fin_cases i
  · change N.exit 0 * ((v 0 * N.entry 1 - v 1 * N.entry 0) / N.determinant) +
      N.entry 0 * ((N.exit 0 * v 1 - N.exit 1 * v 0) / N.determinant) = v 0
    field_simp [hN]
    simp only [determinant]
    ring
  · change N.exit 1 * ((v 0 * N.entry 1 - v 1 * N.entry 0) / N.determinant) +
      N.entry 1 * ((N.exit 0 * v 1 - N.exit 1 * v 0) / N.determinant) = v 1
    field_simp [hN]
    simp only [determinant]
    ring
  · change (0 : ℝ) = v 2
    exact hv.symm

end HSet

namespace SectionLegWindow
variable {e : Fin 9}

noncomputable def timeDerivative (B : SectionLegWindow e) (u : HSet.square) : Plane →L[ℝ] ℝ :=
  (eventTimeDerivative (B.time u) ((Geometry.rectangles (Geometry.source e)).chart u)).comp
    (Geometry.rectangles (Geometry.source e)).chartDerivative

theorem timeDerivative_apply (B : SectionLegWindow e) (u : HSet.square) (v : Plane) :
    B.timeDerivative u v =
      -(flowDerivative (B.time u) ((Geometry.rectangles (Geometry.source e)).chart u)
        ((Geometry.rectangles (Geometry.source e)).chartDerivative v) 2 / field (B.point u) 2) :=
  eventTimeDerivative_apply_flowDerivative _ _ _

/-- This covector differentiates an actual local event-time extension,
including source points on the boundary of the closed rectangle. -/
theorem time_has_differentiable_extension (B : SectionLegWindow e) (u : HSet.square) :
    ∃ τ : Plane → ℝ, τ u = B.time u ∧ HasFDerivAt τ (B.timeDerivative u) u ∧
      (∀ᶠ v : HSet.square in 𝓝 u, τ v = B.time v) := by
  obtain ⟨τ, h0, hd, he, _⟩ := B.window.hitTime_has_differentiable_extension (B.input u)
  refine ⟨fun v => τ ((Geometry.rectangles (Geometry.source e)).chart v), h0, ?_, ?_⟩
  · exact hd.hasFDerivAt.comp (u : Plane)
      ((Geometry.rectangles (Geometry.source e)).chart_hasFDerivAt u)
  · exact B.input_continuous.continuousAt.eventually he

theorem timeDerivative_eval_continuous (B : SectionLegWindow e)
    (v : HSet.square → Plane) (hv : Continuous v) :
    Continuous fun u => B.timeDerivative u (v u) := by
  let N := Geometry.rectangles (Geometry.source e)
  let U := fun u : HSet.square => flowDerivative (B.time u) (N.chart u) (N.chartDerivative (v u))
  let F := fun u : HSet.square => field (B.point u)
  have hU : Continuous U :=
    (flowDerivative_continuous.comp (B.time_continuous.prodMk
      (N.chart_continuous.comp continuous_subtype_val))).clm_apply
        (N.chartDerivative.continuous.comp hv)
  have hF : Continuous F := field_continuous.comp B.point_continuous
  have hn : ∀ u : HSet.square, F u 2 ≠ 0 := fun u =>
    ne_of_gt (B.window.speed_pos.trans_le (B.window.hitPoint_speed (B.input u)))
  simpa only [timeDerivative_apply, U, F, N, Function.comp_def, Pi.neg_apply, Pi.div_apply] using!
    (((continuous_apply 2).comp hU).div ((continuous_apply 2).comp hF) hn).neg

theorem point_eq_chart_add_deck (B : SectionLegWindow e) (u : HSet.square) :
    B.point u = (Geometry.rectangles (Geometry.target e)).chart (B.map u) + deck B.offset := by
  have hz : (B.point u - deck B.offset) 2 = Real.pi := by
    change B.point u 2 - (B.offset 2 : ℝ) * (2 * Real.pi) = Real.pi
    rw [show B.point u 2 = B.window.level from B.window.hitPoint_level (B.input u),
      B.level_eq, sectionLevel]
    ring
  rw [B.map_on_square]
  change B.point u = (Geometry.rectangles (Geometry.target e)).chart
    ((Geometry.rectangles (Geometry.target e)).coordinates (B.point u - deck B.offset)) + _
  rw [(Geometry.rectangles (Geometry.target e)).chart_coordinates_of_level
    (Geometry.rectangles_nondegenerate _) _ hz, sub_add_cancel]

theorem point_field_eq (B : SectionLegWindow e) (u : HSet.square) :
    field (B.point u) = field ((Geometry.rectangles (Geometry.target e)).chart (B.map u)) := by
  rw [B.point_eq_chart_add_deck, field_deck]

/-- The fixed-time spatial derivative differs from the event derivative
by exactly the return-time covector in the flow direction. -/
theorem flowDerivative_chart (B : SectionLegWindow e) (u : HSet.square) (v : Plane) :
    flowDerivative (B.time u) ((Geometry.rectangles (Geometry.source e)).chart u)
      ((Geometry.rectangles (Geometry.source e)).chartDerivative v) =
    (Geometry.rectangles (Geometry.target e)).chartDerivative (B.mapDerivative u v) -
      B.timeDerivative u v • field (B.point u) := by
  have hn : field (B.point u) 2 ≠ 0 :=
    ne_of_gt (B.window.speed_pos.trans_le (B.window.hitPoint_speed (B.input u)))
  have hz : eventPointDerivative (B.time u) ((Geometry.rectangles (Geometry.source e)).chart u)
      ((Geometry.rectangles (Geometry.source e)).chartDerivative v) 2 = 0 := by
    rw [eventPointDerivative_apply_flowDerivative]
    change _ - (_ / field (B.point u) 2) * field (B.point u) 2 = 0
    rw [div_mul_cancel₀ _ hn, sub_self]
  rw [B.mapDerivative_on_square, ContinuousLinearMap.comp_apply, ContinuousLinearMap.comp_apply,
    (Geometry.rectangles (Geometry.target e)).chartDerivative_coordinatesDerivative
      (Geometry.rectangles_nondegenerate _) _ hz,
    eventPointDerivative_apply_flowDerivative, B.timeDerivative_apply]
  simp only [SectionLegWindow.point, CrossingWindow.hitPoint, SectionLegWindow.input,
    SectionLegWindow.time,
    neg_smul, sub_neg_eq_add, sub_add_cancel]

/-- Actual physical transport in the section-plus-flow decomposition. -/
theorem flowDerivative_lift (B : SectionLegWindow e) (u : HSet.square) (v : Plane) (c : ℝ) :
    flowDerivative (B.time u) ((Geometry.rectangles (Geometry.source e)).chart u)
      ((Geometry.rectangles (Geometry.source e)).chartDerivative v +
        c • field ((Geometry.rectangles (Geometry.source e)).chart u)) =
    (Geometry.rectangles (Geometry.target e)).chartDerivative (B.mapDerivative u v) +
      (c - B.timeDerivative u v) •
        field ((Geometry.rectangles (Geometry.target e)).chart (B.map u)) := by
  rw [map_add, map_smul, B.flowDerivative_chart, flowDerivative_field]
  change _ - _ • field (B.point u) + c • field (B.point u) = _
  rw [B.point_field_eq, sub_smul]
  abel

end SectionLegWindow
end ABCFlow

