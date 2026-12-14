/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FirstReturnPersistence

/-! One open source-section neighborhood for each certified analytic first return.
The new extension agrees with the original map on the entire closed square;
the original map's zero extension outside that square is never used there. -/

set_option autoImplicit false

namespace ABCFlow

open Set Filter
open scoped Topology

namespace HSet

/-- Canonical actual first-section time, with an arbitrary value where no
first return exists. All conclusions below explicitly establish existence. -/
noncomputable def firstSectionTime (N : HSet) (v : Plane) : ℝ := by
  classical
  exact if h : ∃ t, IsFirstReturn sectionPlane (project (N.chart v)) t then
    h.choose else 0

theorem firstSectionTime_eq (N : HSet) (v : Plane) {t : ℝ}
    (ht : IsFirstReturn sectionPlane (project (N.chart v)) t) :
    N.firstSectionTime v = t := by
  classical
  have h : ∃ s, IsFirstReturn sectionPlane (project (N.chart v)) s := ⟨t, ht⟩
  simp only [firstSectionTime, dif_pos h]
  exact h.choose_spec.time_unique ht

theorem firstSectionTime_eventuallyEq (N : HSet) (u : Plane) (τ : Plane → ℝ)
    (h : ∀ᶠ v in 𝓝 u, IsFirstReturn sectionPlane (project (N.chart v)) (τ v)) :
    N.firstSectionTime =ᶠ[𝓝 u] τ :=
  h.mono (fun v hv => N.firstSectionTime_eq v hv)

theorem firstSectionTime_analyticAt (N : HSet) (u : Plane) {t : ℝ}
    (ht : IsFirstReturn sectionPlane (project (N.chart u)) t)
    (hs : field (N.chart u) 2 ≠ 0)
    (ha : field (coverFlow t (N.chart u)) 2 ≠ 0) :
    AnalyticAt ℝ N.firstSectionTime u := by
  obtain ⟨τ, _, hτa, hτ, _⟩ := exists_analytic_firstReturn_germ N u t ht hs ha
  exact hτa.congr (N.firstSectionTime_eventuallyEq u τ hτ).symm

end HSet

namespace SectionLegWindow

variable {e : Fin 9}

noncomputable def returnNeighborhoodData (B : SectionLegWindow e) : Set Plane :=
  let N := Geometry.rectangles (Geometry.source e)
  {v | IsFirstReturn sectionPlane (project (N.chart v)) (N.firstSectionTime v) ∧
    0 < field (N.chart v) 2 ∧
    0 < field (coverFlow (N.firstSectionTime v) (N.chart v)) 2 ∧
    coverFlow (N.firstSectionTime v) (N.chart v) 2 = B.window.level}

noncomputable def returnNeighborhood (B : SectionLegWindow e) : Set Plane :=
  interior B.returnNeighborhoodData

theorem returnNeighborhood_isOpen (B : SectionLegWindow e) :
    IsOpen B.returnNeighborhood := isOpen_interior

