/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledInterval
import ABCFlow.TrigInterval

/-!
Trigonometric Taylor bounds evaluated with integer endpoints. All terms,
including the remainder, use a common denominator. The translation theorems
identify these computations with the existing rational interval bounds.
-/

set_option autoImplicit false

namespace ABCFlow.ScaledTrigInterval

def denominator (n d : ℕ) : ℕ := n.factorial * d ^ n

theorem denominator_pos (n : ℕ) {d : ℕ} (hd : 0 < d) : 0 < denominator n d :=
  Nat.mul_pos (Nat.factorial_pos n) (pow_pos hd n)

theorem denominator_dvd {k n : ℕ} (h : k ≤ n) (d : ℕ) :
    denominator k d ∣ denominator n d :=
  Nat.mul_dvd_mul (Nat.factorial_dvd_factorial h) (pow_dvd_pow d h)

def evaluate (n : ℕ) (D : ℕ → ℤ) (I : ScaledInterval) (d : ℕ) : ScaledInterval :=
  ScaledInterval.sumRange (n + 1) (fun k =>
    ((ScaledInterval.point (D k)).mul (I.pow k)).rescale
      (denominator (n + 1) d / denominator k d))

theorem evaluate_toRational (n : ℕ) (D : ℕ → ℤ) (I : ScaledInterval)
    {d : ℕ} (hd : 0 < d) :
    (evaluate n D I d).toRational (denominator (n + 1) d) =
      TrigInterval.evaluate n (fun k => (D k : ℚ)) (I.toRational d) := by
  rw [evaluate, ScaledInterval.sumRange_eq, ScaledInterval.toRational_sum, TrigInterval.evaluate]
  have h : ∀ k ∈ Finset.range (n + 1),
      (((ScaledInterval.point (D k)).mul (I.pow k)).rescale
        (denominator (n + 1) d / denominator k d)).toRational (denominator (n + 1) d) =
      (RationalInterval.point ((D k : ℚ) / k.factorial)).mul ((I.toRational d).pow k) := by
    intro k hk
    rw [ScaledInterval.toRational_rescale_dvd _ (denominator_pos k hd)
      (denominator_pos (n + 1) hd) (denominator_dvd (by simpa using (Finset.mem_range.mp hk).le) d)]
    rw [denominator, ScaledInterval.toRational_mul _ _ (Nat.factorial_pos k) (pow_pos hd k),
      ScaledInterval.toRational_point, ScaledInterval.toRational_pow I hd]
  unfold RationalInterval.sum
  congr 1
  · exact Finset.sum_congr rfl (fun k hk => congrArg RationalInterval.lo (h k hk))
  · exact Finset.sum_congr rfl (fun k hk => congrArg RationalInterval.hi (h k hk))

def magnitude (I : ScaledInterval) : ℤ := max |I.lo| |I.hi|

theorem magnitude_toRational (I : ScaledInterval) {d : ℕ} (hd : 0 < d) :
    (magnitude I : ℚ) / d = TrigInterval.magnitude (I.toRational d) := by
  have hd' : (0 : ℚ) < d := by exact_mod_cast hd
  simp [magnitude, ScaledInterval.toRational, TrigInterval.magnitude, abs_div,
    abs_of_pos hd', max_div_div_right hd'.le]

theorem remainder_toRational (n : ℕ) (I : ScaledInterval) {d : ℕ} (hd : 0 < d) :
    ((magnitude I ^ (n + 1) : ℤ) : ℚ) / denominator (n + 1) d =
      TrigInterval.remainderRadius n (I.toRational d) := by
  rw [TrigInterval.remainderRadius, ← magnitude_toRational I hd]
  simp only [denominator, Int.cast_pow, Nat.cast_mul, Nat.cast_pow, div_pow]
  rw [div_div, mul_comm]

def derivatives : ℕ → ℤ × ℤ
  | 0 => (0, 1)
  | n + 1 => ((derivatives n).2, -(derivatives n).1)

theorem derivatives_toRational (n : ℕ) :
    ((derivatives n).1 : ℚ) = (TrigInterval.derivatives n).1 ∧
      ((derivatives n).2 : ℚ) = (TrigInterval.derivatives n).2 := by
  induction n with
  | zero => simp [derivatives, TrigInterval.derivatives]
  | succ n ih => simpa only [derivatives, TrigInterval.derivatives, Int.cast_neg] using ⟨ih.2, congrArg Neg.neg ih.1⟩

