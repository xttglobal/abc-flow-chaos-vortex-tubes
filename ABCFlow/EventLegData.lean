/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SectionHorseshoe
import ABCFlow.HSetCoordinates
import ABCFlow.EventWindow

/-!
Certified crossing windows produce the actual section-leg maps used by the
return construction. Target coordinates use the exact rectangle inverse
after the specified deck translation. Only the numerical window, corridor,
time and covering bounds remain as inputs.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

structure SectionLegWindow (e : Fin 9) where
  window : CrossingWindow
  offset : Fin 3 → ℤ
  level_eq : window.level = sectionLevel (offset 2)
  source_mem : ∀ u : HSet.square, (Geometry.rectangles (Geometry.source e)).chart u ∈ window.domain
  left_pos : 0 < window.left
  early : ∀ u : HSet.square, ∀ t ∈ Ioo 0 window.left,
    torusFlow t (rectanglePoint (Geometry.source e) u) ∉ sectionPlane
  lower_height : ∀ u : HSet.square, ∀ t ∈ Icc window.left window.right,
    window.level - 2 * Real.pi < coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) 2
  lower_le_left : Geometry.lowerTime e ≤ window.left
  right_le_upper : window.right ≤ Geometry.upperTime e

namespace SectionLegWindow

variable {e : Fin 9}

noncomputable def input (B : SectionLegWindow e) (u : HSet.square) : B.window.domain :=
  ⟨(Geometry.rectangles (Geometry.source e)).chart u, B.source_mem u⟩

theorem input_continuous (B : SectionLegWindow e) : Continuous B.input :=
  ((Geometry.rectangles (Geometry.source e)).chart_continuous.comp continuous_subtype_val).subtype_mk _

noncomputable def time (B : SectionLegWindow e) (u : HSet.square) : ℝ :=
  B.window.hitTime (B.input u)

noncomputable def point (B : SectionLegWindow e) (u : HSet.square) : Space :=
  B.window.hitPoint (B.input u)

theorem time_continuous (B : SectionLegWindow e) : Continuous B.time :=
  B.window.hitTime_continuous.comp B.input_continuous

theorem point_continuous (B : SectionLegWindow e) : Continuous B.point :=
  B.window.hitPoint_continuous.comp B.input_continuous

noncomputable def rawMap (B : SectionLegWindow e) (u : HSet.square) : Plane :=
  (Geometry.rectangles (Geometry.target e)).coordinates (B.point u - deck B.offset)

theorem rawMap_continuous (B : SectionLegWindow e) : Continuous B.rawMap :=
  (Geometry.rectangles (Geometry.target e)).coordinates_continuous.comp
    (B.point_continuous.sub continuous_const)

noncomputable def map (B : SectionLegWindow e) (u : Plane) : Plane := by
  classical
  exact if hu : u ∈ HSet.square then B.rawMap ⟨u, hu⟩ else 0

theorem map_on_square (B : SectionLegWindow e) (u : HSet.square) :
    B.map u = B.rawMap u := by
  simp only [map, dif_pos u.property]

theorem map_continuousOn (B : SectionLegWindow e) : ContinuousOn B.map HSet.square := by
  apply continuousOn_iff_continuous_restrict.mpr
  change Continuous (fun u : HSet.square => B.map u)
  simpa only [B.map_on_square] using B.rawMap_continuous

theorem firstReturn (B : SectionLegWindow e) (u : HSet.square) :
    IsFirstReturn sectionPlane (rectanglePoint (Geometry.source e) u) (B.time u) := by
  apply B.window.isFirstSectionReturn (B.input u) B.left_pos
    (by rw [B.level_eq]; exact sectionLevel_project _) (B.early u) (B.lower_height u)

theorem map_eq_flow (B : SectionLegWindow e) (u : HSet.square) :
    torusFlow (B.time u) (rectanglePoint (Geometry.source e) u) =
      rectanglePoint (Geometry.target e) (B.map u) := by
  have hz : B.point u 2 = sectionLevel (B.offset 2) :=
    (B.window.hitPoint_level (B.input u)).trans B.level_eq
  have hchart := (Geometry.rectangles (Geometry.target e)).project_chart_coordinates
    (Geometry.rectangles_nondegenerate _) B.offset (B.point u) hz
  rw [B.map_on_square]
  calc
    torusFlow (B.time u) (rectanglePoint (Geometry.source e) u) = project (B.point u) :=
      torusFlow_project _ _
    _ = rectanglePoint (Geometry.target e) (B.rawMap u) := hchart.symm

