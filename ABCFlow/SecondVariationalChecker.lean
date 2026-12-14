/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SecondVariationalJets
import ABCFlow.VariationalChecker

/-! # Rational enclosures of the actual second variations -/

set_option autoImplicit false

namespace ABCFlow.SecondVariationalChecker

open TimeJets JetChecker

def sinStep (S C AS AC BS BC QS QC : Table) (n : ℕ) (i : Fin 3) : Interval :=
  (RationalInterval.sum (Finset.range (n + 1)) (fun k =>
    ((((QC k i).mul (velocity S C (n - k) i)).add
      ((BC k i).mul (velocity AS AC (n - k) i))).add
      ((AC k i).mul (velocity BS BC (n - k) i))).add
      ((C k i).mul (velocity QS QC (n - k) i)))).divNat (n + 1)

def cosStep (S C AS AC BS BC QS QC : Table) (n : ℕ) (i : Fin 3) : Interval :=
  ((RationalInterval.sum (Finset.range (n + 1)) (fun k =>
    ((((QS k i).mul (velocity S C (n - k) i)).add
      ((BS k i).mul (velocity AS AC (n - k) i))).add
      ((AS k i).mul (velocity BS BC (n - k) i))).add
      ((S k i).mul (velocity QS QC (n - k) i)))).neg).divNat (n + 1)

def Valid (P : ℕ) (S C AS AC BS BC QS QC : Table) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep S C AS AC BS BC QS QC n i).Included (QS (n + 1) i) ∧
      (cosStep S C AS AC BS BC QS QC n i).Included (QC (n + 1) i)

instance (P : ℕ) (S C AS AC BS BC QS QC : Table) : Decidable (Valid P S C AS AC BS BC QS QC) := by
  unfold Valid
  infer_instance

