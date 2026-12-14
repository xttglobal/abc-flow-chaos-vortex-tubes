/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledSecondVariationalChecker

/-! An exact sign-dispatched implementation of integer interval multiplication.
Input normalization makes equality unconditional, including malformed intervals.
This changes computation only; it does not widen any interval or weaken a test. -/
set_option autoImplicit false
set_option maxHeartbeats 20000000
namespace ABCFlow.ScaledIntervalSignMul
open ScaledInterval

def normalize (I : ScaledInterval) : ScaledInterval :=
  ⟨min I.lo I.hi, max I.lo I.hi⟩

theorem normalize_ordered (I : ScaledInterval) :
    (normalize I).lo ≤ (normalize I).hi := min_le_max

theorem mul_normalize (I J : ScaledInterval) :
    (normalize I).mul (normalize J) = I.mul J := by
  rcases I with ⟨a, b⟩
  rcases J with ⟨c, d⟩
  rcases le_total a b with h | h <;> rcases le_total c d with k | k
  all_goals simp only [normalize, min_eq_left h, max_eq_right h,
    min_eq_right h, max_eq_left h, min_eq_left k, max_eq_right k,
    min_eq_right k, max_eq_left k, ScaledInterval.mul]
  all_goals congr 1 <;> simp only [min_comm, min_left_comm, max_comm, max_left_comm]

def orderedMul (I J : ScaledInterval) : ScaledInterval :=
  if 0 ≤ I.lo then
    if 0 ≤ J.lo then ⟨I.lo * J.lo, I.hi * J.hi⟩
    else if J.hi ≤ 0 then ⟨I.hi * J.lo, I.lo * J.hi⟩
    else ⟨I.hi * J.lo, I.hi * J.hi⟩
  else if I.hi ≤ 0 then
    if 0 ≤ J.lo then ⟨I.lo * J.hi, I.hi * J.lo⟩
    else if J.hi ≤ 0 then ⟨I.hi * J.hi, I.lo * J.lo⟩
    else ⟨I.lo * J.hi, I.lo * J.lo⟩
  else
    if 0 ≤ J.lo then ⟨I.lo * J.hi, I.hi * J.hi⟩
    else if J.hi ≤ 0 then ⟨I.hi * J.lo, I.lo * J.lo⟩
    else ⟨min (I.lo * J.hi) (I.hi * J.lo), max (I.lo * J.lo) (I.hi * J.hi)⟩

theorem orderedMul_eq (I J : ScaledInterval) (hI : I.lo ≤ I.hi) (hJ : J.lo ≤ J.hi) :
    orderedMul I J = I.mul J := by
  rcases I with ⟨a, b⟩
  rcases J with ⟨c, d⟩
  dsimp at hI hJ
  unfold orderedMul ScaledInterval.mul
  dsimp only
  split_ifs
  all_goals congr 1 <;> simp only [min_def, max_def]
  all_goals split_ifs <;> nlinarith

def mul (I J : ScaledInterval) : ScaledInterval := orderedMul (normalize I) (normalize J)

theorem mul_eq (I J : ScaledInterval) : mul I J = I.mul J := by
  rw [mul, orderedMul_eq _ _ (normalize_ordered _) (normalize_ordered _), mul_normalize]

/-- Preserve the original operation on malformed inputs; use signs on ordered inputs. -/
def guardedMul (I J : ScaledInterval) : ScaledInterval :=
  if I.lo ≤ I.hi ∧ J.lo ≤ J.hi then orderedMul I J else I.mul J

theorem guardedMul_eq (I J : ScaledInterval) : guardedMul I J = I.mul J := by
  unfold guardedMul
  split_ifs with h
  · exact orderedMul_eq I J h.1 h.2
  · rfl

end ABCFlow.ScaledIntervalSignMul

namespace ABCFlow.ScaledInterval
abbrev signMul (I J : ScaledInterval) : ScaledInterval := ScaledIntervalSignMul.guardedMul I J
theorem signMul_eq (I J : ScaledInterval) : I.signMul J = I.mul J := ScaledIntervalSignMul.guardedMul_eq I J
end ABCFlow.ScaledInterval
namespace ABCFlow.ScaledRecurrenceSign
open ScaledJetChecker

namespace Position
def sinStep (S C : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    (C k i).signMul (velocity S C (n - k) i))).mul (ScaledInterval.point 1)

