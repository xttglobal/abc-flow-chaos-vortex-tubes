/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import CorrelatedSectionField

/-! The same grouped field bound after exact deck/reflective range reduction.
This permits the retained lifted coordinates of every recorded return leg. -/
set_option autoImplicit false
namespace ABCFlow.CorrelatedSectionFieldRange

def sinusoid (n : ℕ) (a b : ℚ) (P : RationalInterval) (k : ℤ) (reflect : Bool) :
    RationalInterval :=
  CorrelatedSectionField.sinusoid n a (if reflect then -b else b)
    (TrigInterval.reduce P k reflect)

theorem sinusoid_mem (n : ℕ) (a b : ℚ) {P : RationalInterval} {x : ℝ}
    (hx : x ∈ P) (k : ℤ) (reflect : Bool) :
    (a : ℝ) * Real.sin x + (b : ℝ) * Real.cos x ∈ sinusoid n a b P k reflect := by
  have h := CorrelatedSectionField.sinusoid_mem n a (if reflect then -b else b)
    (TrigInterval.reduce_mem hx k reflect)
  cases reflect <;>
    simpa only [sinusoid, Bool.false_eq_true, if_false, if_true,
      Real.sin_pi_sub, Real.cos_pi_sub, Real.sin_sub_int_mul_two_pi,
      Real.cos_sub_int_mul_two_pi, Rat.cast_neg, neg_mul_neg] using h

def row (n : ℕ) (q : RationalVector) (P : JetChecker.Box)
    (k : Fin 2 → ℤ) (reflect : Fin 2 → Bool) : RationalInterval :=
  ((sinusoid n (q 1) (q 2) (P 0) (k 0) (reflect 0)).add
    (sinusoid n (q 2) (q 0) (P 1) (k 1) (reflect 1))).add
      (RationalInterval.point (-q 1))

theorem row_mem (n : ℕ) (q : RationalVector) {P : JetChecker.Box} {x : Space}
    {w : ℤ} (hz : x 2 = sectionLevel w) (hx : ∀ i, x i ∈ P i)
    (k : Fin 2 → ℤ) (reflect : Fin 2 → Bool) :
    rationalRow q (field x) ∈ row n q P k reflect := by
  rw [CorrelatedSectionField.field_row_identity q hz]
  simpa only [row, Rat.cast_neg, sub_eq_add_neg] using
    RationalInterval.add_mem
      (RationalInterval.add_mem (sinusoid_mem n (q 1) (q 2) (hx 0) (k 0) (reflect 0))
        (sinusoid_mem n (q 2) (q 0) (hx 1) (k 1) (reflect 1)))
      (RationalInterval.mem_point (-q 1))

end ABCFlow.CorrelatedSectionFieldRange
