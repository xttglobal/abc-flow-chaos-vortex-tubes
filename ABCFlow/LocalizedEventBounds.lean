/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ConeSecants
import ABCFlow.RectangleTiltedCoordinates
import ABCFlow.QuadraticTangentTraceProjection
import ABCFlow.CellRectangleTrace

/-! A cellwise route from validated flow tubes to actual cone-hull membership.
The existing first-return window supplies the event. A separately proved
positive speed can sharpen its time enclosure; all row corrections then
apply at that same actual event, including closed-cell boundary points.
-/

set_option autoImplicit false
namespace ABCFlow
open Set

namespace CrossingWindow

theorem hitTime_distance_le_of_speed (W : CrossingWindow) (x : W.domain)
    {s m : ℝ} (hs : s ∈ Icc W.left W.right) (hm : 0 < m)
    (hfield : ∀ t ∈ Icc W.left W.right, m ≤ field (coverFlow t x) 2) :
    |W.hitTime x - s| ≤ |coverFlow s x 2 - W.level| / m := by
  rw [le_div_iff₀ hm]
  rcases le_total s (W.hitTime x) with h | h
  · have hi := coverFlow_vertical_increase x hfield hs (W.hitTime_mem x) h
    rw [W.hitTime_eq_level] at hi
    rw [abs_of_nonneg (sub_nonneg.mpr h)]
    nlinarith [neg_le_abs (coverFlow s x 2 - W.level)]
  · have hi := coverFlow_vertical_increase x hfield (W.hitTime_mem x) hs h
    rw [W.hitTime_eq_level] at hi
    rw [abs_of_nonpos (sub_nonpos.mpr h)]
    nlinarith [le_abs_self (coverFlow s x 2 - W.level)]

/-- Clipping the nominal error interval to the original window preserves
containment of the actual event; the supplied endpoints may round outwards. -/
theorem hitTime_mem_refined (W : CrossingWindow) (x : W.domain)
    {s m E a b : ℝ} (hs : s ∈ Icc W.left W.right) (hm : 0 < m)
    (hfield : ∀ t ∈ Icc W.left W.right, m ≤ field (coverFlow t x) 2)
    (hE : |coverFlow s x 2 - W.level| ≤ E)
    (ha : a ≤ max W.left (s - E / m)) (hb : min W.right (s + E / m) ≤ b) :
    W.hitTime x ∈ Icc a b := by
  have he := (W.hitTime_distance_le_of_speed x hs hm hfield).trans
    (div_le_div_of_nonneg_right hE hm.le)
  have hh := abs_le.mp he
  have ht := W.hitTime_mem x
  exact ⟨ha.trans (max_le ht.1 (by linarith)),
    (le_min ht.2 (by linarith)).trans hb⟩

end CrossingWindow

namespace LocalizedEventBounds

/-- Independently checked field enclosure on an entire spatial tube. -/
structure FieldBox where
  position : JetChecker.Box
  fieldBox : JetChecker.Box
  order : ℕ
  winding : Fin 3 → ℤ
  reflect : Fin 3 → Bool

def FieldBox.Valid (c : FieldBox) : Prop :=
  ∀ i, (FieldInterval.enclosure c.order c.position c.winding c.reflect i).Included (c.fieldBox i)
instance (c : FieldBox) : Decidable c.Valid := by unfold FieldBox.Valid; infer_instance

theorem FieldBox.sound (c : FieldBox) (hc : c.Valid) {x : Space}
    (hx : ∀ i, x i ∈ c.position i) (i : Fin 3) : field x i ∈ c.fieldBox i :=
  RationalInterval.mem_of_included (hc i)
    (FieldInterval.enclosure_mem c.order c.position c.winding c.reflect hx i)

def entry (D : ConeHullCertificate.Box) (i j : Fin 2) : RationalInterval :=
  ![![D.a, D.b], ![D.c, D.d]] i j

structure RowBounds where
  tilt : Fin 2 → ℚ
  fieldBox : JetChecker.Box
  directionBox : Fin 2 → JetChecker.Box
  output : ConeHullCertificate.Box

def RowBounds.corrected (c : RowBounds) (e : Fin 9) (i j : Fin 2) : RationalInterval :=
  let row := RectangleSources.tiltedCoordinateRow (Geometry.target e) i (c.tilt i)
  EventInterval.correctedRow
    (QuadraticStepCertificate.rowBox row (c.directionBox j)) (c.directionBox j 2)
    (QuadraticStepCertificate.rowBox row c.fieldBox) (c.fieldBox 2)

def RowBounds.Valid (c : RowBounds) (e : Fin 9) : Prop :=
  0 < (c.fieldBox 2).lo ∧ ∀ i j, (c.corrected e i j).Included (entry c.output i j)
