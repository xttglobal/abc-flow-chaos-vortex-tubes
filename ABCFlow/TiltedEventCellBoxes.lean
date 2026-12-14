/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RectangleTiltedCoordinates
import ABCFlow.TiltedEventCell

/-! Assemble a tilted event-cell enclosure from a fixed-time position box and
whole-window field and original-direction boxes. This is the tilted analogue of
`EventCellData.Certificate.encloses_of_boxes`: every conversion to target
coordinates, the height-error bound and every row transformation are explicit
rational inclusion checks on the same actual flow data. -/

set_option autoImplicit false

namespace ABCFlow.RectangleSources

def tiltedCoordinateBox (r : Fin 8) (i : Fin 2) (k : Fin 3 → ℤ) (a : ℚ) (B : JetChecker.Box) :
    RationalInterval :=
  (QuadraticStepCertificate.rowBox (tiltedCoordinateRow r i a) B).add (tiltedConstantBox r i k a)

theorem tiltedCoordinateBox_mem (r : Fin 8) (i : Fin 2) (k : Fin 3 → ℤ) (a : ℚ)
    {B : JetChecker.Box} {x : Space} (hx : ∀ j, x j ∈ B j) :
    (Geometry.rectangles r).coordinates (x - deck k) i - (a : ℝ) * (x 2 - sectionLevel (k 2)) ∈
      tiltedCoordinateBox r i k a B :=
  tiltedCoordinate_mem r i k a (QuadraticStepCertificate.rowBox_mem _ hx)

end ABCFlow.RectangleSources

namespace ABCFlow.TiltedEventCell

open Set SectionLegWindow

def Certificate.BoxValid (c : Certificate) (e : Fin 9) (offset : Fin 3 → ℤ)
    (P F : JetChecker.Box) (U : Fin 2 → JetChecker.Box) : Prop :=
  (∀ i, (RectangleSources.tiltedCoordinateBox (Geometry.target e) i offset (c.tilt i) P).Included
    (c.data.nominalValue i)) ∧
  TrigInterval.magnitude ((P 2).add ((sectionLevelBox (offset 2)).neg)) ≤ c.data.heightError ∧
  (∀ i, (QuadraticStepCertificate.rowBox
    (RectangleSources.tiltedCoordinateRow (Geometry.target e) i (c.tilt i)) F).Included
      (c.data.fieldRow i)) ∧
  (F 2).Included c.data.fieldVertical ∧
  (∀ i j, (QuadraticStepCertificate.rowBox
    (RectangleSources.tiltedCoordinateRow (Geometry.target e) i (c.tilt i)) (U j)).Included
      (c.data.directionRow i j)) ∧
  ∀ j, (U j 2).Included (c.data.directionVertical j)

instance (c : Certificate) (e : Fin 9) (offset : Fin 3 → ℤ)
    (P F : JetChecker.Box) (U : Fin 2 → JetChecker.Box) :
    Decidable (c.BoxValid e offset P F U) := by
  unfold Certificate.BoxValid
  infer_instance

theorem Certificate.encloses_of_boxes (c : Certificate) {e : Fin 9}
    (B : SectionLegWindow e) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (P F : JetChecker.Box) (U : Fin 2 → JetChecker.Box)
    (hc : c.BoxValid e B.offset P F U)
    (htime : (c.data.nominalTime : ℝ) ∈ Icc B.window.left B.window.right)
    (hspeed : (c.data.speed : ℝ) ≤ B.window.speed)
    (hP : ∀ i, coverFlow c.data.nominalTime ((Geometry.rectangles (Geometry.source e)).chart
      (fun j => (SourceGrid.parameterCenter n k j : ℝ))) i ∈ P i)
    (hFU : ∀ v ∈ SourceGrid.cell n k, ∀ t ∈ Icc B.window.left B.window.right,
      (∀ i, field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart v)) i ∈ F i) ∧
      ∀ j i, flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
        (sourceDirection e j) i ∈ U j i) : c.Encloses B n k := by
  have hlevel : B.window.level = sectionLevel (B.offset 2) := B.level_eq
  refine ⟨htime, hspeed, ?_, ?_, ?_⟩
  · intro i
    rw [hlevel]
    exact RationalInterval.mem_of_included (hc.1 i)
      (RectangleSources.tiltedCoordinateBox_mem (Geometry.target e) i B.offset (c.tilt i) hP)
  · rw [hlevel]
    have hh := RationalInterval.add_mem (hP 2)
      (RationalInterval.neg_mem (sectionLevel_mem (B.offset 2)))
    have hb := TrigInterval.abs_le_magnitude hh
    have hn : (TrigInterval.magnitude ((P 2).add ((sectionLevelBox (B.offset 2)).neg)) : ℝ) ≤
        (c.data.heightError : ℝ) := by exact_mod_cast hc.2.1
    simpa only [sub_eq_add_neg] using hb.trans hn
  · intro v hv t ht
    obtain ⟨hF, hU⟩ := hFU v hv t ht
    refine ⟨?_, RationalInterval.mem_of_included hc.2.2.2.1 (hF 2), ?_, ?_⟩
    · intro i
      rw [← RectangleSources.tiltedCoordinateRow_target]
      exact RationalInterval.mem_of_included (hc.2.2.1 i)
        (QuadraticStepCertificate.rowBox_mem _ hF)
    · intro i j
      rw [← RectangleSources.tiltedCoordinateRow_target]
      exact RationalInterval.mem_of_included (hc.2.2.2.2.1 i j)
        (QuadraticStepCertificate.rowBox_mem _ (hU j))
    · intro j
      exact RationalInterval.mem_of_included (hc.2.2.2.2.2 j) (hU j 2)

