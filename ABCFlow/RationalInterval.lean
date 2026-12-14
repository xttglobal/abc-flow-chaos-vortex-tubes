/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic

/-!
# Exact rational interval operations

Endpoints are rational data. An interval denotes the real closed interval
between their casts; reversed endpoints therefore denote the empty set.
Every operation below has a real-number enclosure theorem. No external
rounding mode or interval engine is trusted.
-/

namespace ABCFlow

structure RationalInterval where
  lo : ℚ
  hi : ℚ
  deriving DecidableEq, Repr

namespace RationalInterval

def Mem (I : RationalInterval) (x : ℝ) : Prop := (I.lo : ℝ) ≤ x ∧ x ≤ (I.hi : ℝ)

instance : Membership ℝ RationalInterval := ⟨Mem⟩

def point (q : ℚ) : RationalInterval := ⟨q, q⟩
def add (I J : RationalInterval) : RationalInterval := ⟨I.lo + J.lo, I.hi + J.hi⟩
def neg (I : RationalInterval) : RationalInterval := ⟨-I.hi, -I.lo⟩
def mul (I J : RationalInterval) : RationalInterval :=
  ⟨min (min (I.lo * J.lo) (I.lo * J.hi)) (min (I.hi * J.lo) (I.hi * J.hi)),
    max (max (I.lo * J.lo) (I.lo * J.hi)) (max (I.hi * J.lo) (I.hi * J.hi))⟩

def divNat (I : RationalInterval) (n : ℕ) : RationalInterval := mul I (point (1 / (n : ℚ)))

def pad (I : RationalInterval) (r : ℚ) : RationalInterval := ⟨I.lo - r, I.hi + r⟩

def pow (I : RationalInterval) : ℕ → RationalInterval
  | 0 => point 1
  | n + 1 => mul (pow I n) I

def sum {α : Type*} (s : Finset α) (f : α → RationalInterval) : RationalInterval :=
  ⟨∑ i ∈ s, (f i).lo, ∑ i ∈ s, (f i).hi⟩

/-- Inclusion can be checked entirely in rational arithmetic. -/
def Included (I J : RationalInterval) : Prop := J.lo ≤ I.lo ∧ I.hi ≤ J.hi

instance (I J : RationalInterval) : Decidable (Included I J) := inferInstanceAs (Decidable (_ ∧ _))

theorem mem_point (q : ℚ) : (q : ℝ) ∈ point q := ⟨le_rfl, le_rfl⟩

theorem mem_of_included {I J : RationalInterval} {x : ℝ} (h : Included I J) (hx : x ∈ I) :
    x ∈ J := by
  have hl : (J.lo : ℝ) ≤ I.lo := by exact_mod_cast h.1
  have hu : (I.hi : ℝ) ≤ J.hi := by exact_mod_cast h.2
  exact ⟨hl.trans hx.1, hx.2.trans hu⟩

theorem add_mem {I J : RationalInterval} {x y : ℝ} (hx : x ∈ I) (hy : y ∈ J) :
    x + y ∈ add I J := by
  change ((I.lo + J.lo : ℚ) : ℝ) ≤ x + y ∧ x + y ≤ ((I.hi + J.hi : ℚ) : ℝ)
  push_cast
  exact ⟨add_le_add hx.1 hy.1, add_le_add hx.2 hy.2⟩

theorem neg_mem {I : RationalInterval} {x : ℝ} (hx : x ∈ I) : -x ∈ neg I := by
  change ((-I.hi : ℚ) : ℝ) ≤ -x ∧ -x ≤ ((-I.lo : ℚ) : ℝ)
  push_cast
  exact ⟨neg_le_neg hx.2, neg_le_neg hx.1⟩

private theorem mul_between {a b x : ℝ} (hx : a ≤ x ∧ x ≤ b) (y : ℝ) :
    min (a * y) (b * y) ≤ x * y ∧ x * y ≤ max (a * y) (b * y) := by
  rcases le_total 0 y with h | h
  · exact ⟨(min_le_left _ _).trans (mul_le_mul_of_nonneg_right hx.1 h),
      (mul_le_mul_of_nonneg_right hx.2 h).trans (le_max_right _ _)⟩
  · exact ⟨(min_le_right _ _).trans (mul_le_mul_of_nonpos_right hx.2 h),
      (mul_le_mul_of_nonpos_right hx.1 h).trans (le_max_left _ _)⟩

theorem mul_mem {I J : RationalInterval} {x y : ℝ} (hx : x ∈ I) (hy : y ∈ J) :
    x * y ∈ mul I J := by
  have ha := mul_between hy (I.lo : ℝ)
  have hb := mul_between hy (I.hi : ℝ)
  have hc := mul_between hx y
  change Mem (mul I J) (x * y)
  simp only [Mem, mul, Rat.cast_min, Rat.cast_max, Rat.cast_mul]
  simp only [mul_comm y, mul_comm (J.lo : ℝ), mul_comm (J.hi : ℝ)] at ha hb
  exact ⟨(min_le_min ha.1 hb.1).trans hc.1, hc.2.trans (max_le_max ha.2 hb.2)⟩

theorem divNat_mem {I : RationalInterval} {x : ℝ} (hx : x ∈ I) (n : ℕ) :
    x / (n : ℝ) ∈ divNat I n := by
  simpa only [divNat, Rat.cast_div, Rat.cast_one, Rat.cast_natCast, mul_one_div] using
    mul_mem hx (mem_point (1 / (n : ℚ)))

theorem sum_mem {α : Type*} (s : Finset α) (I : α → RationalInterval) (x : α → ℝ)
    (hx : ∀ i ∈ s, x i ∈ I i) : (∑ i ∈ s, x i) ∈ sum s I := by
  change ((∑ i ∈ s, (I i).lo : ℚ) : ℝ) ≤ ∑ i ∈ s, x i ∧
    (∑ i ∈ s, x i) ≤ ((∑ i ∈ s, (I i).hi : ℚ) : ℝ)
  push_cast
  exact ⟨Finset.sum_le_sum (fun i hi => (hx i hi).1),
    Finset.sum_le_sum (fun i hi => (hx i hi).2)⟩

theorem pow_mem {I : RationalInterval} {x : ℝ} (hx : x ∈ I) (n : ℕ) : x ^ n ∈ pow I n := by
  induction n with
  | zero => simpa only [pow, pow_zero, Rat.cast_one] using mem_point 1
  | succ n ih => exact (pow_succ x n).symm ▸ mul_mem ih hx

theorem pad_mem {I : RationalInterval} {x y : ℝ} {r : ℚ} (hy : y ∈ I)
    (he : |x - y| ≤ (r : ℝ)) : x ∈ pad I r := by
  change ((I.lo - r : ℚ) : ℝ) ≤ x ∧ x ≤ ((I.hi + r : ℚ) : ℝ)
  push_cast
  have hl := (abs_le.mp he).1
  have hu := (abs_le.mp he).2
  constructor <;> linarith [hy.1, hy.2]

end RationalInterval
end ABCFlow
