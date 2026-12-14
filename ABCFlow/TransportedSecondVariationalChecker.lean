/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TransportedSecondVariationalJets
import ABCFlow.SecondVariationalChecker

/-! The existing four-term finite recurrence validates generalized quadratic
jets. The incoming curvature box is retained in the constant coefficient and
in the first-derivative tail. Lower coefficients are semantic premises. -/

set_option autoImplicit false

namespace ABCFlow.TransportedSecondVariationalChecker

open TimeJets JetChecker

theorem variations_mem {P : ℕ} {S C AS AC BS BC QS QC : Table}
    (h : SecondVariationalChecker.Valid P S C AS AC BS BC QS QC) (x u v z : Space)
    (hJ : ∀ n ≤ P, ∀ i, sinJet n x i ∈ S n i ∧ cosJet n x i ∈ C n i)
    (hA : ∀ n ≤ P, ∀ i, sinVariation n x u i ∈ AS n i ∧ cosVariation n x u i ∈ AC n i)
    (hB : ∀ n ≤ P, ∀ i, sinVariation n x v i ∈ BS n i ∧ cosVariation n x v i ∈ BC n i)
    (hQS : ∀ i, -Real.sin (x i)*u i*v i + Real.cos (x i)*z i ∈ QS 0 i)
    (hQC : ∀ i, -Real.cos (x i)*u i*v i - Real.sin (x i)*z i ∈ QC 0 i) :
    ∀ n ≤ P, ∀ i,
      sinTransportedSecond n x u v z i ∈ QS n i ∧ cosTransportedSecond n x u v z i ∈ QC n i := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn i
    cases n with
    | zero => simpa only [sinTransportedSecond_zero, cosTransportedSecond_zero] using And.intro (hQS i) (hQC i)
    | succ n =>
      have hj (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityJet k x i ∈ velocity S C k i :=
        RationalInterval.add_mem (hJ k (by omega) (sinIndex i)).1 (hJ k (by omega) (cosIndex i)).2
      have ha (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityVariation k x u i ∈ velocity AS AC k i :=
        RationalInterval.add_mem (hA k (by omega) (sinIndex i)).1 (hA k (by omega) (cosIndex i)).2
      have hb (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityVariation k x v i ∈ velocity BS BC k i :=
        RationalInterval.add_mem (hB k (by omega) (sinIndex i)).1 (hB k (by omega) (cosIndex i)).2
      have hq (k : ℕ) (hk : k ≤ n) (i : Fin 3) :
          velocityTransportedSecond k x u v z i ∈ velocity QS QC k i := by
        rw [velocityTransportedSecond_eq]
        exact RationalInterval.add_mem (ih k (by omega) (by omega) (sinIndex i)).1
          (ih k (by omega) (by omega) (cosIndex i)).2
      constructor
      · apply RationalInterval.mem_of_included (h n (Finset.mem_range.mpr (by omega)) i).1
        rw [sin_transported_second_recurrence, ← Nat.cast_add_one]
        unfold SecondVariationalChecker.sinStep
        apply RationalInterval.divNat_mem
        apply RationalInterval.sum_mem
        intro k hk
        have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
        exact RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem
          (RationalInterval.mul_mem (ih k (by omega) (by omega) i).2 (hj (n-k) (Nat.sub_le _ _) i))
          (RationalInterval.mul_mem (hB k (by omega) i).2 (ha (n-k) (Nat.sub_le _ _) i)))
          (RationalInterval.mul_mem (hA k (by omega) i).2 (hb (n-k) (Nat.sub_le _ _) i)))
          (RationalInterval.mul_mem (hJ k (by omega) i).2 (hq (n-k) (Nat.sub_le _ _) i))
      · apply RationalInterval.mem_of_included (h n (Finset.mem_range.mpr (by omega)) i).2
        rw [cos_transported_second_recurrence, ← Nat.cast_add_one]
        unfold SecondVariationalChecker.cosStep
        apply RationalInterval.divNat_mem
        apply RationalInterval.neg_mem
        apply RationalInterval.sum_mem
        intro k hk
        have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
        exact RationalInterval.add_mem (RationalInterval.add_mem (RationalInterval.add_mem
          (RationalInterval.mul_mem (ih k (by omega) (by omega) i).1 (hj (n-k) (Nat.sub_le _ _) i))
          (RationalInterval.mul_mem (hB k (by omega) i).1 (ha (n-k) (Nat.sub_le _ _) i)))
          (RationalInterval.mul_mem (hA k (by omega) i).1 (hb (n-k) (Nat.sub_le _ _) i)))
          (RationalInterval.mul_mem (hJ k (by omega) i).1 (hq (n-k) (Nat.sub_le _ _) i))

theorem coefficient_mem {P : ℕ} {QS QC : Table} (x u v z : Space)
    (hQ : ∀ n ≤ P, ∀ i,
      sinTransportedSecond n x u v z i ∈ QS n i ∧ cosTransportedSecond n x u v z i ∈ QC n i)
    {Z : Box} (hz : ∀ i, z i ∈ Z i) {n : ℕ} (hn : n ≤ P+1) (i : Fin 3) :
    TimeTaylor.transportedSecondCoefficient n x u v z i ∈ position Z QS QC n i := by
  cases n with
  | zero => simpa only [position_transported_second_zero, position] using hz i
  | succ n =>
    rw [position_transported_second_recurrence, velocityTransportedSecond_eq, ← Nat.cast_add_one]
    unfold position
    apply RationalInterval.divNat_mem
    exact RationalInterval.add_mem (hQ n (by omega) (sinIndex i)).1 (hQ n (by omega) (cosIndex i)).2

def polynomial (n : ℕ) (Z : Box) (QS QC : Table) (T : Interval) (i : Fin 3) : Interval :=
  VariationalChecker.polynomial n Z QS QC T i

theorem polynomial_mem {P : ℕ} {QS QC : Table} (x u v z : Space)
    (hQ : ∀ n ≤ P, ∀ i,
      sinTransportedSecond n x u v z i ∈ QS n i ∧ cosTransportedSecond n x u v z i ∈ QC n i)
    {Z : Box} (hz : ∀ i, z i ∈ Z i) {n : ℕ} (hn : n ≤ P+1)
    {T : Interval} {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    (∑ k ∈ Finset.range (n+1), t^k * TimeTaylor.transportedSecondCoefficient k x u v z i) ∈
      polynomial n Z QS QC T i := by
  apply RationalInterval.sum_mem
  intro k hk
  exact RationalInterval.mul_mem (RationalInterval.pow_mem ht k)
    (coefficient_mem x u v z hQ hz ((Nat.le_of_lt_succ (Finset.mem_range.mp hk)).trans hn) i)

def remainderRadius (n : ℕ) (U V Z : Box) (T : Interval) : ℚ :=
  SecondVariationalChecker.remainderRadius n U V T + VariationalChecker.remainderRadius n Z T

theorem remainder_le {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) {U V Z : Box} {u v z : Space}
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hz : ∀ i, z i ∈ Z i) (n : ℕ) :
    TimeTaylor.secondTail n (2*|t|) * (‖u‖*‖v‖) +
      (2*|t|)^(n+1)/(1-2*|t|) * ‖z‖ ≤ (remainderRadius n U V Z T : ℝ) := by
  simpa only [remainderRadius, Rat.cast_add] using add_le_add
    (SecondVariationalChecker.remainder_le hT ht hu hv n) (VariationalChecker.remainder_le hT ht hz n)

def step (n : ℕ) (U V Z : Box) (QS QC : Table) (T : Interval) (i : Fin 3) : Interval :=
  (polynomial n Z QS QC T i).pad (remainderRadius n U V Z T)

/-- This is the actual transported quadratic image, not the pure local
Hessian: its incoming curvature may be nonzero. -/
theorem step_mem {P : ℕ} {QS QC : Table} (x u v z : Space)
    (hQ : ∀ n ≤ P, ∀ i,
      sinTransportedSecond n x u v z i ∈ QS n i ∧ cosTransportedSecond n x u v z i ∈ QC n i)
    {U V Z : Box} (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hz : ∀ i, z i ∈ Z i)
    {n : ℕ} (hn : n ≤ P+1) {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    TimeTaylor.transportedSecondImage t x u v z i ∈ step n U V Z QS QC T i := by
  apply RationalInterval.pad_mem (polynomial_mem x u v z hQ hz hn ht i)
  have hT' : (TrigInterval.magnitude T : ℝ) < 1/2 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  exact (TimeTaylor.transportedSecondImage_error n x u v z i
    ((TrigInterval.abs_le_magnitude ht).trans_lt hT')).trans (remainder_le hT ht hu hv hz n)

end ABCFlow.TransportedSecondVariationalChecker

