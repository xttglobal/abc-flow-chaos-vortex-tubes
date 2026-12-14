/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledVariationalChecker

/-! Integer checks equivalent to the four-term second-variation recurrences. -/

set_option autoImplicit false

namespace ABCFlow.ScaledSecondVariationalChecker

open ScaledJetChecker

def sinStep (S C AS AC BS BC QS QC : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    ((((QC k i).mul (velocity S C (n - k) i)).add
      ((BC k i).mul (velocity AS AC (n - k) i))).add
      ((AC k i).mul (velocity BS BC (n - k) i))).add
      ((C k i).mul (velocity QS QC (n - k) i)))).mul (ScaledInterval.point 1)

def cosStep (S C AS AC BS BC QS QC : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ((ScaledInterval.sumRange (n + 1) (fun k =>
    ((((QS k i).mul (velocity S C (n - k) i)).add
      ((BS k i).mul (velocity AS AC (n - k) i))).add
      ((AS k i).mul (velocity BS BC (n - k) i))).add
      ((S k i).mul (velocity QS QC (n - k) i)))).neg).mul (ScaledInterval.point 1)

theorem sinStep_toRational (S C AS AC BS BC QS QC : Table) {d : ℕ} (hd : 0 < d)
    (n : ℕ) (i : Fin 3) :
    (sinStep S C AS AC BS BC QS QC n i).toRational (d * d * (n + 1)) =
      SecondVariationalChecker.sinStep (rationalTable d S) (rationalTable d C)
        (rationalTable d AS) (rationalTable d AC) (rationalTable d BS) (rationalTable d BC)
        (rationalTable d QS) (rationalTable d QC) n i := by
  simp only [sinStep, SecondVariationalChecker.sinStep,
    ScaledInterval.toRational_divNat _ (Nat.mul_pos hd hd) (Nat.succ_pos n),
    ScaledInterval.sumRange_eq, ScaledInterval.toRational_sum, ScaledInterval.toRational_add,
    ScaledInterval.toRational_mul _ _ hd hd, velocity_toRational, rationalTable]

theorem cosStep_toRational (S C AS AC BS BC QS QC : Table) {d : ℕ} (hd : 0 < d)
    (n : ℕ) (i : Fin 3) :
    (cosStep S C AS AC BS BC QS QC n i).toRational (d * d * (n + 1)) =
      SecondVariationalChecker.cosStep (rationalTable d S) (rationalTable d C)
        (rationalTable d AS) (rationalTable d AC) (rationalTable d BS) (rationalTable d BC)
        (rationalTable d QS) (rationalTable d QC) n i := by
  simp only [cosStep, SecondVariationalChecker.cosStep,
    ScaledInterval.toRational_divNat _ (Nat.mul_pos hd hd) (Nat.succ_pos n),
    ScaledInterval.toRational_neg, ScaledInterval.sumRange_eq, ScaledInterval.toRational_sum, ScaledInterval.toRational_add,
    ScaledInterval.toRational_mul _ _ hd hd, velocity_toRational, rationalTable]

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

theorem valid_iff (P : ℕ) {d : ℕ} (hd : 0 < d) (S C AS AC BS BC QS QC : Table) :
    SecondVariationalChecker.Valid P (rationalTable d S) (rationalTable d C)
      (rationalTable d AS) (rationalTable d AC) (rationalTable d BS) (rationalTable d BC)
      (rationalTable d QS) (rationalTable d QC) ↔ Valid P d S C AS AC BS BC QS QC := by
  unfold SecondVariationalChecker.Valid Valid
  constructor <;> intro h n hn i
  · have hi := h n hn i
    rw [← sinStep_toRational S C AS AC BS BC QS QC hd,
      ← cosStep_toRational S C AS AC BS BC QS QC hd] at hi
    exact ⟨(ScaledInterval.included_iff _ _ (by positivity) hd).mp hi.1,
      (ScaledInterval.included_iff _ _ (by positivity) hd).mp hi.2⟩
  · have hi := h n hn i
    rw [← sinStep_toRational S C AS AC BS BC QS QC hd,
      ← cosStep_toRational S C AS AC BS BC QS QC hd]
    exact ⟨(ScaledInterval.included_iff _ _ (by positivity) hd).mpr hi.1,
      (ScaledInterval.included_iff _ _ (by positivity) hd).mpr hi.2⟩

end ABCFlow.ScaledSecondVariationalChecker
