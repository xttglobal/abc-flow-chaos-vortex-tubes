/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledPolynomial
import ABCFlow.TransportedProjectedChecker

/-! Exact integer evaluation of signed projected zero-initial polynomials.
Projection is performed on each coefficient before the time product and sum.
Padding and the incoming higher-jet carry remain in their original order. -/
set_option autoImplicit false

namespace ABCFlow.ScaledProjectedPolynomial
open ScaledJetChecker

def zeroBox : JetChecker.Box := fun _ => RationalInterval.point 0

def rowBox (A : Fin 3 → ℤ) (B : Fin 3 → ScaledInterval) : ScaledInterval :=
  (((ScaledInterval.point (A 0)).mul (B 0)).add
    ((ScaledInterval.point (A 1)).mul (B 1))).add
    ((ScaledInterval.point (A 2)).mul (B 2))

theorem rowBox_eq (A : Fin 3 → ℤ) (B : Fin 3 → ScaledInterval) :
    rowBox A B = ScaledInterval.sum Finset.univ
      (fun i => (ScaledInterval.point (A i)).mul (B i)) := by
  simp [rowBox, ScaledInterval.sum, ScaledInterval.add, Fin.sum_univ_three, add_assoc]

theorem rowBox_toRational (A : Fin 3 → ℤ) (B : Fin 3 → ScaledInterval)
    {r d : ℕ} (hr : 0 < r) (hd : 0 < d) :
    (rowBox A B).toRational (r*d) =
      rationalRowBox (fun i => (A i : ℚ)/(r : ℚ)) (fun i => (B i).toRational d) := by
  rw [rowBox_eq, ScaledInterval.toRational_sum]
  unfold rationalRowBox
  congr 1
  funext i
  rw [ScaledInterval.toRational_mul _ _ hr hd, ScaledInterval.toRational_point]

def coefficientScale (d k : ℕ) : ℕ :=
  ScaledPolynomial.coefficientScale zeroBox d k 0

theorem coefficientScale_eq (d k : ℕ) (i : Fin 3) :
    ScaledPolynomial.coefficientScale zeroBox d k i = coefficientScale d k := by
  cases k <;> rfl

theorem coefficient_toRational (A : Fin 3 → ℤ) (S C : Table)
    {r d : ℕ} (hr : 0 < r) (hd : 0 < d) (k : ℕ) :
    (rowBox A (ScaledPolynomial.coefficient zeroBox S C k)).toRational
      (r * coefficientScale d k) =
    rationalRowBox (fun i => (A i : ℚ)/(r : ℚ))
      (JetChecker.position zeroBox (rationalTable d S) (rationalTable d C) k) := by
  have hq : 0 < coefficientScale d k :=
    ScaledPolynomial.coefficientScale_pos zeroBox hd k 0
  rw [rowBox_toRational A _ hr hq]
  congr 1
  funext i
  rw [← coefficientScale_eq d k i, ScaledPolynomial.coefficient_toRational _ _ _ hd]

def denominator (n r d e : ℕ) : ℕ :=
  r * ScaledPolynomial.denominator n zeroBox d e 0

theorem denominator_pos (n : ℕ) {r d e : ℕ}
    (hr : 0 < r) (hd : 0 < d) (he : 0 < e) : 0 < denominator n r d e :=
  Nat.mul_pos hr (ScaledPolynomial.denominator_pos n zeroBox hd he 0)

theorem termScale_dvd (r d e : ℕ) {k n : ℕ} (hkn : k ≤ n) :
    e^k * (r * coefficientScale d k) ∣ denominator n r d e := by
  have h := Nat.mul_dvd_mul_left r (ScaledPolynomial.termScale_dvd zeroBox d e hkn 0)
  simpa only [denominator, coefficientScale, mul_assoc, mul_left_comm, mul_comm] using h

def polynomial (n : ℕ) (A : Fin 3 → ℤ) (r : ℕ) (S C : Table)
    (d : ℕ) (T : ScaledInterval) (e : ℕ) : ScaledInterval :=
  ScaledInterval.sumRange (n+1) (fun k =>
    ((T.pow k).mul (rowBox A (ScaledPolynomial.coefficient zeroBox S C k))).rescale
      (denominator n r d e / (e^k * (r * coefficientScale d k))))

