/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RectangleSources
import ABCFlow.QuadraticEvaluation
import ABCFlow.HSetCoordinateDerivative

/-! Exact rational target rows for every frozen rectangle. -/

set_option autoImplicit false

namespace ABCFlow.RectangleSources

def determinant (r : Fin 8) : ℚ :=
  (affine r).frame 0 0 * (affine r).frame 1 1 -
    (affine r).frame 0 1 * (affine r).frame 1 0

def coordinateRow (r : Fin 8) (i : Fin 2) : RationalVector :=
  if i = 0 then ![(affine r).frame 1 1 / determinant r, -(affine r).frame 1 0 / determinant r, 0]
  else ![-(affine r).frame 0 1 / determinant r, (affine r).frame 0 0 / determinant r, 0]

set_option maxHeartbeats 4000000 in
theorem coordinateRow_apply (r : Fin 8) (i : Fin 2) (x : Space) :
    rationalRow (coordinateRow r i) x = (Geometry.rectangles r).coordinatesDerivative x i := by
  rw [HSet.coordinatesDerivative_apply]
  fin_cases r <;> fin_cases i <;>
    norm_num [coordinateRow, determinant, rationalRow_apply, affine,
      affine0, affine1, affine2, affine3, affine4, affine5, affine6, affine7,
      Geometry.rectangles, HSet.determinant, Fin.sum_univ_succ] <;> ring

set_option maxHeartbeats 4000000 in
theorem coordinates_center (r : Fin 8) :
    (Geometry.rectangles r).coordinates (rationalVector (affine r).center) = 0 := by
  ext i
  fin_cases r <;> fin_cases i <;>
    norm_num [HSet.coordinates, Geometry.rectangles, HSet.determinant, rationalVector, affine,
      affine0, affine1, affine2, affine3, affine4, affine5, affine6, affine7]

theorem coordinates_eq_row (r : Fin 8) (i : Fin 2) (x : Space) :
    (Geometry.rectangles r).coordinates x i =
      rationalRow (coordinateRow r i) x -
        (QuadraticDoubleton.rowValue (coordinateRow r i) (affine r).center : ℝ) := by
  have hh := congrFun ((Geometry.rectangles r).coordinates_sub x (rationalVector (affine r).center)) i
  rw [coordinates_center, sub_zero, map_sub] at hh
  simpa only [Pi.sub_apply, coordinateRow_apply, QuadraticDoubleton.rowValue_cast] using hh

def deckRow (r : Fin 8) (i : Fin 2) (k : Fin 3 → ℤ) : ℚ :=
  2 * ∑ j, coordinateRow r i j * (k j : ℚ)

theorem deckRow_cast (r : Fin 8) (i : Fin 2) (k : Fin 3 → ℤ) :
    rationalRow (coordinateRow r i) (deck k) = (deckRow r i k : ℝ) * Real.pi := by
  simp [rationalRow_apply, deck, deckRow, Finset.mul_sum, mul_assoc, mul_left_comm, mul_comm]

def coordinateBox (r : Fin 8) (k : Fin 3 → ℤ) (B : JetChecker.Box) (i : Fin 2) : RationalInterval :=
  ((QuadraticStepCertificate.rowBox (coordinateRow r i) B).add
    (RationalInterval.point (-QuadraticDoubleton.rowValue (coordinateRow r i) (affine r).center))).add
    ((RationalInterval.point (-deckRow r i k)).mul TrigInterval.piBounds)

theorem coordinateBox_mem (r : Fin 8) (k : Fin 3 → ℤ) {B : JetChecker.Box}
    {x : Space} (hx : ∀ j, x j ∈ B j) (i : Fin 2) :
    (Geometry.rectangles r).coordinates (x - deck k) i ∈ coordinateBox r k B i := by
  rw [coordinates_eq_row, map_sub, deckRow_cast]
  have hh := RationalInterval.add_mem
    (RationalInterval.add_mem (QuadraticStepCertificate.rowBox_mem (coordinateRow r i) hx)
      (RationalInterval.mem_point (-QuadraticDoubleton.rowValue (coordinateRow r i) (affine r).center)))
    (RationalInterval.mul_mem (RationalInterval.mem_point (-deckRow r i k)) TrigInterval.pi_mem)
  convert! hh using 1
  simp only [Rat.cast_neg]
  ring

end ABCFlow.RectangleSources
