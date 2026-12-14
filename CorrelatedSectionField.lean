/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.IntervalMeanValue
import ABCFlow.EventWindow
import ABCFlow.QuadraticEvaluation

/-! Bound a projected ABC field directly at a section hit.  The two
sinusoids sharing a coordinate are grouped before interval evaluation.
The exact section height removes the third coordinate completely. -/

set_option autoImplicit false
namespace ABCFlow.CorrelatedSectionField
open Set

def sinusoid (n : ℕ) (a b : ℚ) (P : RationalInterval) : RationalInterval :=
  let c := (P.lo + P.hi) / 2
  let center := ((RationalInterval.point a).mul
    (TrigInterval.sin n (RationalInterval.point c))).add
    ((RationalInterval.point b).mul (TrigInterval.cos n (RationalInterval.point c)))
  let derivative := ((RationalInterval.point a).mul (TrigInterval.cos n P)).add
    ((RationalInterval.point (-b)).mul (TrigInterval.sin n P))
  center.add (derivative.mul (P.add (RationalInterval.point (-c))))

theorem sinusoid_mem (n : ℕ) (a b : ℚ) {P : RationalInterval} {x : ℝ}
    (hx : x ∈ P) :
    (a : ℝ) * Real.sin x + (b : ℝ) * Real.cos x ∈ sinusoid n a b P := by
  let c : ℚ := (P.lo + P.hi) / 2
  have hc : (c : ℝ) ∈ P := by
    change (P.lo : ℝ) ≤ (c : ℝ) ∧ (c : ℝ) ≤ (P.hi : ℝ)
    dsimp [c]
    push_cast
    constructor <;> linarith [hx.1, hx.2]
  have hd (y : ℝ) : HasDerivAt
      (fun z : ℝ => (a : ℝ) * Real.sin z + (b : ℝ) * Real.cos z)
      ((a : ℝ) * Real.cos y + (-b : ℚ) * Real.sin y) y := by
    have h := ((Real.hasDerivAt_sin y).const_mul (a : ℝ)).add
      ((Real.hasDerivAt_cos y).const_mul (b : ℝ))
    exact h.congr_deriv (by push_cast; ring)
  apply RationalInterval.scalar_meanValue_mem (convex_Icc _ _)
    (fun y _ => (hd y).hasDerivWithinAt) hc hx
  · exact RationalInterval.add_mem
      (RationalInterval.mul_mem (RationalInterval.mem_point a)
        (TrigInterval.sin_mem n (RationalInterval.mem_point c)))
      (RationalInterval.mul_mem (RationalInterval.mem_point b)
        (TrigInterval.cos_mem n (RationalInterval.mem_point c)))
  · intro y hy
    exact RationalInterval.add_mem
      (RationalInterval.mul_mem (RationalInterval.mem_point a) (TrigInterval.cos_mem n hy))
      (RationalInterval.mul_mem (RationalInterval.mem_point (-b)) (TrigInterval.sin_mem n hy))
  · simpa only [Rat.cast_neg, sub_eq_add_neg] using
      RationalInterval.add_mem hx (RationalInterval.mem_point (-c))

def row (n : ℕ) (q : RationalVector) (P : JetChecker.Box) : RationalInterval :=
  ((sinusoid n (q 1) (q 2) (P 0)).add
    (sinusoid n (q 2) (q 0) (P 1))).add (RationalInterval.point (-q 1))

theorem field_row_identity (q : RationalVector) {x : Space} {k : ℤ}
    (hz : x 2 = sectionLevel k) :
    rationalRow q (field x) =
      ((q 1 : ℚ) : ℝ) * Real.sin (x 0) + ((q 2 : ℚ) : ℝ) * Real.cos (x 0) +
      (((q 2 : ℚ) : ℝ) * Real.sin (x 1) + ((q 0 : ℚ) : ℝ) * Real.cos (x 1)) -
      ((q 1 : ℚ) : ℝ) := by
  simp [rationalRow_apply, Fin.sum_univ_succ, field, hz, sectionLevel] <;> ring

theorem row_mem (n : ℕ) (q : RationalVector) {P : JetChecker.Box} {x : Space}
    {k : ℤ} (hz : x 2 = sectionLevel k) (hx : ∀ i, x i ∈ P i) :
    rationalRow q (field x) ∈ row n q P := by
  rw [field_row_identity q hz]
  simpa only [row, Rat.cast_neg, sub_eq_add_neg] using
    RationalInterval.add_mem
      (RationalInterval.add_mem (sinusoid_mem n (q 1) (q 2) (hx 0))
        (sinusoid_mem n (q 2) (q 0) (hx 1)))
      (RationalInterval.mem_point (-q 1))

end ABCFlow.CorrelatedSectionField
