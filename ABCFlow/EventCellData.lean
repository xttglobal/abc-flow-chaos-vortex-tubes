/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventImage
import ABCFlow.EventCenter

/-!
Assemble cell image certificates from fixed-time position, field and
variational enclosures. The numerical enclosure premises quantify over
the full closed source cell and the whole crossing-time interval; none
assumes an event-map value or derivative enclosure.
-/

set_option autoImplicit false

namespace ABCFlow.EventCellData

open Set
open SectionLegWindow

structure Certificate where
  nominalTime : ℚ
  nominalValue : Fin 2 → RationalInterval
  heightError : ℚ
  speed : ℚ
  fieldRow : Fin 2 → RationalInterval
  fieldVertical : RationalInterval
  directionRow : Fin 2 → Fin 2 → RationalInterval
  directionVertical : Fin 2 → RationalInterval
  result : EventImage.Certificate

def Certificate.Valid (c : Certificate) (n : Fin 2 → ℕ) : Prop :=
  0 < c.speed ∧ 0 < c.fieldVertical.lo ∧
  (∀ i, ((c.nominalValue i).add ((c.fieldRow i).mul
    ((RationalInterval.point 0).pad (c.heightError / c.speed)))).Included (c.result.centerValue i)) ∧
  (∀ i j, (EventInterval.correctedRow (c.directionRow i j) (c.directionVertical j)
    (c.fieldRow i) c.fieldVertical).Included (c.result.derivative i j)) ∧ c.result.Valid n

instance (c : Certificate) (n : Fin 2 → ℕ) : Decidable (c.Valid n) := by
  unfold Certificate.Valid EventImage.Certificate.Valid
  infer_instance

def Certificate.check (c : Certificate) (n : Fin 2 → ℕ) : Bool := decide (c.Valid n)

def Certificate.Encloses (c : Certificate) {e : Fin 9} (B : SectionLegWindow e)
    (n : Fin 2 → ℕ) (k : SourceGrid.Index n) : Prop :=
  (c.nominalTime : ℝ) ∈ Icc B.window.left B.window.right ∧
  (c.speed : ℝ) ≤ B.window.speed ∧
  (∀ i, (Geometry.rectangles (Geometry.target e)).coordinates
    (coverFlow c.nominalTime ((Geometry.rectangles (Geometry.source e)).chart
      (fun j => (SourceGrid.parameterCenter n k j : ℝ))) - deck B.offset) i ∈ c.nominalValue i) ∧
  (|coverFlow c.nominalTime ((Geometry.rectangles (Geometry.source e)).chart
    (fun j => (SourceGrid.parameterCenter n k j : ℝ))) 2 - B.window.level| ≤ (c.heightError : ℝ)) ∧
  ∀ v ∈ SourceGrid.cell n k, ∀ t ∈ Icc B.window.left B.window.right,
    (∀ i, targetRow e i
      (field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart v))) ∈ c.fieldRow i) ∧
    (field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart v)) 2 ∈ c.fieldVertical) ∧
    (∀ i j, targetRow e i (flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
      (sourceDirection e j)) ∈ c.directionRow i j) ∧
    (∀ j, flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
      (sourceDirection e j) 2 ∈ c.directionVertical j)

theorem Certificate.result_check (c : Certificate) {n : Fin 2 → ℕ} (hc : c.check n = true) :
    c.result.check n = true := by
  have hv : c.Valid n := of_decide_eq_true hc
  exact decide_eq_true hv.2.2.2.2

theorem Certificate.result_encloses (c : Certificate) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (hc : c.check n = true) {e : Fin 9} (B : SectionLegWindow e) (k : SourceGrid.Index n)
    (hE : c.Encloses B n k) : c.result.Encloses B n k := by
  have hv : c.Valid n := of_decide_eq_true hc
  let center : HSet.square := ⟨fun j => (SourceGrid.parameterCenter n k j : ℝ),
    SourceGrid.cell_subset_square hn k (SourceGrid.center_mem_cell k)⟩
  constructor
  · intro i
    have hcenter := B.rawMap_mem_of_height_error center i hE.1 (hE.2.2.1 i)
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
    rw [show B.mapDerivative u (HSet.coordinateDirection j) i =
      targetRow e i (eventPointDerivative (B.time u')
        ((Geometry.rectangles (Geometry.source e)).chart u) (sourceDirection e j)) from
      B.mapDerivative_coordinate u' i j]
    exact RationalInterval.mem_of_included (hv.2.2.2.1 i j)
      (EventInterval.correctedRow_mem (targetRow e i) hv.2.1 (B.time u') _
        (sourceDirection e j) (ht.2.2.1 i j) (ht.2.2.2 j) (ht.1 i) ht.2.1)

theorem Certificate.image_mem (c : Certificate) {n : Fin 2 → ℕ} (hn : ∀ j, 0 < n j)
    (hc : c.check n = true) {e : Fin 9} (B : SectionLegWindow e) (k : SourceGrid.Index n)
    (hE : c.Encloses B n k) {v : Plane} (hv : v ∈ SourceGrid.cell n k) (i : Fin 2) :
    B.map v i ∈ c.result.image i :=
  c.result.sound hn (c.result_check hc) B k (c.result_encloses hn hc B k hE) hv i

end ABCFlow.EventCellData

namespace ABCFlow

theorem fullShiftClaim_of_fixed_time_cell_certificates (B : ∀ e, SectionLegWindow e)
    (n : Fin 9 → Fin 2 → ℕ) (hn : ∀ e j, 0 < n e j)
    (c : ∀ e, SourceGrid.Index (n e) → EventCellData.Certificate)
    (hcheck : ∀ e k, (c e k).check (n e) = true)
    (hE : ∀ e k, (c e k).Encloses (B e) (n e) k)
    (hcover : ∀ e, EventImage.coveringCheck e (n e) (fun k => (c e k).result) = true) :
    FullShiftClaim := by
  apply fullShiftClaim_of_cell_certificates B n hn (fun e k => (c e k).result)
  · exact fun e k => (c e k).result_check (hcheck e k)
  · exact fun e k => (c e k).result_encloses (hn e) (hcheck e k) (B e) k (hE e k)
  · exact hcover

end ABCFlow
