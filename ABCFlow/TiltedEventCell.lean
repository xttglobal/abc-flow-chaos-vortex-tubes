/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventCellData
import ABCFlow.TiltedEventCenter

/-! Event-cell certificates in coordinates adjusted by a multiple of
the height error. Their conclusions are bounds on the original, unchanged
section map and its original source-coordinate derivatives. -/

set_option autoImplicit false

namespace ABCFlow.TiltedEventCell

open Set SectionLegWindow

structure Certificate where
  data : EventCellData.Certificate
  tilt : Fin 2 → ℚ

def Certificate.Encloses (c : Certificate) {e : Fin 9} (B : SectionLegWindow e)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : Prop :=
  (c.data.nominalTime : ℝ) ∈ Icc B.window.left B.window.right ∧
  (c.data.speed : ℝ) ≤ B.window.speed ∧
  (∀ i, (Geometry.rectangles (Geometry.target e)).coordinates
    (coverFlow c.data.nominalTime ((Geometry.rectangles (Geometry.source e)).chart
      (fun j => (SourceGrid.parameterCenter n k j : ℝ))) - deck B.offset) i -
    (c.tilt i : ℝ) * (coverFlow c.data.nominalTime ((Geometry.rectangles (Geometry.source e)).chart
      (fun j => (SourceGrid.parameterCenter n k j : ℝ))) 2 - B.window.level) ∈ c.data.nominalValue i) ∧
  (|coverFlow c.data.nominalTime ((Geometry.rectangles (Geometry.source e)).chart
    (fun j => (SourceGrid.parameterCenter n k j : ℝ))) 2 - B.window.level| ≤ (c.data.heightError : ℝ)) ∧
  ∀ v ∈ SourceGrid.cell n k, ∀ t ∈ Icc B.window.left B.window.right,
    (∀ i, tiltedRow e i (c.tilt i)
      (field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart v))) ∈ c.data.fieldRow i) ∧
    (field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart v)) 2 ∈ c.data.fieldVertical) ∧
    (∀ i j, tiltedRow e i (c.tilt i) (flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
      (sourceDirection e j)) ∈ c.data.directionRow i j) ∧
    (∀ j, flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
      (sourceDirection e j) 2 ∈ c.data.directionVertical j)

theorem Certificate.result_encloses (c : Certificate) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (hc : c.data.check n = true) {e : Fin 9} (B : SectionLegWindow e) (k : SourceGrid.Index n)
    (hE : c.Encloses B n k) : c.data.result.Encloses B n k := by
  have hv : c.data.Valid n := of_decide_eq_true hc
  let center : HSet.square := ⟨fun j => (SourceGrid.parameterCenter n k j : ℝ),
    SourceGrid.cell_subset_square hn k (SourceGrid.center_mem_cell k)⟩
  constructor
  · intro i
    have hcenter := B.rawMap_mem_of_tilted_height_error center i (c.tilt i) hE.1 (hE.2.2.1 i)
      (fun t ht => (hE.2.2.2.2 center (SourceGrid.center_mem_cell k) t ht).1 i)
      hE.2.2.2.1 hv.1 hE.2.1
    have hmem := RationalInterval.mem_of_included (hv.2.2.1 i) hcenter
    rw [show B.map (fun j => (SourceGrid.parameterCenter n k j : ℝ)) = B.rawMap center from
      B.map_on_square center]
    exact hmem
  · intro u hu i j
    let u' : HSet.square := ⟨u, SourceGrid.cell_subset_square hn k hu⟩
    have htime := B.window.hitTime_mem (B.input u')
    have ht := hE.2.2.2.2 u hu (B.time u') htime
    have hF : field (coverFlow (B.time u') ((Geometry.rectangles (Geometry.source e)).chart u)) 2 ≠ 0 := by
      have hl : (0 : ℝ) < c.data.fieldVertical.lo := by exact_mod_cast hv.2.1
      exact ne_of_gt (hl.trans_le ht.2.1.1)
    rw [show B.mapDerivative u (HSet.coordinateDirection j) i =
      targetRow e i (eventPointDerivative (B.time u')
        ((Geometry.rectangles (Geometry.source e)).chart u) (sourceDirection e j)) from
      B.mapDerivative_coordinate u' i j,
      ← tiltedRow_eventPointDerivative e i (c.tilt i) (B.time u') _ (sourceDirection e j) hF]
    exact RationalInterval.mem_of_included (hv.2.2.2.1 i j)
      (EventInterval.correctedRow_mem (tiltedRow e i (c.tilt i)) hv.2.1 (B.time u') _
        (sourceDirection e j) (ht.2.2.1 i j) (ht.2.2.2 j) (ht.1 i) ht.2.1)

theorem coveringBounds {e : Fin 9} (B : SectionLegWindow e)
    {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j) (c : SourceGrid.Index n → Certificate)
    (hcheck : ∀ k, (c k).data.check n = true) (hE : ∀ k, (c k).Encloses B n k)
    (hcover : EventImage.coveringCheck e n (fun k => (c k).data.result) = true) : B.CoveringBounds :=
  EventImage.coveringBounds B hn (fun k => (c k).data.result)
    (fun k => (c k).data.result_check (hcheck k))
    (fun k => (c k).result_encloses hn (hcheck k) B k (hE k)) hcover

end ABCFlow.TiltedEventCell
