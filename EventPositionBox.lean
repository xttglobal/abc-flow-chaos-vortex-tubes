/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import TightNominalBox
import ABCFlow.IntervalMeanValue

/-! Correlated nominal-position bounds at the actual section hit.
The field used for the time correction is bounded over the FULL window.
The resulting position box is used only at the event, never over a time tube. -/

set_option autoImplicit false
namespace ABCFlow.EventPositionBox
open Set LocalizedEventBounds QuadraticStepCertificate

def tilt (c : CellBounds) (i : Fin 3) : ℚ :=
  ((c.fullField.fieldBox i).lo + (c.fullField.fieldBox i).hi) /
    ((c.fullField.fieldBox 2).lo + (c.fullField.fieldBox 2).hi)

def row (i : Fin 3) (a : ℚ) : RationalVector :=
  fun k => (if k = i then 1 else 0) - a * (if k = 2 then 1 else 0)

theorem row_apply (i : Fin 3) (a : ℚ) (x : Space) :
    rationalRow (row i a) x = x i - (a : ℝ) * x 2 := by
  fin_cases i <;> simp [rationalRow_apply, row, Fin.sum_univ_succ] <;> ring

def timeOffset (c : CellBounds) : RationalInterval :=
  (RationalInterval.point 0).pad (c.error / c.speed)

def nominalRow (c : CellBounds) (i : Fin 3) : RationalInterval :=
  TightNominalBox.fullRowBox c.traces.nominal.output.position (row i (tilt c i))

def position (c : CellBounds) (i : Fin 3) : RationalInterval :=
  if i = 2 then sectionLevelBox c.winding else
    ((nominalRow c i).add
      ((rowBox (row i (tilt c i)) c.fullField.fieldBox).mul (timeOffset c))).add
        ((RationalInterval.point (tilt c i)).mul (sectionLevelBox c.winding))

theorem position_mem (c : CellBounds) {e : Fin 9} (B : SectionLegWindow e)
    (u : HSet.square) {ξ : Fin 2 → ℝ}
    (hs : (c.traces.sample : ℝ) ∈ Icc B.window.left B.window.right)
    (hspeed : 0 < c.speed)
    (hlevel : B.window.level = sectionLevel c.winding)
    (hnominal : c.traces.nominal.output.position.MemAt ξ
      (coverFlow c.traces.sample ((Geometry.rectangles (Geometry.source e)).chart u)))
    (hfield : ∀ t ∈ Icc B.window.left B.window.right, ∀ i,
      field (coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u)) i ∈ c.fullField.fieldBox i)
    (herror : |coverFlow c.traces.sample ((Geometry.rectangles (Geometry.source e)).chart u) 2 -
      B.window.level| ≤ (c.error : ℝ)) (i : Fin 3) : B.point u i ∈ position c i := by
  have hz : B.point u 2 = sectionLevel c.winding :=
    (B.window.hitPoint_level (B.input u)).trans hlevel
  by_cases hi : i = 2
  · subst i
    simpa [position, hz] using sectionLevel_mem c.winding
  have hm : (0 : ℝ) < c.speed := by exact_mod_cast hspeed
  have hdist := (B.window.hitTime_distance_le_of_speed (B.input u) hs hm
    (fun t ht => (hfield t ht 2).1)).trans (div_le_div_of_nonneg_right herror hm.le)
  have hV : B.time u - (c.traces.sample : ℝ) ∈ timeOffset c := by
    apply RationalInterval.pad_mem (RationalInterval.mem_point 0)
    simpa only [SectionLegWindow.time, Rat.cast_zero, sub_zero, Rat.cast_div] using hdist
  let x := (Geometry.rectangles (Geometry.source e)).chart u
  let L := rationalRow (row i (tilt c i))
  have hf (t : ℝ) : HasDerivAt (fun s => L (coverFlow s x)) (L (field (coverFlow t x))) t :=
    L.hasFDerivAt.comp_hasDerivAt t (coverFlow_hasDerivAt x t)
  have hC : L (coverFlow c.traces.sample x) ∈ nominalRow c i :=
    TightNominalBox.fullRowBox_mem hnominal _
  have hJ (t : ℝ) (ht : t ∈ Icc B.window.left B.window.right) :
      L (field (coverFlow t x)) ∈ rowBox (row i (tilt c i)) c.fullField.fieldBox :=
    rowBox_mem _ (hfield t ht)
  have hmean := RationalInterval.scalar_meanValue_mem (convex_Icc _ _)
    (fun t _ => (hf t).hasDerivWithinAt) hs (B.window.hitTime_mem (B.input u)) hC hJ hV
  have hheight := RationalInterval.mul_mem (RationalInterval.mem_point (tilt c i))
    (sectionLevel_mem c.winding)
  -- Exact rational additions may be reassociated by the producer.
  have hsum := RationalInterval.add_mem hmean hheight
  have hrow : L (coverFlow (B.time u) x) + (tilt c i : ℝ) * sectionLevel c.winding = B.point u i := by
    change rationalRow (row i (tilt c i)) (B.point u) + _ = _
    rw [row_apply, hz]
    ring
  rw [SectionLegWindow.time] at hrow
  rw [hrow] at hsum
  simpa [position, hi] using hsum

end ABCFlow.EventPositionBox