def sin (n : ℕ) (I : ScaledInterval) (d : ℕ) : ScaledInterval :=
  (evaluate n (fun k => (derivatives k).1) I d).pad (magnitude I ^ (n + 1))

def cos (n : ℕ) (I : ScaledInterval) (d : ℕ) : ScaledInterval :=
  (evaluate n (fun k => (derivatives k).2) I d).pad (magnitude I ^ (n + 1))

theorem sin_toRational (n : ℕ) (I : ScaledInterval) {d : ℕ} (hd : 0 < d) :
    (sin n I d).toRational (denominator (n + 1) d) = TrigInterval.sin n (I.toRational d) := by
  simp only [sin, TrigInterval.sin, ScaledInterval.toRational_pad,
    evaluate_toRational n _ I hd, remainder_toRational n I hd,
    (derivatives_toRational _).1]

theorem cos_toRational (n : ℕ) (I : ScaledInterval) {d : ℕ} (hd : 0 < d) :
    (cos n I d).toRational (denominator (n + 1) d) = TrigInterval.cos n (I.toRational d) := by
  simp only [cos, TrigInterval.cos, ScaledInterval.toRational_pad,
    evaluate_toRational n _ I hd, remainder_toRational n I hd,
    (derivatives_toRational _).2]

def reducedScale (n : ℕ) (I : RationalInterval) (k : ℤ) (reflect : Bool) : ℕ :=
  denominator (n + 1) (ScaledInterval.rationalScale (TrigInterval.reduce I k reflect))

theorem reducedScale_pos (n : ℕ) (I : RationalInterval) (k : ℤ) (reflect : Bool) :
    0 < reducedScale n I k reflect :=
  denominator_pos _ (ScaledInterval.rationalScale_pos _)

def reducedSin (n : ℕ) (I : RationalInterval) (k : ℤ) (reflect : Bool) : ScaledInterval :=
  let J := TrigInterval.reduce I k reflect
  sin n (ScaledInterval.ofRational J) (ScaledInterval.rationalScale J)

def reducedCos (n : ℕ) (I : RationalInterval) (k : ℤ) (reflect : Bool) : ScaledInterval :=
  let J := TrigInterval.reduce I k reflect
  let C := cos n (ScaledInterval.ofRational J) (ScaledInterval.rationalScale J)
  if reflect then C.neg else C

theorem reducedSin_toRational (n : ℕ) (I : RationalInterval) (k : ℤ) (reflect : Bool) :
    (reducedSin n I k reflect).toRational (reducedScale n I k reflect) =
      TrigInterval.reducedSin n I k reflect := by
  simp only [reducedSin, reducedScale, TrigInterval.reducedSin,
    sin_toRational _ _ (ScaledInterval.rationalScale_pos _), ScaledInterval.toRational_ofRational]

theorem reducedCos_toRational (n : ℕ) (I : RationalInterval) (k : ℤ) (reflect : Bool) :
    (reducedCos n I k reflect).toRational (reducedScale n I k reflect) =
      TrigInterval.reducedCos n I k reflect := by
  cases reflect <;>
    simp only [reducedCos, reducedScale, TrigInterval.reducedCos, Bool.false_eq_true,
      if_false, if_true, ScaledInterval.toRational_neg,
      cos_toRational _ _ (ScaledInterval.rationalScale_pos _), ScaledInterval.toRational_ofRational]

theorem reducedSin_included_iff (n : ℕ) (I : RationalInterval) (k : ℤ) (reflect : Bool)
    (J : ScaledInterval) {e : ℕ} (he : 0 < e) :
    (TrigInterval.reducedSin n I k reflect).Included (J.toRational e) ↔
      (reducedSin n I k reflect).Included J (reducedScale n I k reflect) e := by
  rw [← reducedSin_toRational]
  exact ScaledInterval.included_iff _ _ (reducedScale_pos n I k reflect) he

theorem reducedCos_included_iff (n : ℕ) (I : RationalInterval) (k : ℤ) (reflect : Bool)
    (J : ScaledInterval) {e : ℕ} (he : 0 < e) :
    (TrigInterval.reducedCos n I k reflect).Included (J.toRational e) ↔
      (reducedCos n I k reflect).Included J (reducedScale n I k reflect) e := by
  rw [← reducedCos_toRational]
  exact ScaledInterval.included_iff _ _ (reducedScale_pos n I k reflect) he

end ABCFlow.ScaledTrigInterval
