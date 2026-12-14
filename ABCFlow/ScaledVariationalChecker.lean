/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledJetChecker

/-! Integer checks equivalent to the first-variation rational recurrences. -/

set_option autoImplicit false

namespace ABCFlow.ScaledVariationalChecker

open ScaledJetChecker

def sinStep (S C DS DC : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    ((DC k i).mul (velocity S C (n - k) i)).add
      ((C k i).mul (velocity DS DC (n - k) i)))).mul (ScaledInterval.point 1)

def cosStep (S C DS DC : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ((ScaledInterval.sumRange (n + 1) (fun k =>
    ((DS k i).mul (velocity S C (n - k) i)).add
      ((S k i).mul (velocity DS DC (n - k) i)))).neg).mul (ScaledInterval.point 1)

theorem sinStep_toRational (S C DS DC : Table) {d : ℕ} (hd : 0 < d) (n : ℕ) (i : Fin 3) :
    (sinStep S C DS DC n i).toRational (d * d * (n + 1)) =
      VariationalChecker.sinStep (rationalTable d S) (rationalTable d C)
        (rationalTable d DS) (rationalTable d DC) n i := by
  simp only [sinStep, VariationalChecker.sinStep,
    ScaledInterval.toRational_divNat _ (Nat.mul_pos hd hd) (Nat.succ_pos n),
    ScaledInterval.sumRange_eq, ScaledInterval.toRational_sum, ScaledInterval.toRational_add,
    ScaledInterval.toRational_mul _ _ hd hd, velocity_toRational, rationalTable]

theorem cosStep_toRational (S C DS DC : Table) {d : ℕ} (hd : 0 < d) (n : ℕ) (i : Fin 3) :
    (cosStep S C DS DC n i).toRational (d * d * (n + 1)) =
      VariationalChecker.cosStep (rationalTable d S) (rationalTable d C)
        (rationalTable d DS) (rationalTable d DC) n i := by
  simp only [cosStep, VariationalChecker.cosStep,
    ScaledInterval.toRational_divNat _ (Nat.mul_pos hd hd) (Nat.succ_pos n),
    ScaledInterval.toRational_neg, ScaledInterval.sumRange_eq, ScaledInterval.toRational_sum, ScaledInterval.toRational_add,
    ScaledInterval.toRational_mul _ _ hd hd, velocity_toRational, rationalTable]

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

theorem valid_iff (P : ℕ) {d : ℕ} (hd : 0 < d) (S C DS DC : Table) :
    VariationalChecker.Valid P (rationalTable d S) (rationalTable d C)
      (rationalTable d DS) (rationalTable d DC) ↔ Valid P d S C DS DC := by
  unfold VariationalChecker.Valid Valid
  constructor <;> intro h n hn i
  · have hi := h n hn i
    rw [← sinStep_toRational S C DS DC hd, ← cosStep_toRational S C DS DC hd] at hi
    exact ⟨(ScaledInterval.included_iff _ _ (by positivity) hd).mp hi.1,
      (ScaledInterval.included_iff _ _ (by positivity) hd).mp hi.2⟩
  · have hi := h n hn i
    rw [← sinStep_toRational S C DS DC hd, ← cosStep_toRational S C DS DC hd]
    exact ⟨(ScaledInterval.included_iff _ _ (by positivity) hd).mpr hi.1,
      (ScaledInterval.included_iff _ _ (by positivity) hd).mpr hi.2⟩

end ABCFlow.ScaledVariationalChecker
