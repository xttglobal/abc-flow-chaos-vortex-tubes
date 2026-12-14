/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledJetChecker

/-!
Integer evaluation of position and spatial-variation Taylor polynomials.
Coefficients have their original division by the time index. A common
denominator eliminates rational normalization inside the polynomial sum.
-/

set_option autoImplicit false

namespace ABCFlow.ScaledPolynomial

open ScaledJetChecker

def coefficient (X : JetChecker.Box) (S C : Table) : ℕ → Fin 3 → ScaledInterval
  | 0, i => ScaledInterval.ofRational (X i)
  | k + 1, i => (velocity S C k i).mul (ScaledInterval.point 1)

def coefficientScale (X : JetChecker.Box) (d : ℕ) : ℕ → Fin 3 → ℕ
  | 0, i => ScaledInterval.rationalScale (X i)
  | k + 1, _ => d * (k + 1)

theorem coefficientScale_pos (X : JetChecker.Box) {d : ℕ} (hd : 0 < d)
    (k : ℕ) (i : Fin 3) : 0 < coefficientScale X d k i := by
  cases k with
  | zero => exact ScaledInterval.rationalScale_pos _
  | succ k => exact Nat.mul_pos hd (Nat.succ_pos k)

theorem coefficient_toRational (X : JetChecker.Box) (S C : Table)
    {d : ℕ} (hd : 0 < d) (k : ℕ) (i : Fin 3) :
    (coefficient X S C k i).toRational (coefficientScale X d k i) =
      JetChecker.position X (rationalTable d S) (rationalTable d C) k i := by
  cases k with
  | zero => exact ScaledInterval.toRational_ofRational _
  | succ k =>
    rw [coefficient, coefficientScale, ScaledInterval.toRational_divNat _ hd (Nat.succ_pos k),
      velocity_toRational, JetChecker.position]

def denominator (n : ℕ) (X : JetChecker.Box) (d e : ℕ) (i : Fin 3) : ℕ :=
  ScaledInterval.rationalScale (X i) * (d * n.factorial * e ^ n)

theorem denominator_pos (n : ℕ) (X : JetChecker.Box) {d e : ℕ}
    (hd : 0 < d) (he : 0 < e) (i : Fin 3) : 0 < denominator n X d e i := by
  exact Nat.mul_pos (ScaledInterval.rationalScale_pos _)
    (Nat.mul_pos (Nat.mul_pos hd (Nat.factorial_pos n)) (pow_pos he n))

theorem termScale_dvd (X : JetChecker.Box) (d e : ℕ) {k n : ℕ}
    (hkn : k ≤ n) (i : Fin 3) :
    coefficientScale X d k i * e ^ k ∣ denominator n X d e i := by
  cases k with
  | zero => simp [coefficientScale, denominator]
  | succ k =>
    exact dvd_mul_of_dvd_right
      (Nat.mul_dvd_mul (Nat.mul_dvd_mul_left d (Nat.dvd_factorial (Nat.succ_pos k) hkn))
        (pow_dvd_pow e hkn)) _

def polynomial (n : ℕ) (X : JetChecker.Box) (S C : Table) (d : ℕ)
    (T : ScaledInterval) (e : ℕ) (i : Fin 3) : ScaledInterval :=
  ScaledInterval.sumRange (n + 1) (fun k =>
    ((coefficient X S C k i).mul (T.pow k)).rescale
      (denominator n X d e i / (coefficientScale X d k i * e ^ k)))

theorem polynomial_toRational (n : ℕ) (X : JetChecker.Box) (S C : Table)
    {d e : ℕ} (hd : 0 < d) (T : ScaledInterval) (he : 0 < e) (i : Fin 3) :
    (polynomial n X S C d T e i).toRational (denominator n X d e i) =
      JetChecker.polynomial n X (rationalTable d S) (rationalTable d C) (T.toRational e) i := by
  rw [polynomial, ScaledInterval.sumRange_eq, ScaledInterval.toRational_sum, JetChecker.polynomial]
  have h : ∀ k ∈ Finset.range (n + 1),
      (((coefficient X S C k i).mul (T.pow k)).rescale
        (denominator n X d e i / (coefficientScale X d k i * e ^ k))).toRational
          (denominator n X d e i) =
      (JetChecker.position X (rationalTable d S) (rationalTable d C) k i).mul
        ((T.toRational e).pow k) := by
    intro k hk
    have hkn : k ≤ n := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
    rw [ScaledInterval.toRational_rescale_dvd _
      (Nat.mul_pos (coefficientScale_pos X hd k i) (pow_pos he k))
      (denominator_pos n X hd he i) (termScale_dvd X d e hkn i),
      ScaledInterval.toRational_mul _ _ (coefficientScale_pos X hd k i) (pow_pos he k),
      coefficient_toRational X S C hd, ScaledInterval.toRational_pow T he]
  unfold RationalInterval.sum
  congr 1
  · exact Finset.sum_congr rfl (fun k hk => congrArg RationalInterval.lo (h k hk))
  · exact Finset.sum_congr rfl (fun k hk => congrArg RationalInterval.hi (h k hk))

