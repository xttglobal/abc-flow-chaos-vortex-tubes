/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CorrelatedSectionField
import EventPositionBox
import ABCFlow.M0EventCovering
import ABCFlow.RectangleTiltedCoordinates
import ABCFlow.ConeSecants

/-! Whole-source actual event enclosures for M0.  Only the installed
integration theorem is used.  Neither a new trajectory nor a numerical
enclosure hypothesis is assumed.  Cone admissibility is a separate claim. -/

set_option autoImplicit false
namespace ABCFlow.M0CorrelatedEventBounds
open Set M0EventSource

noncomputable abbrev B : SectionLegWindow 5 := M0QuadraticWindow.legWindow

def timeOffset : RationalInterval := ⟨0, right - left⟩

def position (tilt : Fin 3 → ℚ) (i : Fin 3) : RationalInterval :=
  if i = 2 then sectionLevelBox 1 else
    ((TightNominalBox.fullRowBox state (EventPositionBox.row i (tilt i))).add
      ((QuadraticStepCertificate.rowBox (EventPositionBox.row i (tilt i)) fieldBox).mul
        timeOffset)).add ((RationalInterval.point (tilt i)).mul (sectionLevelBox 1))

theorem hit_time (u : HSet.square) : B.time u ∈ Icc (left : ℝ) (right : ℝ) :=
  B.window.hitTime_mem (B.input u)

theorem hit_height (u : HSet.square) : B.point u 2 = sectionLevel 1 :=
  (B.window.hitPoint_level (B.input u)).trans B.level_eq