theorem variations_mem {P : ℕ} {S C AS AC BS BC QS QC : Table}
    (h : Valid P S C AS AC BS BC QS QC) (x u v : Space)
    (hJ : ∀ n ≤ P, ∀ i, sinJet n x i ∈ S n i ∧ cosJet n x i ∈ C n i)
    (hA : ∀ n ≤ P, ∀ i, sinVariation n x u i ∈ AS n i ∧ cosVariation n x u i ∈ AC n i)
    (hB : ∀ n ≤ P, ∀ i, sinVariation n x v i ∈ BS n i ∧ cosVariation n x v i ∈ BC n i)
    (hQS : ∀ i, -Real.sin (x i) * u i * v i ∈ QS 0 i)
    (hQC : ∀ i, -Real.cos (x i) * u i * v i ∈ QC 0 i) :
    ∀ n ≤ P, ∀ i, sinSecondVariation n x u v i ∈ QS n i ∧ cosSecondVariation n x u v i ∈ QC n i := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn i
    cases n with
    | zero => simpa only [sinSecondVariation_zero, cosSecondVariation_zero] using And.intro (hQS i) (hQC i)
    | succ n =>
      have hj (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityJet k x i ∈ velocity S C k i :=
        RationalInterval.add_mem (hJ k (by omega) (sinIndex i)).1 (hJ k (by omega) (cosIndex i)).2
      have ha (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityVariation k x u i ∈ velocity AS AC k i :=
        RationalInterval.add_mem (hA k (by omega) (sinIndex i)).1 (hA k (by omega) (cosIndex i)).2
      have hb (k : ℕ) (hk : k ≤ n) (i : Fin 3) : velocityVariation k x v i ∈ velocity BS BC k i :=
        RationalInterval.add_mem (hB k (by omega) (sinIndex i)).1 (hB k (by omega) (cosIndex i)).2
      have hq (k : ℕ) (hk : k ≤ n) (i : Fin 3) :
          velocitySecondVariation k x u v i ∈ velocity QS QC k i :=
        RationalInterval.add_mem (ih k (by omega) (by omega) (sinIndex i)).1
          (ih k (by omega) (by omega) (cosIndex i)).2
      constructor
      · apply RationalInterval.mem_of_included (h n (Finset.mem_range.mpr (by omega)) i).1
        rw [sin_second_variation_recurrence, ← Nat.cast_add_one]
        unfold sinStep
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
        rw [cos_second_variation_recurrence, ← Nat.cast_add_one]
        unfold cosStep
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

theorem coefficient_mem {P : ℕ} {QS QC : Table} (x u v : Space)
    (hQ : ∀ n ≤ P, ∀ i, sinSecondVariation n x u v i ∈ QS n i ∧ cosSecondVariation n x u v i ∈ QC n i)
    {n : ℕ} (hn : n ≤ P + 1) (i : Fin 3) :
    TimeTaylor.secondCoefficient n x u v i ∈ position (fun _ => RationalInterval.point 0) QS QC n i := by
  cases n with
  | zero => simpa only [position_second_variation_zero, position, Rat.cast_zero] using RationalInterval.mem_point 0
  | succ n =>
    rw [position_second_variation_recurrence, ← Nat.cast_add_one]
    unfold position
    apply RationalInterval.divNat_mem
    exact RationalInterval.add_mem (hQ n (by omega) (sinIndex i)).1 (hQ n (by omega) (cosIndex i)).2

def polynomial (n : ℕ) (QS QC : Table) (T : Interval) (i : Fin 3) : Interval :=
  VariationalChecker.polynomial n (fun _ => RationalInterval.point 0) QS QC T i

theorem polynomial_mem {P : ℕ} {QS QC : Table} (x u v : Space)
    (hQ : ∀ n ≤ P, ∀ i, sinSecondVariation n x u v i ∈ QS n i ∧ cosSecondVariation n x u v i ∈ QC n i)
    {n : ℕ} (hn : n ≤ P + 1) {T : Interval} {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    (∑ k ∈ Finset.range (n + 1), t ^ k * TimeTaylor.secondCoefficient k x u v i) ∈ polynomial n QS QC T i := by
  apply RationalInterval.sum_mem
  intro k hk
  exact RationalInterval.mul_mem (RationalInterval.pow_mem ht k)
    (coefficient_mem x u v hQ ((Nat.le_of_lt_succ (Finset.mem_range.mp hk)).trans hn) i)

def remainderRadius (n : ℕ) (U V : Box) (T : Interval) : ℚ :=
  let r := 2 * TrigInterval.magnitude T
  r ^ (n + 1) * ((n + 1 : ℚ) / (1 - r) + r / (1 - r) ^ 2) *
    (VariationalChecker.boxMagnitude U * VariationalChecker.boxMagnitude V)

theorem remainder_le {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2)
    {t : ℝ} (ht : t ∈ T) {U V : Box} {u v : Space}
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (n : ℕ) :
    TimeTaylor.secondTail n (2 * |t|) * (‖u‖ * ‖v‖) ≤ (remainderRadius n U V T : ℝ) := by
  have hT' : (TrigInterval.magnitude T : ℝ) < 1 / 2 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1 / 2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  have hm : (0 : ℝ) ≤ VariationalChecker.boxMagnitude U := by
    exact_mod_cast VariationalChecker.boxMagnitude_nonneg U
  have hmag : (0 : ℝ) ≤ TrigInterval.magnitude T := by
    exact_mod_cast VariationalChecker.magnitude_nonneg T
  have htail := TimeTaylor.secondTail_mono n (by positivity : 0 ≤ 2 * |t|)
    (mul_le_mul_of_nonneg_left (TrigInterval.abs_le_magnitude ht) (by norm_num)) (by linarith : 2 * (TrigInterval.magnitude T : ℝ) < 1)
  unfold remainderRadius
  push_cast
  exact mul_le_mul htail
    (mul_le_mul (VariationalChecker.norm_le_boxMagnitude hu) (VariationalChecker.norm_le_boxMagnitude hv)
      (norm_nonneg _) hm) (by positivity) (TimeTaylor.secondTail_nonneg n (by positivity) (by linarith))

def step (n : ℕ) (U V : Box) (QS QC : Table) (T : Interval) (i : Fin 3) : Interval :=
  (polynomial n QS QC T i).pad (remainderRadius n U V T)

/-- The output contains the actual flow Hessian for all supplied states,
directions, and physical times in the interval. -/
theorem step_mem {P : ℕ} {QS QC : Table} (x u v : Space)
    (hQ : ∀ n ≤ P, ∀ i, sinSecondVariation n x u v i ∈ QS n i ∧ cosSecondVariation n x u v i ∈ QC n i)
    {U V : Box} (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i)
    {n : ℕ} (hn : n ≤ P + 1) {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2)
    {t : ℝ} (ht : t ∈ T) (i : Fin 3) : flowHessian t x u v i ∈ step n U V QS QC T i := by
  apply RationalInterval.pad_mem (polynomial_mem x u v hQ hn ht i)
  have hT' : (TrigInterval.magnitude T : ℝ) < 1 / 2 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1 / 2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  exact (TimeTaylor.coverFlow_hessian_apply_error n x u v i
    ((TrigInterval.abs_le_magnitude ht).trans_lt hT')).trans (remainder_le hT ht hu hv n)

end ABCFlow.SecondVariationalChecker