theorem square_subset_returnNeighborhood (B : SectionLegWindow e) :
    HSet.square ⊆ B.returnNeighborhood := by
  intro u hu
  let N := Geometry.rectangles (Geometry.source e)
  let t := B.time ⟨u, hu⟩
  have ht : IsFirstReturn sectionPlane (project (N.chart u)) t := B.firstReturn ⟨u, hu⟩
  have hs : 0 < field (N.chart u) 2 :=
    lt_of_lt_of_le (by norm_num : (0 : ℝ) < 10966 / 10000)
      (Clearance.field_speed_uniform (Geometry.source e) hu)
  have ha : 0 < field (coverFlow t (N.chart u)) 2 :=
    B.window.speed_pos.trans_le (B.window.hitPoint_speed (B.input ⟨u, hu⟩))
  obtain ⟨τ, hτ0, hτa, hτ, he⟩ := exists_analytic_firstReturn_germ N u t ht
    (ne_of_gt hs) (ne_of_gt ha)
  have heq := N.firstSectionTime_eventuallyEq u τ hτ
  have hsc : Continuous (fun v : Plane => field (N.chart v) 2) :=
    (continuous_apply 2).comp (field_continuous.comp N.chart_continuous)
  have hac : ContinuousAt (fun v : Plane => field (coverFlow (τ v) (N.chart v)) 2) u :=
    ((continuous_apply 2).comp field_continuous).continuousAt.comp
      (coverFlow.cont'.continuousAt.comp (hτa.continuousAt.prodMk N.chart_continuous.continuousAt))
  have has : 0 < field (coverFlow (τ u) (N.chart u)) 2 := by rw [hτ0]; exact ha
  have hlevel : coverFlow t (N.chart u) 2 = B.window.level :=
    B.window.hitTime_eq_level (B.input ⟨u, hu⟩)
  apply mem_interior_iff_mem_nhds.mpr
  filter_upwards [hτ, heq, he, hsc.continuousAt.preimage_mem_nhds (Ioi_mem_nhds hs),
    hac.preimage_mem_nhds (Ioi_mem_nhds has)] with v hv hvq hve hvs hva
  change IsFirstReturn sectionPlane (project (N.chart v)) (N.firstSectionTime v) ∧ _
  rw [hvq]
  exact ⟨hv, hvs, hva, hve.trans hlevel⟩

noncomputable def analyticTime (B : SectionLegWindow e) : Plane → ℝ :=
  (Geometry.rectangles (Geometry.source e)).firstSectionTime

noncomputable def analyticMap (B : SectionLegWindow e) (v : Plane) : Plane :=
  (Geometry.rectangles (Geometry.target e)).coordinates
    (coverFlow (B.analyticTime v) ((Geometry.rectangles (Geometry.source e)).chart v) - deck B.offset)

theorem analyticTime_eq (B : SectionLegWindow e) (u : HSet.square) :
    B.analyticTime u = B.time u :=
  (Geometry.rectangles (Geometry.source e)).firstSectionTime_eq u (B.firstReturn u)

theorem analyticMap_eq (B : SectionLegWindow e) (u : HSet.square) :
    B.analyticMap u = B.map u := by
  rw [B.map_on_square]
  simp only [analyticMap, B.analyticTime_eq]
  rfl

theorem analyticTime_firstReturn (B : SectionLegWindow e) {v : Plane}
    (hv : v ∈ B.returnNeighborhood) :
    IsFirstReturn sectionPlane (rectanglePoint (Geometry.source e) v) (B.analyticTime v) :=
  (interior_subset hv).1

theorem analyticTime_analyticAt (B : SectionLegWindow e) {v : Plane}
    (hv : v ∈ B.returnNeighborhood) : AnalyticAt ℝ B.analyticTime v := by
  have h := interior_subset hv
  exact (Geometry.rectangles (Geometry.source e)).firstSectionTime_analyticAt v
    h.1 (ne_of_gt h.2.1) (ne_of_gt h.2.2.1)

theorem analyticMap_analyticAt (B : SectionLegWindow e) {v : Plane}
    (hv : v ∈ B.returnNeighborhood) : AnalyticAt ℝ B.analyticMap v := by
  let N := Geometry.rectangles (Geometry.source e)
  have hf := (coverFlow_analyticAt_joint (B.analyticTime v) (N.chart v)).comp
    (f := fun w => (B.analyticTime w, N.chart w)) (x := v)
    ((B.analyticTime_analyticAt hv).prod (N.chart_analyticAt v))
  exact ((Geometry.rectangles (Geometry.target e)).coordinates_analyticAt _).comp
    (hf.sub analyticAt_const)

theorem analyticMap_eq_flow (B : SectionLegWindow e) {v : Plane}
    (hv : v ∈ B.returnNeighborhood) :
    torusFlow (B.analyticTime v) (rectanglePoint (Geometry.source e) v) =
      rectanglePoint (Geometry.target e) (B.analyticMap v) := by
  have hz := (interior_subset hv).2.2.2
  have hc := (Geometry.rectangles (Geometry.target e)).project_chart_coordinates
    (Geometry.rectangles_nondegenerate _) B.offset
    (coverFlow (B.analyticTime v) ((Geometry.rectangles (Geometry.source e)).chart v))
    (hz.trans B.level_eq)
  exact (torusFlow_project _ _).trans hc.symm

theorem analyticTime_positiveSection (B : SectionLegWindow e) {v : Plane}
    (hv : v ∈ B.returnNeighborhood) :
    rectanglePoint (Geometry.source e) v ∈ positiveSection ∧
      IsFirstReturn positiveSection (rectanglePoint (Geometry.source e) v) (B.analyticTime v) := by
  have hd := interior_subset hv
  have hs : rectanglePoint (Geometry.source e) v ∈ positiveSection := by
    constructor
    · simp [rectanglePoint, project, HSet.chart_z]
    · simpa only [rectanglePoint, sectionSpeed_project] using hd.2.1
  refine ⟨hs, (B.analyticTime_firstReturn hv).of_subset (fun _ h => h.1) ?_⟩
  refine ⟨(B.analyticTime_firstReturn hv).2.1, ?_⟩
  simpa only [rectanglePoint, torusFlow_project, sectionSpeed_project, analyticTime]
    using hd.2.2.1

end SectionLegWindow

/-- Literal neighborhood form for every actual certified leg. Both time and
map are analytic on one open section-coordinate neighborhood containing the
entire closed square, and give the genuine positive-section first return. -/
theorem legWindows_analytic_firstReturn_neighborhood (e : Fin 9) :
    ∃ (U : Set Plane) (τ : Plane → ℝ) (g : Plane → Plane),
      IsOpen U ∧ HSet.square ⊆ U ∧ AnalyticOnNhd ℝ τ U ∧ AnalyticOnNhd ℝ g U ∧
      (∀ u : HSet.square, τ u = (legWindows e).time u ∧ g u = (legWindows e).map u) ∧
      (∀ v ∈ U, rectanglePoint (Geometry.source e) v ∈ positiveSection ∧
        IsFirstReturn positiveSection (rectanglePoint (Geometry.source e) v) (τ v) ∧
        torusFlow (τ v) (rectanglePoint (Geometry.source e) v) =
          rectanglePoint (Geometry.target e) (g v)) := by
  let B := legWindows e
  refine ⟨B.returnNeighborhood, B.analyticTime, B.analyticMap,
    B.returnNeighborhood_isOpen, B.square_subset_returnNeighborhood,
    fun _ hv => B.analyticTime_analyticAt hv, fun _ hv => B.analyticMap_analyticAt hv,
    fun u => ⟨B.analyticTime_eq u, B.analyticMap_eq u⟩, ?_⟩
  intro v hv
  exact ⟨(B.analyticTime_positiveSection hv).1,
    (B.analyticTime_positiveSection hv).2, B.analyticMap_eq_flow hv⟩

/-- Physical injectivity also holds between any two of the neighborhood
representations, including the two charts for the N0 return. -/
theorem legWindows_neighborhood_previous_unique (e f : Fin 9) {v w : Plane}
    (hv : v ∈ (legWindows e).returnNeighborhood)
    (hw : w ∈ (legWindows f).returnNeighborhood)
    (he : rectanglePoint (Geometry.target e) ((legWindows e).analyticMap v) =
      rectanglePoint (Geometry.target f) ((legWindows f).analyticMap w)) :
    rectanglePoint (Geometry.source e) v = rectanglePoint (Geometry.source f) w ∧
      (legWindows e).analyticTime v = (legWindows f).analyticTime w := by
  have hs := (legWindows e).analyticTime_positiveSection hv
  have ht := (legWindows f).analyticTime_positiveSection hw
  exact hs.2.previous_unique hs.1 ht.1 ht.2
    (((legWindows e).analyticMap_eq_flow hv).trans
      (he.trans ((legWindows f).analyticMap_eq_flow hw).symm))

end ABCFlow