theorem position_mem (tilt : Fin 3 → ℚ) (u : HSet.square) (i : Fin 3) :
    B.point u i ∈ position tilt i := by
  have hz := hit_height u
  by_cases hi : i = 2
  · subst i
    simpa [position, hz] using sectionLevel_mem 1
  let x := (Geometry.rectangles 4).chart u
  let L := rationalRow (EventPositionBox.row i (tilt i))
  have ht := hit_time u
  have hleft : (left : ℝ) ∈ Icc (left : ℝ) (right : ℝ) :=
    ⟨le_rfl, ht.1.trans ht.2⟩
  have hV : B.time u - (left : ℝ) ∈ timeOffset := by
    change ((0 : ℚ) : ℝ) ≤ B.time u - (left : ℝ) ∧
      B.time u - (left : ℝ) ≤ ((right - left : ℚ) : ℝ)
    push_cast
    constructor <;> linarith [ht.1, ht.2]
  have hf (t : ℝ) : HasDerivAt (fun s => L (coverFlow s x))
      (L (field (coverFlow t x))) t :=
    L.hasFDerivAt.comp_hasDerivAt t (coverFlow_hasDerivAt x t)
  have hC : L (coverFlow (left : ℝ) x) ∈
      TightNominalBox.fullRowBox state (EventPositionBox.row i (tilt i)) :=
    TightNominalBox.fullRowBox_mem (M0EventCovering.source_encloses u.property) _
  have hF (t : ℝ) (ht' : t ∈ Icc (left : ℝ) (right : ℝ)) :
      L (field (coverFlow t x)) ∈
        QuadraticStepCertificate.rowBox (EventPositionBox.row i (tilt i)) fieldBox :=
    QuadraticStepCertificate.rowBox_mem _
      (M0EventCovering.field_tangent u.property ht').1
  have hmean := RationalInterval.scalar_meanValue_mem (convex_Icc _ _)
    (fun t _ => (hf t).hasDerivWithinAt) hleft ht hC hF hV
  have hsum := RationalInterval.add_mem hmean
    (RationalInterval.mul_mem (RationalInterval.mem_point (tilt i)) (sectionLevel_mem 1))
  have he : L (coverFlow (B.time u) x) + (tilt i : ℝ) * sectionLevel 1 = B.point u i := by
    change rationalRow (EventPositionBox.row i (tilt i)) (B.point u) + _ = _
    rw [EventPositionBox.row_apply, hz]
    ring
  rw [he] at hsum
  simpa only [position, if_neg hi] using hsum

def projectedField (n : ℕ) (tilt : Fin 3 → ℚ) (q : RationalVector) : RationalInterval :=
  CorrelatedSectionField.row n q (position tilt)

theorem projectedField_mem (n : ℕ) (tilt : Fin 3 → ℚ) (q : RationalVector)
    (u : HSet.square) : rationalRow q (field (B.point u)) ∈ projectedField n tilt q :=
  CorrelatedSectionField.row_mem n q (hit_height u) (position_mem tilt u)

def derivativeEntry (n : ℕ) (positionTilt : Fin 3 → ℚ) (rowTilt : Fin 2 → ℚ)
    (i j : Fin 2) : RationalInterval :=
  let q := RectangleSources.tiltedCoordinateRow 5 i (rowTilt i)
  EventInterval.correctedRow (QuadraticStepCertificate.rowBox q (tangentTube j))
    (tangentTube j 2) (projectedField n positionTilt q) (fieldBox 2)

theorem derivativeEntry_mem (n : ℕ) (positionTilt : Fin 3 → ℚ)
    (rowTilt : Fin 2 → ℚ) (u : HSet.square) (i j : Fin 2) :
    B.mapDerivative u (HSet.coordinateDirection j) i ∈
      derivativeEntry n positionTilt rowTilt i j := by
  have hpos : 0 < (fieldBox 2).lo := by decide +kernel
  have hFU := M0EventCovering.field_tangent u.property (hit_time u)
  have hF : ∀ k, field (B.point u) k ∈ fieldBox k := hFU.1
  have hne : field (coverFlow (B.time u)
      ((Geometry.rectangles (Geometry.source 5)).chart u)) 2 ≠ 0 := by
    have hp : (0 : ℝ) < (fieldBox 2).lo := by exact_mod_cast hpos
    exact (hp.trans_le (hF 2).1).ne'
  rw [B.mapDerivative_coordinate u i j,
    ← SectionLegWindow.tiltedRow_eventPointDerivative 5 i (rowTilt i) (B.time u) _
      (SectionLegWindow.sourceDirection 5 j) hne]
  apply EventInterval.correctedRow_mem (SectionLegWindow.tiltedRow 5 i (rowTilt i)) hpos
  · rw [← RectangleSources.tiltedCoordinateRow_target]
    exact QuadraticStepCertificate.rowBox_mem _ (hFU.2 j)
  · exact hFU.2 j 2
  · rw [← RectangleSources.tiltedCoordinateRow_target]
    exact projectedField_mem n positionTilt _ u
  · exact hF 2

def derivativeBox (n : ℕ) (positionTilt : Fin 3 → ℚ) (rowTilt : Fin 2 → ℚ) :
    ConeHullCertificate.Box :=
  ⟨derivativeEntry n positionTilt rowTilt 0 0, derivativeEntry n positionTilt rowTilt 0 1,
    derivativeEntry n positionTilt rowTilt 1 0, derivativeEntry n positionTilt rowTilt 1 1⟩

theorem actual_derivative_encloses (n : ℕ) (positionTilt : Fin 3 → ℚ)
    (rowTilt : Fin 2 → ℚ) :
    ConeSecants.Encloses B.mapDerivative HSet.square
      (derivativeBox n positionTilt rowTilt) := by
  intro u hu
  exact ⟨derivativeEntry_mem n positionTilt rowTilt ⟨u, hu⟩ 0 0,
    derivativeEntry_mem n positionTilt rowTilt ⟨u, hu⟩ 0 1,
    derivativeEntry_mem n positionTilt rowTilt ⟨u, hu⟩ 1 0,
    derivativeEntry_mem n positionTilt rowTilt ⟨u, hu⟩ 1 1⟩

end ABCFlow.M0CorrelatedEventBounds
