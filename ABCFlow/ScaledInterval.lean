/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalInterval

/-!
Integer interval arithmetic at an explicitly supplied positive scale.
The translation lemmas give equalities with the existing rational interval
operations, so integer checks can discharge the same rational predicates.
-/

set_option autoImplicit false

namespace ABCFlow

structure ScaledInterval where
  lo : ℤ
  hi : ℤ
  deriving DecidableEq, Repr

namespace ScaledInterval

def toRational (I : ScaledInterval) (d : ℕ) : RationalInterval :=
  ⟨I.lo / (d : ℚ), I.hi / (d : ℚ)⟩

def point (z : ℤ) : ScaledInterval := ⟨z, z⟩
def add (I J : ScaledInterval) : ScaledInterval := ⟨I.lo + J.lo, I.hi + J.hi⟩
def neg (I : ScaledInterval) : ScaledInterval := ⟨-I.hi, -I.lo⟩
def mul (I J : ScaledInterval) : ScaledInterval :=
  ⟨min (min (I.lo * J.lo) (I.lo * J.hi)) (min (I.hi * J.lo) (I.hi * J.hi)),
    max (max (I.lo * J.lo) (I.lo * J.hi)) (max (I.hi * J.lo) (I.hi * J.hi))⟩
def sum {α : Type*} (s : Finset α) (I : α → ScaledInterval) : ScaledInterval :=
  ⟨∑ i ∈ s, (I i).lo, ∑ i ∈ s, (I i).hi⟩

/-- The same value as `sum (Finset.range n)`, as one left fold over `List.range`.
The kernel reduces this without any `Finset`, `Multiset` or `Quot` machinery, and
evaluates each summand once rather than once per endpoint. Only the reduction
cost differs: `sumRange_eq` proves the two equal. -/
def sumRange (n : ℕ) (I : ℕ → ScaledInterval) : ScaledInterval :=
  (List.range n).foldl (fun acc k => acc.add (I k)) ⟨0, 0⟩

theorem sumRange_succ (n : ℕ) (I : ℕ → ScaledInterval) :
    sumRange (n + 1) I = (sumRange n I).add (I n) := by
  simp only [sumRange, List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil]

theorem sumRange_eq (n : ℕ) (I : ℕ → ScaledInterval) :
    sumRange n I = sum (Finset.range n) I := by
  induction n with
  | zero => simp [sumRange, sum]
  | succ n ih =>
    rw [sumRange_succ, ih, sum, sum, add, Finset.sum_range_succ, Finset.sum_range_succ]

def rescale (I : ScaledInterval) (e : ℕ) : ScaledInterval :=
  ⟨I.lo * e, I.hi * e⟩

def pad (I : ScaledInterval) (r : ℤ) : ScaledInterval := ⟨I.lo - r, I.hi + r⟩

def pow (I : ScaledInterval) : ℕ → ScaledInterval
  | 0 => point 1
  | n + 1 => (pow I n).mul I

theorem toRational_point (z : ℤ) (d : ℕ) :
    (point z).toRational d = RationalInterval.point (z / (d : ℚ)) := rfl

theorem toRational_add (I J : ScaledInterval) (d : ℕ) :
    (I.add J).toRational d = (I.toRational d).add (J.toRational d) := by
  simp [toRational, add, RationalInterval.add, add_div]

theorem toRational_neg (I : ScaledInterval) (d : ℕ) :
    I.neg.toRational d = (I.toRational d).neg := by
  simp [toRational, neg, RationalInterval.neg, neg_div]

theorem toRational_mul (I J : ScaledInterval) {d e : ℕ} (hd : 0 < d) (he : 0 < e) :
    (I.mul J).toRational (d * e) = (I.toRational d).mul (J.toRational e) := by
  have hde : (0 : ℚ) ≤ (d : ℚ) * (e : ℚ) := by positivity
  simp only [toRational, mul, RationalInterval.mul, Int.cast_min, Int.cast_max,
    Int.cast_mul, Nat.cast_mul, div_mul_div_comm,
    min_div_div_right hde, max_div_div_right hde]

theorem toRational_sum {α : Type*} (s : Finset α) (I : α → ScaledInterval) (d : ℕ) :
    (sum s I).toRational d = RationalInterval.sum s (fun i => (I i).toRational d) := by
  simp [toRational, sum, RationalInterval.sum, Finset.sum_div]

theorem toRational_divNat (I : ScaledInterval) {d n : ℕ} (hd : 0 < d) (hn : 0 < n) :
    (I.mul (point 1)).toRational (d * n) = (I.toRational d).divNat n := by
  rw [toRational_mul I (point 1) hd hn]
  rfl