def cosStep (S C : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ((ScaledInterval.sumRange (n + 1) (fun k =>
    (S k i).signMul (velocity S C (n - k) i))).neg).mul (ScaledInterval.point 1)

def Valid (P d : ℕ) (S C : Table) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep S C n i).Included (S (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep S C n i).Included (C (n + 1) i) (d * d * (n + 1)) d

/-- The order loop of `Valid` as a `List.range` fold. Deciding `Valid` through
this instead of through `Finset.decidableBAll` avoids reducing the `Finset`,
`Multiset` and `Quot` machinery once per order. The decided proposition is
unchanged: `validBool_iff` proves the two equivalent. -/
def validBool (P d : ℕ) (S C : Table) : Bool :=
  (List.range P).all fun n => decide (∀ i : Fin 3,
    (sinStep S C n i).Included (S (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep S C n i).Included (C (n + 1) i) (d * d * (n + 1)) d)

theorem validBool_iff (P d : ℕ) (S C : Table) : validBool P d S C = true ↔ Valid P d S C := by
  simp only [validBool, Valid, List.all_eq_true, List.mem_range, Finset.mem_range,
    decide_eq_true_eq]

instance (P d : ℕ) (S C : Table) : Decidable (Valid P d S C) :=
  decidable_of_iff _ (validBool_iff P d S C)

theorem valid_iff (P d : ℕ) (S C : Table) :
    ScaledJetChecker.Valid P d S C ↔ Valid P d S C := by
  simp only [Valid, ScaledJetChecker.Valid, sinStep, ScaledJetChecker.sinStep, cosStep, ScaledJetChecker.cosStep,
    ScaledInterval.signMul_eq]
end Position

namespace Variation
def sinStep (S C DS DC : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    ((DC k i).signMul (velocity S C (n - k) i)).add
      ((C k i).signMul (velocity DS DC (n - k) i)))).mul (ScaledInterval.point 1)

def cosStep (S C DS DC : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ((ScaledInterval.sumRange (n + 1) (fun k =>
    ((DS k i).signMul (velocity S C (n - k) i)).add
      ((S k i).signMul (velocity DS DC (n - k) i)))).neg).mul (ScaledInterval.point 1)

def Valid (P d : ℕ) (S C DS DC : Table) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep S C DS DC n i).Included (DS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep S C DS DC n i).Included (DC (n + 1) i) (d * d * (n + 1)) d

/-- The order loop of `Valid` as a `List.range` fold. Deciding `Valid` through
this instead of through `Finset.decidableBAll` avoids reducing the `Finset`,
`Multiset` and `Quot` machinery once per order. The decided proposition is
unchanged: `validBool_iff` proves the two equivalent. -/
def validBool (P d : ℕ) (S C DS DC : Table) : Bool :=
  (List.range P).all fun n => decide (∀ i : Fin 3,
    (sinStep S C DS DC n i).Included (DS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep S C DS DC n i).Included (DC (n + 1) i) (d * d * (n + 1)) d)

theorem validBool_iff (P d : ℕ) (S C DS DC : Table) : validBool P d S C DS DC = true ↔ Valid P d S C DS DC := by
  simp only [validBool, Valid, List.all_eq_true, List.mem_range, Finset.mem_range,
    decide_eq_true_eq]

instance (P d : ℕ) (S C DS DC : Table) : Decidable (Valid P d S C DS DC) :=
  decidable_of_iff _ (validBool_iff P d S C DS DC)

theorem valid_iff (P d : ℕ) (S C DS DC : Table) :
    ScaledVariationalChecker.Valid P d S C DS DC ↔ Valid P d S C DS DC := by
  simp only [Valid, ScaledVariationalChecker.Valid, sinStep, ScaledVariationalChecker.sinStep, cosStep, ScaledVariationalChecker.cosStep,
    ScaledInterval.signMul_eq]
end Variation

namespace Hessian
def sinStep (S C AS AC BS BC QS QC : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    ((((QC k i).signMul (velocity S C (n - k) i)).add
      ((BC k i).signMul (velocity AS AC (n - k) i))).add
      ((AC k i).signMul (velocity BS BC (n - k) i))).add
      ((C k i).signMul (velocity QS QC (n - k) i)))).mul (ScaledInterval.point 1)

def cosStep (S C AS AC BS BC QS QC : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ((ScaledInterval.sumRange (n + 1) (fun k =>
    ((((QS k i).signMul (velocity S C (n - k) i)).add
      ((BS k i).signMul (velocity AS AC (n - k) i))).add
      ((AS k i).signMul (velocity BS BC (n - k) i))).add
      ((S k i).signMul (velocity QS QC (n - k) i)))).neg).mul (ScaledInterval.point 1)

def Valid (P d : ℕ) (S C AS AC BS BC QS QC : Table) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep S C AS AC BS BC QS QC n i).Included (QS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep S C AS AC BS BC QS QC n i).Included (QC (n + 1) i) (d * d * (n + 1)) d

/-- The order loop of `Valid` as a `List.range` fold. Deciding `Valid` through
this instead of through `Finset.decidableBAll` avoids reducing the `Finset`,
`Multiset` and `Quot` machinery once per order. The decided proposition is
unchanged: `validBool_iff` proves the two equivalent. -/
def validBool (P d : ℕ) (S C AS AC BS BC QS QC : Table) : Bool :=
  (List.range P).all fun n => decide (∀ i : Fin 3,
    (sinStep S C AS AC BS BC QS QC n i).Included (QS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep S C AS AC BS BC QS QC n i).Included (QC (n + 1) i) (d * d * (n + 1)) d)

theorem validBool_iff (P d : ℕ) (S C AS AC BS BC QS QC : Table) : validBool P d S C AS AC BS BC QS QC = true ↔ Valid P d S C AS AC BS BC QS QC := by
  simp only [validBool, Valid, List.all_eq_true, List.mem_range, Finset.mem_range,
    decide_eq_true_eq]

instance (P d : ℕ) (S C AS AC BS BC QS QC : Table) : Decidable (Valid P d S C AS AC BS BC QS QC) :=
  decidable_of_iff _ (validBool_iff P d S C AS AC BS BC QS QC)

theorem valid_iff (P d : ℕ) (S C AS AC BS BC QS QC : Table) :
    ScaledSecondVariationalChecker.Valid P d S C AS AC BS BC QS QC ↔ Valid P d S C AS AC BS BC QS QC := by
  simp only [Valid, ScaledSecondVariationalChecker.Valid, sinStep, ScaledSecondVariationalChecker.sinStep, cosStep, ScaledSecondVariationalChecker.cosStep,
    ScaledInterval.signMul_eq]
end Hessian

end ABCFlow.ScaledRecurrenceSign
