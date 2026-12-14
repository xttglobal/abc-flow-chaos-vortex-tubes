/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalInterval
import ABCFlow.TrigTaylor
import Mathlib.Analysis.Real.Pi.Bounds

/-!
# Arbitrary-order rational trigonometric enclosures

The coefficients and interval operations are rational computations.
Taylor's theorem supplies the real remainder proof. Range reduction uses
proved bounds for π and exact integer winding numbers; the windings are
candidate data and do not introduce any analytic assumptions.
-/

namespace ABCFlow.TrigInterval

abbrev Interval := RationalInterval

def derivatives : ℕ → ℚ × ℚ
  | 0 => (0, 1)
  | n + 1 => ((derivatives n).2, -(derivatives n).1)

theorem derivatives_cast (n : ℕ) :
    ((derivatives n).1 : ℝ) = iteratedDeriv n Real.sin 0 ∧
      ((derivatives n).2 : ℝ) = iteratedDeriv n Real.cos 0 := by
  induction n with
  | zero => simp [derivatives]
  | succ n ih =>
    simp only [derivatives, Rat.cast_neg, Real.iteratedDeriv_add_one_sin,
      Real.iteratedDeriv_add_one_cos, Pi.neg_apply]
    exact ⟨ih.2, congrArg Neg.neg ih.1⟩

noncomputable def polynomial (n : ℕ) (D : ℕ → ℚ) (x : ℝ) : ℝ :=
  ∑ k ∈ Finset.range (n + 1), ((D k / k.factorial : ℚ) : ℝ) * x ^ k

private theorem taylor_error (n : ℕ) (f : ℝ → ℝ) (D : ℕ → ℚ)
    (hf : ∀ m : ℕ, ContDiff ℝ m f)
    (hD : ∀ k, (D k : ℝ) = iteratedDeriv k f 0)
    (hb : ∀ m y, |iteratedDeriv m f y| ≤ 1) (x : ℝ) :
    |f x - polynomial n D x| ≤ |x| ^ (n + 1) / (n + 1).factorial := by
  by_cases hx : 0 = x
  · subst x
    simp [polynomial, zero_pow_eq, hD]
  have hp : taylorWithinEval f n (Set.uIcc 0 x) 0 x = polynomial n D x := by
    rw [taylor_within_apply, polynomial]
    apply Finset.sum_congr rfl
    intro k hk
    rw [iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_uIcc hx) (hf k).contDiffAt
      Set.left_mem_uIcc, ← hD k]
    push_cast
    simp only [sub_zero, smul_eq_mul]
    ring
  obtain ⟨y, _, hy⟩ := taylor_mean_remainder_lagrange_iteratedDeriv (n := n) hx
    (hf (n + 1)).contDiffOn
  rw [hp] at hy
  rw [hy, abs_div, abs_mul, abs_pow, sub_zero,
    abs_of_nonneg (by positivity : (0 : ℝ) ≤ (n + 1).factorial)]
  simpa only [one_mul] using div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_right (hb (n + 1) y) (pow_nonneg (abs_nonneg x) _))
    (by positivity : (0 : ℝ) ≤ (n + 1).factorial)

theorem sin_error (n : ℕ) (x : ℝ) :
    |Real.sin x - polynomial n (fun k => (derivatives k).1) x| ≤
      |x| ^ (n + 1) / (n + 1).factorial :=
  taylor_error n Real.sin _ (fun _ => Real.contDiff_sin)
    (fun k => (derivatives_cast k).1) Real.abs_iteratedDeriv_sin_le_one x

theorem cos_error (n : ℕ) (x : ℝ) :
    |Real.cos x - polynomial n (fun k => (derivatives k).2) x| ≤
      |x| ^ (n + 1) / (n + 1).factorial :=
  taylor_error n Real.cos _ (fun _ => Real.contDiff_cos)
    (fun k => (derivatives_cast k).2) Real.abs_iteratedDeriv_cos_le_one x

def evaluate (n : ℕ) (D : ℕ → ℚ) (I : Interval) : Interval :=
  RationalInterval.sum (Finset.range (n + 1)) (fun k =>
    (RationalInterval.point (D k / k.factorial)).mul (I.pow k))

theorem evaluate_mem (n : ℕ) (D : ℕ → ℚ) {I : Interval} {x : ℝ} (hx : x ∈ I) :
    polynomial n D x ∈ evaluate n D I := by
  apply RationalInterval.sum_mem
  intro k hk
  exact RationalInterval.mul_mem (RationalInterval.mem_point _) (RationalInterval.pow_mem hx k)

def magnitude (I : Interval) : ℚ := max |I.lo| |I.hi|

