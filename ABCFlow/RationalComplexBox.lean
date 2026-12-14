/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalInterval
import Mathlib.Analysis.Complex.Norm

/-!
Exact rectangular complex enclosures. Division uses a proved positive lower
bound for the squared norm of the actual denominator, intersected with its
rectangular norm enclosure. The extra lower bound need not hold throughout
the rectangle; it is a hypothesis about the same denominator being divided by.
-/

namespace ABCFlow

namespace RationalInterval

def positiveReciprocal (I : RationalInterval) : RationalInterval :=
  ⟨1 / I.hi, 1 / I.lo⟩

theorem positiveReciprocal_mem {I : RationalInterval} {x : ℝ}
    (hI : 0 < I.lo) (hx : x ∈ I) : 1 / x ∈ positiveReciprocal I := by
  have hlo : (0 : ℝ) < I.lo := Rat.cast_pos.mpr hI
  change ((1 / I.hi : ℚ) : ℝ) ≤ 1 / x ∧ 1 / x ≤ ((1 / I.lo : ℚ) : ℝ)
  push_cast
  exact ⟨one_div_le_one_div_of_le (hlo.trans_le hx.1) hx.2,
    one_div_le_one_div_of_le hlo hx.1⟩

end RationalInterval

structure RationalComplexBox where
  re : RationalInterval
  im : RationalInterval
  deriving DecidableEq, Repr

namespace RationalComplexBox

abbrev RI := RationalInterval

def Mem (B : RationalComplexBox) (z : ℂ) : Prop := z.re ∈ B.re ∧ z.im ∈ B.im
instance : Membership ℂ RationalComplexBox := ⟨Mem⟩

def add (A B : RationalComplexBox) : RationalComplexBox :=
  ⟨A.re.add B.re, A.im.add B.im⟩
def neg (A : RationalComplexBox) : RationalComplexBox := ⟨A.re.neg, A.im.neg⟩
def conj (A : RationalComplexBox) : RationalComplexBox := ⟨A.re, A.im.neg⟩
def mul (A B : RationalComplexBox) : RationalComplexBox :=
  ⟨(A.re.mul B.re).add (A.im.mul B.im).neg,
    (A.re.mul B.im).add (A.im.mul B.re)⟩
def realScale (A : RationalComplexBox) (I : RI) : RationalComplexBox :=
  ⟨I.mul A.re, I.mul A.im⟩
def normSqInterval (B : RationalComplexBox) : RI := (B.re.pow 2).add (B.im.pow 2)
def normSqFloor (B : RationalComplexBox) (q : ℚ) : RI :=
  ⟨max q B.normSqInterval.lo, B.normSqInterval.hi⟩
def div (A B : RationalComplexBox) (q : ℚ) : RationalComplexBox :=
  realScale (mul A B.conj) (B.normSqFloor q).positiveReciprocal

theorem add_mem {A B : RationalComplexBox} {a b : ℂ} (ha : a ∈ A) (hb : b ∈ B) :
    a + b ∈ A.add B :=
  ⟨RationalInterval.add_mem ha.1 hb.1, RationalInterval.add_mem ha.2 hb.2⟩

theorem neg_mem {A : RationalComplexBox} {a : ℂ} (ha : a ∈ A) : -a ∈ A.neg :=
  ⟨RationalInterval.neg_mem ha.1, RationalInterval.neg_mem ha.2⟩

theorem conj_mem {A : RationalComplexBox} {a : ℂ} (ha : a ∈ A) : star a ∈ A.conj := by
  exact ⟨ha.1, RationalInterval.neg_mem ha.2⟩

theorem mul_mem {A B : RationalComplexBox} {a b : ℂ} (ha : a ∈ A) (hb : b ∈ B) :
    a * b ∈ A.mul B := by
  constructor
  · simpa only [mul, Complex.mul_re, sub_eq_add_neg] using
      RationalInterval.add_mem (RationalInterval.mul_mem ha.1 hb.1)
        (RationalInterval.neg_mem (RationalInterval.mul_mem ha.2 hb.2))
  · exact RationalInterval.add_mem (RationalInterval.mul_mem ha.1 hb.2)
      (RationalInterval.mul_mem ha.2 hb.1)

theorem realScale_mem {A : RationalComplexBox} {I : RI} {a : ℂ} {r : ℝ}
    (ha : a ∈ A) (hr : r ∈ I) : r • a ∈ A.realScale I := by
  change (r • a).re ∈ I.mul A.re ∧ (r • a).im ∈ I.mul A.im
  simpa only [Complex.smul_re, Complex.smul_im, smul_eq_mul] using
    And.intro (RationalInterval.mul_mem hr ha.1) (RationalInterval.mul_mem hr ha.2)

theorem normSqInterval_mem {B : RationalComplexBox} {b : ℂ} (hb : b ∈ B) :
    Complex.normSq b ∈ B.normSqInterval := by
  simpa only [normSqInterval, Complex.normSq_apply, pow_two] using
    RationalInterval.add_mem (RationalInterval.pow_mem hb.1 2) (RationalInterval.pow_mem hb.2 2)

theorem normSqFloor_mem {B : RationalComplexBox} {b : ℂ} {q : ℚ}
    (hb : b ∈ B) (hq : (q : ℝ) ≤ Complex.normSq b) :
    Complex.normSq b ∈ B.normSqFloor q := by
  have h := normSqInterval_mem hb
  change ((max q B.normSqInterval.lo : ℚ) : ℝ) ≤ Complex.normSq b ∧
    Complex.normSq b ≤ (B.normSqInterval.hi : ℝ)
  rw [Rat.cast_max]
  exact ⟨max_le hq h.1, h.2⟩

theorem div_mem {A B : RationalComplexBox} {a b : ℂ} {q : ℚ}
    (ha : a ∈ A) (hb : b ∈ B) (hq : 0 < q)
    (hlower : (q : ℝ) ≤ Complex.normSq b) : a / b ∈ A.div B q := by
  have hpos : 0 < (B.normSqFloor q).lo := hq.trans_le (le_max_left _ _)
  have h := realScale_mem (mul_mem ha (conj_mem hb))
    (RationalInterval.positiveReciprocal_mem hpos (normSqFloor_mem hb hlower))
  have heq : (1 / Complex.normSq b) • (a * star b) = a / b := by
    apply Complex.ext <;>
      simp only [Complex.smul_re, Complex.smul_im, smul_eq_mul,
        Complex.mul_re, Complex.mul_im, Complex.star_def,
        Complex.conj_re, Complex.conj_im, Complex.div_re, Complex.div_im] <;> ring
  exact heq ▸ h

end RationalComplexBox
end ABCFlow