theorem toRational_rescale (I : ScaledInterval) (d : ℕ) {e : ℕ} (he : 0 < e) :
    (I.rescale e).toRational (d * e) = I.toRational d := by
  have he' : (e : ℚ) ≠ 0 := by positivity
  simp [rescale, toRational, mul_div_mul_right _ _ he']

theorem toRational_rescale_dvd (I : ScaledInterval) {d e : ℕ}
    (hd : 0 < d) (he : 0 < e) (hde : d ∣ e) :
    (I.rescale (e / d)).toRational e = I.toRational d := by
  have hq : 0 < e / d := Nat.div_pos (Nat.le_of_dvd he hde) hd
  simpa only [Nat.mul_div_cancel' hde] using toRational_rescale I d hq

theorem toRational_pad (I : ScaledInterval) (r : ℤ) (d : ℕ) :
    (I.pad r).toRational d = (I.toRational d).pad (r / (d : ℚ)) := by
  simp [pad, toRational, RationalInterval.pad, sub_div, add_div]

theorem toRational_pow (I : ScaledInterval) {d : ℕ} (hd : 0 < d) (n : ℕ) :
    (I.pow n).toRational (d ^ n) = (I.toRational d).pow n := by
  induction n with
  | zero => simp [pow, toRational, point, RationalInterval.pow, RationalInterval.point]
  | succ n ih =>
    rw [pow, pow_succ, toRational_mul _ _ (pow_pos hd n) hd, ih, RationalInterval.pow]

def rationalScale (I : RationalInterval) : ℕ := I.lo.den * I.hi.den

def ofRational (I : RationalInterval) : ScaledInterval :=
  ⟨I.lo.num * I.hi.den, I.hi.num * I.lo.den⟩

theorem rationalScale_pos (I : RationalInterval) : 0 < rationalScale I :=
  Nat.mul_pos (Rat.pos I.lo) (Rat.pos I.hi)

theorem toRational_ofRational (I : RationalInterval) :
    (ofRational I).toRational (rationalScale I) = I := by
  have hl : (I.lo.den : ℚ) ≠ 0 := by exact_mod_cast I.lo.den_nz
  have hh : (I.hi.den : ℚ) ≠ 0 := by exact_mod_cast I.hi.den_nz
  change RationalInterval.mk _ _ = RationalInterval.mk I.lo I.hi
  congr 1
  · simpa [ofRational, rationalScale, mul_div_mul_right _ _ hh] using Rat.num_div_den I.lo
  · simpa [ofRational, rationalScale, mul_comm (I.lo.den : ℚ),
      mul_div_mul_right _ _ hl] using Rat.num_div_den I.hi

def padRational (I : ScaledInterval) (d : ℕ) (r : ℚ) : ScaledInterval :=
  (I.rescale r.den).pad (r.num * d)

theorem toRational_padRational (I : ScaledInterval) {d : ℕ} (hd : 0 < d) (r : ℚ) :
    (I.padRational d r).toRational (d * r.den) = (I.toRational d).pad r := by
  rw [padRational, toRational_pad, toRational_rescale I d (Rat.pos r)]
  have hd' : (d : ℚ) ≠ 0 := by positivity
  have hr : ((r.num * (d : ℤ) : ℤ) : ℚ) / (d * r.den : ℕ) = r := by
    simpa [mul_comm (d : ℚ), mul_div_mul_right _ _ hd'] using Rat.num_div_den r
  rw [hr]

def Included (I J : ScaledInterval) (d e : ℕ) : Prop :=
  J.lo * (d : ℤ) ≤ I.lo * (e : ℤ) ∧ I.hi * (e : ℤ) ≤ J.hi * (d : ℤ)

instance (I J : ScaledInterval) (d e : ℕ) : Decidable (Included I J d e) :=
  inferInstanceAs (Decidable (_ ∧ _))

theorem included_iff (I J : ScaledInterval) {d e : ℕ} (hd : 0 < d) (he : 0 < e) :
    (I.toRational d).Included (J.toRational e) ↔ I.Included J d e := by
  have hd' : (0 : ℚ) < d := by exact_mod_cast hd
  have he' : (0 : ℚ) < e := by exact_mod_cast he
  simp only [RationalInterval.Included, toRational, Included,
    div_le_div_iff₀ he' hd', div_le_div_iff₀ hd' he']
  norm_cast

theorem included_rational_iff (I : ScaledInterval) {d : ℕ} (hd : 0 < d)
    (J : RationalInterval) :
    (I.toRational d).Included J ↔ I.Included (ofRational J) d (rationalScale J) := by
  simpa only [toRational_ofRational] using included_iff I (ofRational J) hd (rationalScale_pos J)

end ScaledInterval
end ABCFlow
