/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RectangleCoordinates
import ABCFlow.TiltedEventCenter
import ABCFlow.QuadraticPointDoubleton

/-! Rational target rows with a vertical correction, applied before
boxing a retained quadratic model or an affine point sample. -/

set_option autoImplicit false

namespace ABCFlow.RectangleSources

def tiltedCoordinateRow (r : Fin 8) (i : Fin 2) (a : ℚ) : RationalVector :=
  fun j => coordinateRow r i j - if j = 2 then a else 0

theorem tiltedCoordinateRow_apply (r : Fin 8) (i : Fin 2) (a : ℚ) (x : Space) :
    rationalRow (tiltedCoordinateRow r i a) x = rationalRow (coordinateRow r i) x - (a : ℝ) * x 2 := by
  simp [tiltedCoordinateRow, rationalRow_apply, Fin.sum_univ_succ]
  ring

theorem tiltedCoordinateRow_target (e : Fin 9) (i : Fin 2) (a : ℚ) (x : Space) :
    rationalRow (tiltedCoordinateRow (Geometry.target e) i a) x =
      SectionLegWindow.tiltedRow e i a x := by
  rw [tiltedCoordinateRow_apply, coordinateRow_apply, SectionLegWindow.tiltedRow_apply]
  rfl

def tiltedConstantBox (r : Fin 8) (i : Fin 2) (k : Fin 3 → ℤ) (a : ℚ) : RationalInterval :=
  (RationalInterval.point (-QuadraticDoubleton.rowValue (coordinateRow r i) (affine r).center)).add
    ((RationalInterval.point (a * (2 * (k 2 : ℚ) + 1) - deckRow r i k)).mul TrigInterval.piBounds)

theorem tiltedCoordinate_mem (r : Fin 8) (i : Fin 2) (k : Fin 3 → ℤ) (a : ℚ)
    {I : RationalInterval} {x : Space} (hx : rationalRow (tiltedCoordinateRow r i a) x ∈ I) :
    (Geometry.rectangles r).coordinates (x - deck k) i -
      (a : ℝ) * (x 2 - sectionLevel (k 2)) ∈ I.add (tiltedConstantBox r i k a) := by
  have hh := RationalInterval.add_mem hx
    (RationalInterval.add_mem
      (RationalInterval.mem_point (-QuadraticDoubleton.rowValue (coordinateRow r i) (affine r).center))
      (RationalInterval.mul_mem (RationalInterval.mem_point (a * (2 * (k 2 : ℚ) + 1) - deckRow r i k))
        TrigInterval.pi_mem))
  rw [coordinates_eq_row, map_sub, deckRow_cast]
  convert! hh using 1
  rw [tiltedCoordinateRow_apply]
  push_cast
  unfold sectionLevel
  ring

theorem tiltedPointBox_mem (r : Fin 8) (i : Fin 2) (k : Fin 3 → ℤ) (a : ℚ)
    {D : QuadraticDoubleton} {ξ : Fin 2 → ℚ} {x : Space}
    (hx : D.MemAt (fun j => (ξ j : ℝ)) x) :
    (Geometry.rectangles r).coordinates (x - deck k) i - (a : ℝ) * (x 2 - sectionLevel (k 2)) ∈
      (D.pointRowBox ξ (tiltedCoordinateRow r i a)).add (tiltedConstantBox r i k a) :=
  tiltedCoordinate_mem r i k a (QuadraticDoubleton.pointRowBox_mem hx _)

theorem tiltedAffineBox_mem (r : Fin 8) (i : Fin 2) (k : Fin 3 → ℤ) (a : ℚ)
    {D : Doubleton 0} {x : Space} (hx : D.MemAt Fin.elim0 x) :
    (Geometry.rectangles r).coordinates (x - deck k) i - (a : ℝ) * (x 2 - sectionLevel (k 2)) ∈
      (D.emptyRowBox (tiltedCoordinateRow r i a)).add (tiltedConstantBox r i k a) :=
  tiltedCoordinate_mem r i k a (Doubleton.emptyRowBox_mem hx _)

end ABCFlow.RectangleSources