theorem polynomial_toRational (n : ℕ) (A : Fin 3 → ℤ) (S C : Table)
    {r d e : ℕ} (hr : 0 < r) (hd : 0 < d) (T : ScaledInterval) (he : 0 < e) :
    (polynomial n A r S C d T e).toRational (denominator n r d e) =
    TransportedProjectedChecker.polynomial n (fun i => (A i : ℚ)/(r : ℚ))
      (JetChecker.position zeroBox (rationalTable d S) (rationalTable d C))
      (T.toRational e) := by
  rw [polynomial, ScaledInterval.sumRange_eq, ScaledInterval.toRational_sum,
    TransportedProjectedChecker.polynomial]
  have h : ∀ k ∈ Finset.range (n+1),
      (((T.pow k).mul (rowBox A (ScaledPolynomial.coefficient zeroBox S C k))).rescale
        (denominator n r d e / (e^k * (r * coefficientScale d k)))).toRational
        (denominator n r d e) =
      ((T.toRational e).pow k).mul
        (rationalRowBox (fun i => (A i : ℚ)/(r : ℚ))
          (JetChecker.position zeroBox (rationalTable d S) (rationalTable d C) k)) := by
    intro k hk
    have hq : 0 < r * coefficientScale d k :=
      Nat.mul_pos hr (ScaledPolynomial.coefficientScale_pos zeroBox hd k 0)
    rw [ScaledInterval.toRational_rescale_dvd _ (Nat.mul_pos (pow_pos he k) hq)
      (denominator_pos n hr hd he) (termScale_dvd r d e (Nat.le_of_lt_succ (Finset.mem_range.mp hk))),
      ScaledInterval.toRational_mul _ _ (pow_pos he k) hq,
      ScaledInterval.toRational_pow T he, coefficient_toRational A S C hr hd k]
  unfold RationalInterval.sum
  congr 1
  · exact Finset.sum_congr rfl (fun k hk => congrArg RationalInterval.lo (h k hk))
  · exact Finset.sum_congr rfl (fun k hk => congrArg RationalInterval.hi (h k hk))

def addRational (I : ScaledInterval) (d : ℕ) (J : RationalInterval) : ScaledInterval :=
  (I.rescale (ScaledInterval.rationalScale J)).add ((ScaledInterval.ofRational J).rescale d)

theorem addRational_toRational (I : ScaledInterval) {d : ℕ} (hd : 0 < d)
    (J : RationalInterval) :
    (addRational I d J).toRational (d * ScaledInterval.rationalScale J) =
      (I.toRational d).add J := by
  rw [addRational, ScaledInterval.toRational_add,
    ScaledInterval.toRational_rescale I d (ScaledInterval.rationalScale_pos J)]
  have h : ((ScaledInterval.ofRational J).rescale d).toRational
      (d * ScaledInterval.rationalScale J) = J := by
    rw [Nat.mul_comm d, ScaledInterval.toRational_rescale _ _ hd,
      ScaledInterval.toRational_ofRational]
  rw [h]

def endpointScale (d : ℕ) (temporal spatial : ℚ) (carry : RationalInterval) : ℕ :=
  (d * temporal.den * ScaledInterval.rationalScale carry) * spatial.den

def endpoint (I : ScaledInterval) (d : ℕ) (temporal spatial : ℚ)
    (carry : RationalInterval) : ScaledInterval :=
  (addRational (I.padRational d temporal) (d * temporal.den) carry).padRational
    (d * temporal.den * ScaledInterval.rationalScale carry) spatial

theorem endpoint_toRational (I : ScaledInterval) {d : ℕ} (hd : 0 < d)
    (temporal spatial : ℚ) (carry : RationalInterval) :
    (endpoint I d temporal spatial carry).toRational (endpointScale d temporal spatial carry) =
      (((I.toRational d).pad temporal).add carry).pad spatial := by
  rw [endpoint, endpointScale, ScaledInterval.toRational_padRational _
    (Nat.mul_pos (Nat.mul_pos hd (Rat.pos temporal)) (ScaledInterval.rationalScale_pos carry)),
    addRational_toRational _ (Nat.mul_pos hd (Rat.pos temporal)),
    ScaledInterval.toRational_padRational _ hd]

theorem endpoint_included_iff (I : ScaledInterval) {d : ℕ} (hd : 0 < d)
    (temporal spatial : ℚ) (carry J : RationalInterval) :
    ((((I.toRational d).pad temporal).add carry).pad spatial).Included J ↔
    (endpoint I d temporal spatial carry).Included (ScaledInterval.ofRational J)
      (endpointScale d temporal spatial carry) (ScaledInterval.rationalScale J) := by
  rw [← endpoint_toRational I hd temporal spatial carry]
  exact ScaledInterval.included_rational_iff _
    (Nat.mul_pos (Nat.mul_pos (Nat.mul_pos hd (Rat.pos temporal))
      (ScaledInterval.rationalScale_pos carry)) (Rat.pos spatial)) J

end ABCFlow.ScaledProjectedPolynomial

