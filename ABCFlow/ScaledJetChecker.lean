/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledInterval
import ABCFlow.SecondVariationalChecker

/-! Exact integer counterparts of the position and spatial-variation recurrences. -/

set_option autoImplicit false

namespace ABCFlow.ScaledJetChecker

abbrev Table := ℕ → Fin 3 → ScaledInterval
abbrev Box := Fin 3 → ScaledInterval

def arrayTable (a : Array Box) : Table := fun n => a[n]?.getD (fun _ => ⟨0, 0⟩)

def rationalTable (d : ℕ) (S : Table) : JetChecker.Table := fun n i => (S n i).toRational d

def velocity (S C : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (S n (TimeJets.sinIndex i)).add (C n (TimeJets.cosIndex i))

theorem velocity_toRational (S C : Table) (d n : ℕ) (i : Fin 3) :
    (velocity S C n i).toRational d =
      JetChecker.velocity (rationalTable d S) (rationalTable d C) n i := by
  exact ScaledInterval.toRational_add _ _ _

def sinStep (S C : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    (C k i).mul (velocity S C (n - k) i))).mul (ScaledInterval.point 1)

def cosStep (S C : Table) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ((ScaledInterval.sumRange (n + 1) (fun k =>
    (S k i).mul (velocity S C (n - k) i))).neg).mul (ScaledInterval.point 1)

theorem sinStep_toRational (S C : Table) {d : ℕ} (hd : 0 < d) (n : ℕ) (i : Fin 3) :
    (sinStep S C n i).toRational (d * d * (n + 1)) =
      JetChecker.sinStep (rationalTable d S) (rationalTable d C) n i := by
  simp only [sinStep, JetChecker.sinStep,
    ScaledInterval.toRational_divNat _ (Nat.mul_pos hd hd) (Nat.succ_pos n),
    ScaledInterval.sumRange_eq, ScaledInterval.toRational_sum, ScaledInterval.toRational_mul _ _ hd hd,
    velocity_toRational, rationalTable]

theorem cosStep_toRational (S C : Table) {d : ℕ} (hd : 0 < d) (n : ℕ) (i : Fin 3) :
    (cosStep S C n i).toRational (d * d * (n + 1)) =
      JetChecker.cosStep (rationalTable d S) (rationalTable d C) n i := by
  simp only [cosStep, JetChecker.cosStep,
    ScaledInterval.toRational_divNat _ (Nat.mul_pos hd hd) (Nat.succ_pos n),
    ScaledInterval.toRational_neg, ScaledInterval.sumRange_eq, ScaledInterval.toRational_sum,
    ScaledInterval.toRational_mul _ _ hd hd, velocity_toRational, rationalTable]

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

theorem valid_iff (P : ℕ) {d : ℕ} (hd : 0 < d) (S C : Table) :
    JetChecker.Valid P (rationalTable d S) (rationalTable d C) ↔ Valid P d S C := by
  unfold JetChecker.Valid Valid
  constructor <;> intro h n hn i
  · have hi := h n hn i
    rw [← sinStep_toRational S C hd, ← cosStep_toRational S C hd] at hi
    exact ⟨(ScaledInterval.included_iff _ _ (by positivity) hd).mp hi.1,
      (ScaledInterval.included_iff _ _ (by positivity) hd).mp hi.2⟩
  · have hi := h n hn i
    rw [← sinStep_toRational S C hd, ← cosStep_toRational S C hd]
    exact ⟨(ScaledInterval.included_iff _ _ (by positivity) hd).mpr hi.1,
      (ScaledInterval.included_iff _ _ (by positivity) hd).mpr hi.2⟩

end ABCFlow.ScaledJetChecker