theorem interval_mul_comm (I J : RationalInterval) : I.mul J = J.mul I := by
  unfold RationalInterval.mul
  congr 1 <;> simp only [mul_comm, min_comm, min_left_comm, max_comm, max_left_comm]

theorem variational_polynomial_eq (n : ℕ) (X : JetChecker.Box) (S C : JetChecker.Table)
    (T : RationalInterval) (i : Fin 3) :
    VariationalChecker.polynomial n X S C T i = JetChecker.polynomial n X S C T i := by
  simp only [VariationalChecker.polynomial, JetChecker.polynomial, interval_mul_comm (T.pow _)]

def paddedScale (n : ℕ) (X : JetChecker.Box) (d : ℕ) (T : RationalInterval)
    (i : Fin 3) (r : ℚ) : ℕ :=
  denominator n X d (ScaledInterval.rationalScale T) i * r.den

def padded (n : ℕ) (X : JetChecker.Box) (S C : Table) (d : ℕ)
    (T : RationalInterval) (i : Fin 3) (r : ℚ) : ScaledInterval :=
  (polynomial n X S C d (ScaledInterval.ofRational T) (ScaledInterval.rationalScale T) i).padRational
    (denominator n X d (ScaledInterval.rationalScale T) i) r

theorem padded_toRational (n : ℕ) (X : JetChecker.Box) (S C : Table)
    {d : ℕ} (hd : 0 < d) (T : RationalInterval) (i : Fin 3) (r : ℚ) :
    (padded n X S C d T i r).toRational (paddedScale n X d T i r) =
      (JetChecker.polynomial n X (rationalTable d S) (rationalTable d C) T i).pad r := by
  rw [padded, paddedScale, ScaledInterval.toRational_padRational _
    (denominator_pos n X hd (ScaledInterval.rationalScale_pos T) i),
    polynomial_toRational n X S C hd _ (ScaledInterval.rationalScale_pos T),
    ScaledInterval.toRational_ofRational]

theorem padded_included_iff (n : ℕ) (X : JetChecker.Box) (S C : Table)
    {d : ℕ} (hd : 0 < d) (T : RationalInterval) (i : Fin 3) (r : ℚ) (J : RationalInterval) :
    ((JetChecker.polynomial n X (rationalTable d S) (rationalTable d C) T i).pad r).Included J ↔
      (padded n X S C d T i r).Included (ScaledInterval.ofRational J)
        (paddedScale n X d T i r) (ScaledInterval.rationalScale J) := by
  rw [← padded_toRational n X S C hd]
  exact ScaledInterval.included_rational_iff _
    (Nat.mul_pos (denominator_pos n X hd (ScaledInterval.rationalScale_pos T) i) (Rat.pos r)) J

theorem step_included_iff (n : ℕ) (X : JetChecker.Box) (S C : Table)
    {d : ℕ} (hd : 0 < d) (T : RationalInterval) (i : Fin 3) (J : RationalInterval) :
    (JetChecker.step n X (rationalTable d S) (rationalTable d C) T i).Included J ↔
      (padded n X S C d T i (JetChecker.remainderRadius n T)).Included
        (ScaledInterval.ofRational J) (paddedScale n X d T i (JetChecker.remainderRadius n T))
        (ScaledInterval.rationalScale J) :=
  padded_included_iff n X S C hd T i _ J

theorem variational_step_included_iff (n : ℕ) (U : JetChecker.Box) (S C : Table)
    {d : ℕ} (hd : 0 < d) (T : RationalInterval) (i : Fin 3) (J : RationalInterval) :
    (VariationalChecker.step n U (rationalTable d S) (rationalTable d C) T i).Included J ↔
      (padded n U S C d T i (VariationalChecker.remainderRadius n U T)).Included
        (ScaledInterval.ofRational J)
        (paddedScale n U d T i (VariationalChecker.remainderRadius n U T))
        (ScaledInterval.rationalScale J) := by
  rw [VariationalChecker.step, variational_polynomial_eq]
  exact padded_included_iff n U S C hd T i _ J

theorem hessian_step_included_iff (n : ℕ) (U V : JetChecker.Box) (S C : Table)
    {d : ℕ} (hd : 0 < d) (T : RationalInterval) (i : Fin 3) (J : RationalInterval) :
    (SecondVariationalChecker.step n U V (rationalTable d S) (rationalTable d C) T i).Included J ↔
      (padded n (fun _ => RationalInterval.point 0) S C d T i
        (SecondVariationalChecker.remainderRadius n U V T)).Included
        (ScaledInterval.ofRational J)
        (paddedScale n (fun _ => RationalInterval.point 0) d T i
          (SecondVariationalChecker.remainderRadius n U V T))
        (ScaledInterval.rationalScale J) := by
  rw [SecondVariationalChecker.step, SecondVariationalChecker.polynomial, variational_polynomial_eq]
  exact padded_included_iff n _ S C hd T i _ J

end ABCFlow.ScaledPolynomial
