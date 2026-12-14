/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TransportedThirdVariationalJets
import ABCFlow.ThirdVariationalChecker

/-! The existing eight-term rational recurrence encloses transported cubic
jets with nonzero incoming Hessians and cubic variation. The constant
coefficient and all five remainder contributions are retained. Lower tables
are semantic premises; no numerical or whole-family acceptance is asserted. -/

set_option autoImplicit false

namespace ABCFlow.TransportedThirdVariationalChecker

open TimeJets JetChecker

theorem variations_mem {P : ℕ} {d : ThirdVariationalChecker.Tables}
    (h : ThirdVariationalChecker.Valid P d) (x u v w huv huw hvw q : Space)
    (hJ : ∀ n ≤ P, ∀ i, sinJet n x i ∈ d.S n i ∧ cosJet n x i ∈ d.C n i)
    (hA : ∀ n ≤ P, ∀ i, sinVariation n x u i ∈ d.AS n i ∧ cosVariation n x u i ∈ d.AC n i)
    (hB : ∀ n ≤ P, ∀ i, sinVariation n x v i ∈ d.BS n i ∧ cosVariation n x v i ∈ d.BC n i)
    (hC : ∀ n ≤ P, ∀ i, sinVariation n x w i ∈ d.CS n i ∧ cosVariation n x w i ∈ d.CC n i)
    (hAB : ∀ n ≤ P, ∀ i, sinTransportedSecond n x u v huv i ∈ d.ABS n i ∧
      cosTransportedSecond n x u v huv i ∈ d.ABC n i)
    (hAC : ∀ n ≤ P, ∀ i, sinTransportedSecond n x u w huw i ∈ d.ACS n i ∧
      cosTransportedSecond n x u w huw i ∈ d.ACC n i)
    (hBC : ∀ n ≤ P, ∀ i, sinTransportedSecond n x v w hvw i ∈ d.BCS n i ∧
      cosTransportedSecond n x v w hvw i ∈ d.BCC n i)
    (hTS : ∀ i, -Real.cos (x i)*u i*v i*w i -
      Real.sin (x i)*(huv i*w i + huw i*v i + hvw i*u i) + Real.cos (x i)*q i ∈ d.TS 0 i)
    (hTC : ∀ i, Real.sin (x i)*u i*v i*w i -
      Real.cos (x i)*(huv i*w i + huw i*v i + hvw i*u i) - Real.sin (x i)*q i ∈ d.TC 0 i) :
    ∀ n ≤ P, ∀ i, sinTransportedThird n x u v w huv huw hvw q i ∈ d.TS n i ∧
      cosTransportedThird n x u v w huv huw hvw q i ∈ d.TC n i := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn i
    cases n with
    | zero =>
      simpa only [sinTransportedThird_zero, cosTransportedThird_zero] using And.intro (hTS i) (hTC i)
    | succ n =>
      have hj (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityJet k x i ∈ velocity d.S d.C k i :=
        RationalInterval.add_mem (hJ k (by omega) (sinIndex i)).1 (hJ k (by omega) (cosIndex i)).2
      have ha (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityVariation k x u i ∈ velocity d.AS d.AC k i :=
        RationalInterval.add_mem (hA k (by omega) (sinIndex i)).1 (hA k (by omega) (cosIndex i)).2
      have hb (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityVariation k x v i ∈ velocity d.BS d.BC k i :=
        RationalInterval.add_mem (hB k (by omega) (sinIndex i)).1 (hB k (by omega) (cosIndex i)).2
      have hc (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityVariation k x w i ∈ velocity d.CS d.CC k i :=
        RationalInterval.add_mem (hC k (by omega) (sinIndex i)).1 (hC k (by omega) (cosIndex i)).2
      have hab (k : ℕ) (hk : k ≤ n) (i : Fin 3) :
          velocityTransportedSecond k x u v huv i ∈ velocity d.ABS d.ABC k i := by
        rw [velocityTransportedSecond_eq]
        exact RationalInterval.add_mem (hAB k (by omega) (sinIndex i)).1
          (hAB k (by omega) (cosIndex i)).2
      have hac (k : ℕ) (hk : k ≤ n) (i : Fin 3) :
          velocityTransportedSecond k x u w huw i ∈ velocity d.ACS d.ACC k i := by
        rw [velocityTransportedSecond_eq]
        exact RationalInterval.add_mem (hAC k (by omega) (sinIndex i)).1
          (hAC k (by omega) (cosIndex i)).2
      have hbc (k : ℕ) (hk : k ≤ n) (i : Fin 3) :
          velocityTransportedSecond k x v w hvw i ∈ velocity d.BCS d.BCC k i := by
        rw [velocityTransportedSecond_eq]
        exact RationalInterval.add_mem (hBC k (by omega) (sinIndex i)).1
          (hBC k (by omega) (cosIndex i)).2
      have ht (k : ℕ) (hk : k ≤ n) (i : Fin 3) :
          velocityTransportedThird k x u v w huv huw hvw q i ∈ velocity d.TS d.TC k i := by
        rw [velocityTransportedThird_eq]
        exact RationalInterval.add_mem (ih k (by omega) (by omega) (sinIndex i)).1
          (ih k (by omega) (by omega) (cosIndex i)).2
      constructor
      · apply RationalInterval.mem_of_included (h n (Finset.mem_range.mpr (by omega)) i).1
        rw [sin_transported_third_recurrence, ← Nat.cast_add_one]
        unfold ThirdVariationalChecker.sinStep
        apply RationalInterval.divNat_mem
        apply RationalInterval.sum_mem
        intro k hk
        have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
        exact RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem
          (RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem
            (RationalInterval.mul_mem (ih k (by omega) (by omega) i).2 (hj (n-k) (Nat.sub_le _ _) i))
            (RationalInterval.mul_mem (hBC k (by omega) i).2 (ha (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hAC k (by omega) i).2 (hb (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hC k (by omega) i).2 (hab (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hAB k (by omega) i).2 (hc (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hB k (by omega) i).2 (hac (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hA k (by omega) i).2 (hbc (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hJ k (by omega) i).2 (ht (n-k) (Nat.sub_le _ _) i))
      · apply RationalInterval.mem_of_included (h n (Finset.mem_range.mpr (by omega)) i).2
        rw [cos_transported_third_recurrence, ← Nat.cast_add_one]
        unfold ThirdVariationalChecker.cosStep
        apply RationalInterval.divNat_mem
        apply RationalInterval.neg_mem
        apply RationalInterval.sum_mem
        intro k hk
        have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
        exact RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem
          (RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem
            (RationalInterval.mul_mem (ih k (by omega) (by omega) i).1 (hj (n-k) (Nat.sub_le _ _) i))
            (RationalInterval.mul_mem (hBC k (by omega) i).1 (ha (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hAC k (by omega) i).1 (hb (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hC k (by omega) i).1 (hab (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hAB k (by omega) i).1 (hc (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hB k (by omega) i).1 (hac (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hA k (by omega) i).1 (hbc (n-k) (Nat.sub_le _ _) i)))
            (RationalInterval.mul_mem (hJ k (by omega) i).1 (ht (n-k) (Nat.sub_le _ _) i))

theorem coefficient_mem {P : ℕ} {TS TC : Table} (x u v w huv huw hvw q : Space)
    (hQ : ∀ n ≤ P, ∀ i, sinTransportedThird n x u v w huv huw hvw q i ∈ TS n i ∧
      cosTransportedThird n x u v w huv huw hvw q i ∈ TC n i)
    {Q : Box} (hq : ∀ i, q i ∈ Q i) {n : ℕ} (hn : n ≤ P+1) (i : Fin 3) :
    TimeTaylor.transportedThirdCoefficient n x u v w huv huw hvw q i ∈ position Q TS TC n i := by
  cases n with
  | zero => simpa only [position_transported_third_zero, position] using hq i
  | succ n =>
    rw [position_transported_third_recurrence, velocityTransportedThird_eq, ← Nat.cast_add_one]
    unfold position
    apply RationalInterval.divNat_mem
    exact RationalInterval.add_mem (hQ n (by omega) (sinIndex i)).1
      (hQ n (by omega) (cosIndex i)).2

def polynomial (n : ℕ) (Q : Box) (TS TC : Table) (T : Interval) (i : Fin 3) : Interval :=
  VariationalChecker.polynomial n Q TS TC T i

theorem polynomial_mem {P : ℕ} {TS TC : Table} (x u v w huv huw hvw q : Space)
    (hQ : ∀ n ≤ P, ∀ i, sinTransportedThird n x u v w huv huw hvw q i ∈ TS n i ∧
      cosTransportedThird n x u v w huv huw hvw q i ∈ TC n i)
    {Q : Box} (hq : ∀ i, q i ∈ Q i) {n : ℕ} (hn : n ≤ P+1)
    {T : Interval} {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    (∑ k ∈ Finset.range (n+1), t^k *
      TimeTaylor.transportedThirdCoefficient k x u v w huv huw hvw q i) ∈
        polynomial n Q TS TC T i := by
  apply RationalInterval.sum_mem
  intro k hk
  exact RationalInterval.mul_mem (RationalInterval.pow_mem ht k)
    (coefficient_mem x u v w huv huw hvw q hQ hq
      ((Nat.le_of_lt_succ (Finset.mem_range.mp hk)).trans hn) i)

def remainderRadius (n : ℕ) (U V W Huv Huw Hvw Q : Box) (T : Interval) : ℚ :=
  ThirdVariationalChecker.remainderRadius n U V W T +
    SecondVariationalChecker.remainderRadius n Huv W T +
    SecondVariationalChecker.remainderRadius n V Huw T +
    SecondVariationalChecker.remainderRadius n U Hvw T +
    VariationalChecker.remainderRadius n Q T

theorem remainder_le {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) {U V W Huv Huw Hvw Q : Box} {u v w huv huw hvw q : Space}
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hw : ∀ i, w i ∈ W i)
    (huv_mem : ∀ i, huv i ∈ Huv i) (huw_mem : ∀ i, huw i ∈ Huw i)
    (hvw_mem : ∀ i, hvw i ∈ Hvw i) (hq : ∀ i, q i ∈ Q i) (n : ℕ) :
    TimeTaylor.thirdTail n (2*|t|) * (‖u‖*(‖v‖*‖w‖)) +
      TimeTaylor.secondTail n (2*|t|) * (‖huv‖*‖w‖ + ‖v‖*‖huw‖ + ‖u‖*‖hvw‖) +
      (2*|t|)^(n+1)/(1-2*|t|) * ‖q‖ ≤
        (remainderRadius n U V W Huv Huw Hvw Q T : ℝ) := by
  have h3 := ThirdVariationalChecker.remainder_le hT ht hu hv hw n
  have h21 := SecondVariationalChecker.remainder_le hT ht huv_mem hw n
  have h22 := SecondVariationalChecker.remainder_le hT ht hv huw_mem n
  have h23 := SecondVariationalChecker.remainder_le hT ht hu hvw_mem n
  have h1 := VariationalChecker.remainder_le hT ht hq n
  have hs := add_le_add (add_le_add (add_le_add (add_le_add h3 h21) h22) h23) h1
  simpa only [remainderRadius, Rat.cast_add, mul_add, add_assoc] using hs

def step (n : ℕ) (U V W Huv Huw Hvw Q : Box) (TS TC : Table) (T : Interval)
    (i : Fin 3) : Interval :=
  (polynomial n Q TS TC T i).pad (remainderRadius n U V W Huv Huw Hvw Q T)

/-- Enclosure of the actual transported cubic image, retaining all nonzero
incoming lower and cubic variations. Uniform family conclusions require these
semantic table and direction-box premises at every family point. -/
theorem step_mem {P : ℕ} {TS TC : Table} (x u v w huv huw hvw q : Space)
    (hQ : ∀ n ≤ P, ∀ i, sinTransportedThird n x u v w huv huw hvw q i ∈ TS n i ∧
      cosTransportedThird n x u v w huv huw hvw q i ∈ TC n i)
    {U V W Huv Huw Hvw Q : Box}
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hw : ∀ i, w i ∈ W i)
    (huv_mem : ∀ i, huv i ∈ Huv i) (huw_mem : ∀ i, huw i ∈ Huw i)
    (hvw_mem : ∀ i, hvw i ∈ Hvw i) (hq : ∀ i, q i ∈ Q i)
    {n : ℕ} (hn : n ≤ P+1) {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    TimeTaylor.transportedThirdImage t x u v w huv huw hvw q i ∈
      step n U V W Huv Huw Hvw Q TS TC T i := by
  apply RationalInterval.pad_mem (polynomial_mem x u v w huv huw hvw q hQ hq hn ht i)
  have hT' : (TrigInterval.magnitude T : ℝ) < 1/2 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  exact (TimeTaylor.transportedThirdImage_error n x u v w huv huw hvw q i
    ((TrigInterval.abs_le_magnitude ht).trans_lt hT')).trans
      (remainder_le hT ht hu hv hw huv_mem huw_mem hvw_mem hq n)

end ABCFlow.TransportedThirdVariationalChecker

