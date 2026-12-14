/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EventCellData
import ABCFlow.RectangleCoordinates

/-! Assemble an event-cell enclosure from fixed-time position and full-window
field and original-direction boxes. All conversions to target coordinates
and height errors are explicit rational inclusion checks. -/

set_option autoImplicit false

namespace ABCFlow.EventCellData

open Set SectionLegWindow

def Certificate.BoxValid (c : Certificate) (e : Fin 9) (offset : Fin 3 → ℤ)
    (P F : JetChecker.Box) (U : Fin 2 → JetChecker.Box) : Prop :=
  (∀ i, (RectangleSources.coordinateBox (Geometry.target e) offset P i).Included
    (c.nominalValue i)) ∧
  TrigInterval.magnitude ((P 2).add ((sectionLevelBox (offset 2)).neg)) ≤ c.heightError ∧
  (∀ i, (QuadraticStepCertificate.rowBox
    (RectangleSources.coordinateRow (Geometry.target e) i) F).Included (c.fieldRow i)) ∧
  (F 2).Included c.fieldVertical ∧
  (∀ i j, (QuadraticStepCertificate.rowBox
    (RectangleSources.coordinateRow (Geometry.target e) i) (U j)).Included
      (c.directionRow i j)) ∧
  ∀ j, (U j 2).Included (c.directionVertical j)

instance (c : Certificate) (e : Fin 9) (offset : Fin 3 → ℤ)
    (P F : JetChecker.Box) (U : Fin 2 → JetChecker.Box) :
    Decidable (c.BoxValid e offset P F U) := by
  unfold Certificate.BoxValid
  infer_instance

theorem coordinateRow_target (e : Fin 9) (i : Fin 2) (x : Space) :
    rationalRow (RectangleSources.coordinateRow (Geometry.target e) i) x =
      targetRow e i x :=
  RectangleSources.coordinateRow_apply (Geometry.target e) i x

theorem Certificate.encloses_of_boxes (c : Certificate) {e : Fin 9}
    (B : SectionLegWindow e) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (P F : JetChecker.Box) (U : Fin 2 → JetChecker.Box)
    (hc : c.BoxValid e B.offset P F U)
    (htime : (c.nominalTime : ℝ) ∈ Icc B.window.left B.window.right)
    (hspeed : (c.speed : ℝ) ≤ B.window.speed)
    (hP : ∀ i, coverFlow c.nominalTime ((Geometry.rectangles (Geometry.source e)).chart
      (fun j => (SourceGrid.parameterCenter n k j : ℝ))) i ∈ P i)
    (hFU : ∀ v ∈ SourceGrid.cell n k, ∀ t ∈ Icc B.window.left B.window.right,
      (∀ i, field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart v)) i ∈ F i) ∧
      ∀ j i, flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
        (sourceDirection e j) i ∈ U j i) : c.Encloses B n k := by
  refine ⟨htime, hspeed, ?_, ?_, ?_⟩
  · intro i
    exact RationalInterval.mem_of_included (hc.1 i)
      (RectangleSources.coordinateBox_mem (Geometry.target e) B.offset hP i)
  · rw [B.level_eq]
    have hh := RationalInterval.add_mem (hP 2)
      (RationalInterval.neg_mem (sectionLevel_mem (B.offset 2)))
    have hb := TrigInterval.abs_le_magnitude hh
    have hn : (TrigInterval.magnitude ((P 2).add ((sectionLevelBox (B.offset 2)).neg)) : ℝ) ≤
        (c.heightError : ℝ) := by exact_mod_cast hc.2.1
    simpa only [sub_eq_add_neg] using hb.trans hn
  · intro v hv t ht
    obtain ⟨hF, hU⟩ := hFU v hv t ht
    refine ⟨?_, RationalInterval.mem_of_included hc.2.2.2.1 (hF 2), ?_, ?_⟩
    · intro i
      rw [← coordinateRow_target]
      exact RationalInterval.mem_of_included (hc.2.2.1 i)
        (QuadraticStepCertificate.rowBox_mem _ hF)
    · intro i j
      rw [← coordinateRow_target]
      exact RationalInterval.mem_of_included (hc.2.2.2.2.1 i j)
        (QuadraticStepCertificate.rowBox_mem _ (hU j))
    · intro j
      exact RationalInterval.mem_of_included (hc.2.2.2.2.2 j) (hU j 2)

end ABCFlow.EventCellData
