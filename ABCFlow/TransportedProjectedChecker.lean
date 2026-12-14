/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TransportedSecondVariationalChecker
import ABCFlow.TransportedThirdVariationalChecker
import ABCFlow.TransportedSpatialError
import ABCFlow.FunctionalCenteredShooting

/-! Project each signed time coefficient before the polynomial interval sum.
The coefficient boxes may already have lost correlations; this rule does not
recover them. Tails use the proved L1-row bound for coordinate sup norms.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.TransportedProjectedChecker
open JetChecker TimeJets TimeTaylor

def polynomial (n : ℕ) (a : RationalVector) (C : Table) (T : Interval) : Interval :=
  RationalInterval.sum (Finset.range (n+1))
    (fun k => (T.pow k).mul (rationalRowBox a (C k)))

def step (n : ℕ) (a : RationalVector) (C : Table) (T : Interval) (E : ℚ) : Interval :=
  (polynomial n a C T).pad (rowMagnitude a * E)

theorem polynomial_mem (n : ℕ) (a : RationalVector) (c : ℕ → Space)
    {C : Table} (hc : ∀ k ≤ n, ∀ i, c k i ∈ C k i)
    {T : Interval} {t : ℝ} (ht : t ∈ T) :
    rationalRow a (∑ k ∈ Finset.range (n+1), t^k • c k) ∈ polynomial n a C T := by
  simp only [map_sum, map_smul, smul_eq_mul]
  apply RationalInterval.sum_mem
  intro k hk
  exact RationalInterval.mul_mem (RationalInterval.pow_mem ht k)
    (rationalRowBox_mem a (hc k (Nat.le_of_lt_succ (Finset.mem_range.mp hk))))

/-- A coordinatewise remainder gives a projected remainder with no
Euclidean-norm substitution and no positivity assumption hidden in the pad. -/
theorem step_mem (n : ℕ) (a : RationalVector) (c : ℕ → Space) (y : Space)
    {C : Table} (hc : ∀ k ≤ n, ∀ i, c k i ∈ C k i)
    {T : Interval} {t : ℝ} (ht : t ∈ T) {E : ℚ}
    (he : ∀ i, |y i - ∑ k ∈ Finset.range (n+1), t^k * c k i| ≤ (E : ℝ)) :
    rationalRow a y ∈ step n a C T E := by
  have hE : 0 ≤ (E : ℝ) := (abs_nonneg _).trans (he 0)
  have hn : ‖y - ∑ k ∈ Finset.range (n+1), t^k • c k‖ ≤ (E : ℝ) := by
    apply (pi_norm_le_iff_of_nonneg hE).mpr
    intro i
    simpa only [Pi.sub_apply, Finset.sum_apply, Pi.smul_apply, smul_eq_mul,
      Real.norm_eq_abs] using he i
  apply RationalInterval.pad_mem (polynomial_mem n a c hc ht)
  rw [← map_sub]
  have ha : 0 ≤ (rowMagnitude a : ℝ) := by exact_mod_cast rowMagnitude_nonneg a
  exact (rationalRow_sup_abs_le a _).trans
    (by simpa only [Rat.cast_mul] using mul_le_mul_of_nonneg_left hn ha)

private theorem time_abs_lt {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) : |t| < 1/2 := by
  have hh : (TrigInterval.magnitude T : ℝ) < ((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
  norm_num at hh
  exact (TrigInterval.abs_le_magnitude ht).trans_lt hh

def secondStep (n : ℕ) (a : RationalVector) (U V Z : Box)
    (QS QC : Table) (T : Interval) : Interval :=
  step n a (position Z QS QC) T
    (TransportedSecondVariationalChecker.remainderRadius n U V Z T)

theorem second_step_mem {P : ℕ} {QS QC : Table} (x u v z : Space) (a : RationalVector)
    (hQ : ∀ k ≤ P, ∀ i, sinTransportedSecond k x u v z i ∈ QS k i ∧
      cosTransportedSecond k x u v z i ∈ QC k i)
    {U V Z : Box} (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hz : ∀ i, z i ∈ Z i)
    {n : ℕ} (hn : n ≤ P+1) {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) :
    rationalRow a (transportedSecondImage t x u v z) ∈ secondStep n a U V Z QS QC T := by
  refine step_mem n a (fun k i => transportedSecondCoefficient k x u v z i)
    (transportedSecondImage t x u v z) ?_ ht ?_
  · intro k hk i
    exact TransportedSecondVariationalChecker.coefficient_mem x u v z hQ hz (hk.trans hn) i
  · intro i
    exact (transportedSecondImage_error n x u v z i (time_abs_lt hT ht)).trans
      (TransportedSecondVariationalChecker.remainder_le hT ht hu hv hz n)

def thirdStep (n : ℕ) (a : RationalVector) (U V W Huv Huw Hvw Q : Box)
    (TS TC : Table) (T : Interval) : Interval :=
  step n a (position Q TS TC) T
    (TransportedThirdVariationalChecker.remainderRadius n U V W Huv Huw Hvw Q T)

theorem third_step_mem {P : ℕ} {TS TC : Table} (x u v w huv huw hvw q : Space)
    (a : RationalVector)
    (hQ : ∀ k ≤ P, ∀ i, sinTransportedThird k x u v w huv huw hvw q i ∈ TS k i ∧
      cosTransportedThird k x u v w huv huw hvw q i ∈ TC k i)
    {U V W Huv Huw Hvw Q : Box}
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hw : ∀ i, w i ∈ W i)
    (hhuv : ∀ i, huv i ∈ Huv i) (hhuw : ∀ i, huw i ∈ Huw i)
    (hhvw : ∀ i, hvw i ∈ Hvw i) (hq : ∀ i, q i ∈ Q i)
    {n : ℕ} (hn : n ≤ P+1) {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) :
    rationalRow a (transportedThirdImage t x u v w huv huw hvw q) ∈
      thirdStep n a U V W Huv Huw Hvw Q TS TC T := by
  refine step_mem n a (fun k i => transportedThirdCoefficient k x u v w huv huw hvw q i)
    (transportedThirdImage t x u v w huv huw hvw q) ?_ ht ?_
  · intro k hk i
    exact TransportedThirdVariationalChecker.coefficient_mem x u v w huv huw hvw q
      hQ hq (hk.trans hn) i
  · intro i
    exact (transportedThirdImage_error n x u v w huv huw hvw q i (time_abs_lt hT ht)).trans
      (TransportedThirdVariationalChecker.remainder_le hT ht hu hv hw hhuv hhuw hhvw hq n)

end ABCFlow.TransportedProjectedChecker