end ABCFlow.TiltedEventCell

namespace ABCFlow.RectangleSources

/-- The exact vertical coordinate as a rational row. -/
def heightRow : RationalVector := ![0, 0, 1]

theorem heightRow_apply (x : Space) : rationalRow heightRow x = x 2 := by
  simp [rationalRow_apply, heightRow, Fin.sum_univ_succ]

end ABCFlow.RectangleSources

namespace ABCFlow.TiltedEventCell

open Set SectionLegWindow

/-- The same enclosure obligations, with the fixed-time position supplied by an
affine point sample that retains its remainder frame. -/
def Certificate.AffineBoxValid (c : Certificate) (e : Fin 9) (offset : Fin 3 → ℤ)
    (D : Doubleton 0) (F : JetChecker.Box) (U : Fin 2 → JetChecker.Box) : Prop :=
  (∀ i, ((D.emptyRowBox
      (RectangleSources.tiltedCoordinateRow (Geometry.target e) i (c.tilt i))).add
    (RectangleSources.tiltedConstantBox (Geometry.target e) i offset (c.tilt i))).Included
      (c.data.nominalValue i)) ∧
  TrigInterval.magnitude ((D.emptyRowBox RectangleSources.heightRow).add
    ((sectionLevelBox (offset 2)).neg)) ≤ c.data.heightError ∧
  (∀ i, (QuadraticStepCertificate.rowBox
    (RectangleSources.tiltedCoordinateRow (Geometry.target e) i (c.tilt i)) F).Included
      (c.data.fieldRow i)) ∧
  (F 2).Included c.data.fieldVertical ∧
  (∀ i j, (QuadraticStepCertificate.rowBox
    (RectangleSources.tiltedCoordinateRow (Geometry.target e) i (c.tilt i)) (U j)).Included
      (c.data.directionRow i j)) ∧
  ∀ j, (U j 2).Included (c.data.directionVertical j)

instance (c : Certificate) (e : Fin 9) (offset : Fin 3 → ℤ)
    (D : Doubleton 0) (F : JetChecker.Box) (U : Fin 2 → JetChecker.Box) :
    Decidable (c.AffineBoxValid e offset D F U) := by
  unfold Certificate.AffineBoxValid
  infer_instance

theorem Certificate.encloses_of_affine (c : Certificate) {e : Fin 9}
    (B : SectionLegWindow e) (n : Fin 2 → ℕ) (k : SourceGrid.Index n)
    (D : Doubleton 0) (F : JetChecker.Box) (U : Fin 2 → JetChecker.Box)
    (hc : c.AffineBoxValid e B.offset D F U)
    (htime : (c.data.nominalTime : ℝ) ∈ Icc B.window.left B.window.right)
    (hspeed : (c.data.speed : ℝ) ≤ B.window.speed)
    (hD : D.MemAt Fin.elim0 (coverFlow c.data.nominalTime
      ((Geometry.rectangles (Geometry.source e)).chart
        (fun j => (SourceGrid.parameterCenter n k j : ℝ)))))
    (hFU : ∀ v ∈ SourceGrid.cell n k, ∀ t ∈ Icc B.window.left B.window.right,
      (∀ i, field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart v)) i ∈ F i) ∧
      ∀ j i, flowDerivative t ((Geometry.rectangles (Geometry.source e)).chart v)
        (sourceDirection e j) i ∈ U j i) : c.Encloses B n k := by
  have hlevel : B.window.level = sectionLevel (B.offset 2) := B.level_eq
  refine ⟨htime, hspeed, ?_, ?_, ?_⟩
  · intro i
    rw [hlevel]
    exact RationalInterval.mem_of_included (hc.1 i)
      (RectangleSources.tiltedAffineBox_mem (Geometry.target e) i B.offset (c.tilt i) hD)
  · rw [hlevel]
    have hz : coverFlow c.data.nominalTime ((Geometry.rectangles (Geometry.source e)).chart
        (fun j => (SourceGrid.parameterCenter n k j : ℝ))) 2 ∈
        D.emptyRowBox RectangleSources.heightRow := by
      simpa only [RectangleSources.heightRow_apply] using
        Doubleton.emptyRowBox_mem hD RectangleSources.heightRow
    have hh := RationalInterval.add_mem hz
      (RationalInterval.neg_mem (sectionLevel_mem (B.offset 2)))
    have hb := TrigInterval.abs_le_magnitude hh
    have hn : (TrigInterval.magnitude ((D.emptyRowBox RectangleSources.heightRow).add
        ((sectionLevelBox (B.offset 2)).neg)) : ℝ) ≤ (c.data.heightError : ℝ) := by
      exact_mod_cast hc.2.1
    simpa only [sub_eq_add_neg] using hb.trans hn
  · intro v hv t ht
    obtain ⟨hF, hU⟩ := hFU v hv t ht
    refine ⟨?_, RationalInterval.mem_of_included hc.2.2.2.1 (hF 2), ?_, ?_⟩
    · intro i
      rw [← RectangleSources.tiltedCoordinateRow_target]
      exact RationalInterval.mem_of_included (hc.2.2.1 i)
        (QuadraticStepCertificate.rowBox_mem _ hF)
    · intro i j
      rw [← RectangleSources.tiltedCoordinateRow_target]
      exact RationalInterval.mem_of_included (hc.2.2.2.2.1 i j)
        (QuadraticStepCertificate.rowBox_mem _ (hU j))
    · intro j
      exact RationalInterval.mem_of_included (hc.2.2.2.2.2 j) (hU j 2)

end ABCFlow.TiltedEventCell