theorem abs_le_magnitude {I : Interval} {x : ℝ} (hx : x ∈ I) : |x| ≤ (magnitude I : ℝ) := by
  change |x| ≤ ((max |I.lo| |I.hi| : ℚ) : ℝ)
  push_cast
  apply abs_le.mpr
  exact ⟨(neg_le_neg (le_max_left _ _)).trans ((neg_abs_le _).trans hx.1),
    hx.2.trans ((le_abs_self _).trans (le_max_right _ _))⟩

def remainderRadius (n : ℕ) (I : Interval) : ℚ := magnitude I ^ (n + 1) / (n + 1).factorial

def sin (n : ℕ) (I : Interval) : Interval :=
  (evaluate n (fun k => (derivatives k).1) I).pad (remainderRadius n I)

def cos (n : ℕ) (I : Interval) : Interval :=
  (evaluate n (fun k => (derivatives k).2) I).pad (remainderRadius n I)

private theorem remainder_mono (n : ℕ) {I : Interval} {x : ℝ} (hx : x ∈ I) :
    |x| ^ (n + 1) / (n + 1).factorial ≤ (remainderRadius n I : ℝ) := by
  unfold remainderRadius
  push_cast
  exact div_le_div_of_nonneg_right
    (pow_le_pow_left₀ (abs_nonneg x) (abs_le_magnitude hx) _) (by positivity)

theorem sin_mem (n : ℕ) {I : Interval} {x : ℝ} (hx : x ∈ I) : Real.sin x ∈ sin n I :=
  RationalInterval.pad_mem (evaluate_mem n _ hx) ((sin_error n x).trans (remainder_mono n hx))

theorem cos_mem (n : ℕ) {I : Interval} {x : ℝ} (hx : x ∈ I) : Real.cos x ∈ cos n I :=
  RationalInterval.pad_mem (evaluate_mem n _ hx) ((cos_error n x).trans (remainder_mono n hx))

def piBounds : Interval :=
  ⟨314159265358979323846 / 100000000000000000000,
    314159265358979323847 / 100000000000000000000⟩

theorem pi_mem : Real.pi ∈ piBounds := by
  constructor <;> norm_num [piBounds] <;> linarith [Real.pi_gt_d20, Real.pi_lt_d20]

def reduce (I : Interval) (k : ℤ) (reflect : Bool) : Interval :=
  let J := I.add ((RationalInterval.point (2 * k)).mul piBounds).neg
  if reflect then piBounds.add J.neg else J

theorem reduce_mem {I : Interval} {x : ℝ} (hx : x ∈ I) (k : ℤ) (reflect : Bool) :
    (if reflect then Real.pi - (x - (k : ℝ) * (2 * Real.pi))
      else x - (k : ℝ) * (2 * Real.pi)) ∈ reduce I k reflect := by
  have hJ : x - (k : ℝ) * (2 * Real.pi) ∈
      I.add ((RationalInterval.point (2 * k)).mul piBounds).neg := by
    convert RationalInterval.add_mem hx
      (RationalInterval.neg_mem (RationalInterval.mul_mem (RationalInterval.mem_point (2 * k)) pi_mem)) using 1
    push_cast
    ring
  cases reflect
  · exact hJ
  · exact RationalInterval.add_mem pi_mem (RationalInterval.neg_mem hJ)

def reducedSin (n : ℕ) (I : Interval) (k : ℤ) (reflect : Bool) : Interval := sin n (reduce I k reflect)
def reducedCos (n : ℕ) (I : Interval) (k : ℤ) (reflect : Bool) : Interval :=
  if reflect then (cos n (reduce I k reflect)).neg else cos n (reduce I k reflect)

theorem reducedSin_mem (n : ℕ) {I : Interval} {x : ℝ} (hx : x ∈ I) (k : ℤ) (reflect : Bool) :
    Real.sin x ∈ reducedSin n I k reflect := by
  have h := sin_mem n (reduce_mem hx k reflect)
  cases reflect <;> simpa only [reducedSin, Bool.false_eq_true, if_false, if_true,
    Real.sin_pi_sub, Real.sin_sub_int_mul_two_pi] using h

theorem reducedCos_mem (n : ℕ) {I : Interval} {x : ℝ} (hx : x ∈ I) (k : ℤ) (reflect : Bool) :
    Real.cos x ∈ reducedCos n I k reflect := by
  have h := cos_mem n (reduce_mem hx k reflect)
  cases reflect
  · simpa only [reducedCos, Bool.false_eq_true, if_false, Real.cos_sub_int_mul_two_pi] using h
  · have h' := RationalInterval.neg_mem h
    simpa only [reducedCos, if_true, Real.cos_pi_sub, Real.cos_sub_int_mul_two_pi, neg_neg] using h'

end ABCFlow.TrigInterval