theorem time_bounds (B : SectionLegWindow e) (u : HSet.square) :
    B.time u ∈ Icc (Geometry.lowerTime e) (Geometry.upperTime e) :=
  ⟨B.lower_le_left.trans (B.window.hitTime_mem (B.input u)).1,
    (B.window.hitTime_mem (B.input u)).2.trans B.right_le_upper⟩

structure CoveringBounds (B : SectionLegWindow e) : Prop where
  entry : ∀ u : HSet.square, B.rawMap u 1 ∈ Ioo (-1) 1
  exit : ∀ u : HSet.square,
    (u.val 0 = -1 → (Geometry.orientation e : ℝ) * B.rawMap u 0 < -1) ∧
    (u.val 0 = 1 → 1 < (Geometry.orientation e : ℝ) * B.rawMap u 0)

theorem covers (B : SectionLegWindow e) (h : B.CoveringBounds) : PlanarCrossing.Covers B.map := by
  refine ⟨B.map_continuousOn, ?_, ?_⟩
  · intro u hu
    rw [show B.map u = B.rawMap ⟨u, hu⟩ from B.map_on_square ⟨u, hu⟩]
    exact h.entry ⟨u, hu⟩
  · rcases Geometry.orientation_unit e with he | he
    · left
      intro u hu
      have hx := h.exit ⟨u, hu⟩
      rw [show B.map u = B.rawMap ⟨u, hu⟩ from B.map_on_square ⟨u, hu⟩]
      simpa only [he, Int.cast_one, one_mul] using hx
    · right
      intro u hu
      have hx := h.exit ⟨u, hu⟩
      have heq : B.map u = B.rawMap ⟨u, hu⟩ := B.map_on_square ⟨u, hu⟩
      rw [heq]
      simp only [he, Int.cast_neg, Int.cast_one, neg_one_mul] at hx
      constructor <;> intro hs
      · linarith [hx.1 hs]
      · linarith [hx.2 hs]

/-- A rational event certificate supplies the window and its full-window
lower corridor. The earlier corridor and declared time bracket remain
explicit obligations of the complete numerical leg trace. -/
noncomputable def ofCertificate (c : EventWindowCertificate) (hc : c.check = true)
    (D : Set Space) (hD : c.Encloses D) (k : Fin 3 → ℤ) (hk : c.winding = k 2)
    (hsource : ∀ u : HSet.square, (Geometry.rectangles (Geometry.source e)).chart u ∈ D)
    (hearly : ∀ u : HSet.square, ∀ t ∈ Ioo 0 (c.left : ℝ),
      torusFlow t (rectanglePoint (Geometry.source e) u) ∉ sectionPlane)
    (hlower : Geometry.lowerTime e ≤ (c.left : ℝ))
    (hupper : (c.right : ℝ) ≤ Geometry.upperTime e) : SectionLegWindow e where
  window := c.window hc D hD
  offset := k
  level_eq := by change sectionLevel c.winding = sectionLevel (k 2); rw [hk]
  source_mem := hsource
  left_pos := by
    change (0 : ℝ) < (c.left : ℝ)
    exact_mod_cast (EventWindowCertificate.valid_of_check hc).1
  early := hearly
  lower_height u t ht := c.lower_height hc hD (hsource u) ht
  lower_le_left := hlower
  right_le_upper := hupper

end SectionLegWindow

noncomputable def sectionLegDataOfWindows (B : ∀ e, SectionLegWindow e)
    (h : ∀ e, (B e).CoveringBounds) : SectionLegData where
  map e := (B e).map
  covers e := (B e).covers (h e)
  time e := (B e).time
  continuous_time e := (B e).time_continuous
  firstReturn e := (B e).firstReturn
  map_eq_flow e := (B e).map_eq_flow
  time_bounds e := (B e).time_bounds

theorem fullShiftClaim_of_event_windows (B : ∀ e, SectionLegWindow e)
    (h : ∀ e, (B e).CoveringBounds) : FullShiftClaim :=
  (sectionLegDataOfWindows B h).fullShiftClaim

end ABCFlow