instance (c : RowBounds) (e : Fin 9) : Decidable (c.Valid e) := by
  unfold RowBounds.Valid; infer_instance

theorem RowBounds.sound (c : RowBounds) {e : Fin 9} (B : SectionLegWindow e)
    (hc : c.Valid e) (u : HSet.square)
    (hF : ∀ i, field (B.point u) i ∈ c.fieldBox i)
    (hU : ∀ j i, flowDerivative (B.time u)
      ((Geometry.rectangles (Geometry.source e)).chart u) (SectionLegWindow.sourceDirection e j) i ∈
        c.directionBox j i) (i j : Fin 2) :
    B.mapDerivative u (HSet.coordinateDirection j) i ∈ entry c.output i j := by
  have hpos : (0 : ℝ) < (c.fieldBox 2).lo := by exact_mod_cast hc.1
  have hne : field (coverFlow (B.time u)
      ((Geometry.rectangles (Geometry.source e)).chart u)) 2 ≠ 0 :=
    (hpos.trans_le (hF 2).1).ne'
  rw [B.mapDerivative_coordinate,
    ← SectionLegWindow.tiltedRow_eventPointDerivative e i (c.tilt i) (B.time u) _
      (SectionLegWindow.sourceDirection e j) hne]
  apply RationalInterval.mem_of_included (hc.2 i j)
  apply EventInterval.correctedRow_mem (SectionLegWindow.tiltedRow e i (c.tilt i)) hc.1
  · rw [← RectangleSources.tiltedCoordinateRow_target]
    exact QuadraticStepCertificate.rowBox_mem _ (hU j)
  · exact hU j 2
  · rw [← RectangleSources.tiltedCoordinateRow_target]
    exact QuadraticStepCertificate.rowBox_mem _ hF
  · exact hF 2

/-- Any refined interval containing the existing actual hit time may be used
for the derivative tubes; it need not be the original whole-source window. -/
theorem RowBounds.encloses_on (c : RowBounds) {e : Fin 9} (B : SectionLegWindow e)
    (hc : c.Valid e) {S : Set Plane} (hS : S ⊆ HSet.square) {a b : ℝ}
    (ht : ∀ u (hu : u ∈ S), B.time ⟨u, hS hu⟩ ∈ Icc a b)
    (hF : ∀ u ∈ S, ∀ t ∈ Icc a b, ∀ i,
      field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u)) i ∈ c.fieldBox i)
    (hU : ∀ u ∈ S, ∀ t ∈ Icc a b, ∀ j i,
      flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart u)
        (SectionLegWindow.sourceDirection e j) i ∈ c.directionBox j i) :
    ConeSecants.Encloses B.mapDerivative S c.output := by
  intro u hu
  have he := c.sound B hc ⟨u, hS hu⟩ (hF u hu _ (ht u hu)) (hU u hu _ (ht u hu))
  exact ⟨he 0 0, he 0 1, he 1 0, he 1 1⟩

/-- All closed cells, including their boundaries, must be covered before a
whole-square derivative hull may be asserted. -/
theorem encloses_of_cells {e : Fin 9} (B : SectionLegWindow e)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (D : ConeHullCertificate.Box)
    (hc : ∀ k : SourceGrid.Index n,
      ConeSecants.Encloses B.mapDerivative (SourceGrid.cell n k) D) :
    ConeSecants.Encloses B.mapDerivative HSet.square D := by
  intro u hu
  obtain ⟨k, hk⟩ := SourceGrid.exists_cell hn hu
  exact hc k u hk

/-- Both actual tangent columns on a final trace step, from the original
closed source cell and its original chart directions. -/
theorem cell_direction_tube (e : Fin 9) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (k : SourceGrid.Index n) (before : List QuadraticTangentStepCertificate)
    (last : QuadraticTangentStepCertificate)
    (hc : QuadraticTangentTrace.check (RectangleSources.cellInitial (Geometry.source e) n k)
      (before ++ [last]) = true) {u : Plane} (hu : u ∈ SourceGrid.cell n k) {t : ℝ}
    (ht : t ∈ Icc (QuadraticTangentTrace.elapsed before : ℝ)
      ((QuadraticTangentTrace.elapsed before : ℝ) + last.position.base.position.time))
    (j : Fin 2) (i : Fin 3) :
    flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart u)
      (SectionLegWindow.sourceDirection e j) i ∈ last.tubeBox j i := by
  exact QuadraticTangentTrace.tube_sound _ before [] last hc
    (RectangleSources.cellInitial_represents (Geometry.source e) hn hu j) ht i

end LocalizedEventBounds
end ABCFlow

