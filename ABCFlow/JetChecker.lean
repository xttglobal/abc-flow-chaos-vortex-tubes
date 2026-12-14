/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RationalInterval
import ABCFlow.UniformTaylor

/-!
# A rational checker for ABC Taylor coefficient tables

The supplied tables may be rounded outwards. Acceptance requires each row
to include the exact rational interval convolution of earlier rows. The
soundness theorem connects every accepted row to the actual ABC flow,
provided the initial sine and cosine intervals have been proved.
-/

namespace ABCFlow.JetChecker

open TimeJets

abbrev Interval := RationalInterval
abbrev Table := ℕ → Fin 3 → Interval
abbrev Box := Fin 3 → Interval

def velocity (S C : Table) (n : ℕ) (i : Fin 3) : Interval :=
  (S n (sinIndex i)).add (C n (cosIndex i))

def sinStep (S C : Table) (n : ℕ) (i : Fin 3) : Interval :=
  (RationalInterval.sum (Finset.range (n + 1)) (fun k =>
    (C k i).mul (velocity S C (n - k) i))).divNat (n + 1)

def cosStep (S C : Table) (n : ℕ) (i : Fin 3) : Interval :=
  ((RationalInterval.sum (Finset.range (n + 1)) (fun k =>
    (S k i).mul (velocity S C (n - k) i))).neg).divNat (n + 1)

def Valid (P : ℕ) (S C : Table) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep S C n i).Included (S (n + 1) i) ∧
      (cosStep S C n i).Included (C (n + 1) i)

instance (P : ℕ) (S C : Table) : Decidable (Valid P S C) := by unfold Valid; infer_instance

def check (P : ℕ) (S C : Table) : Bool := decide (Valid P S C)

theorem valid_of_check {P : ℕ} {S C : Table} (h : check P S C = true) : Valid P S C :=
  of_decide_eq_true h

/-- The soundness result is about the real sine and cosine jets, and uses
no assumed numerical verdict. The Boolean check is reducible in Lean. -/
theorem jets_mem {P : ℕ} {S C : Table} (h : Valid P S C) (x : Space)
    (hS : ∀ i, Real.sin (x i) ∈ S 0 i) (hC : ∀ i, Real.cos (x i) ∈ C 0 i) :
    ∀ n ≤ P, ∀ i, sinJet n x i ∈ S n i ∧ cosJet n x i ∈ C n i := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn i
    cases n with
    | zero => simpa only [sinJet_zero, cosJet_zero] using And.intro (hS i) (hC i)
    | succ n =>
      have hv (k : ℕ) (hk : k ≤ n) (j : Fin 3) : velocityJet k x j ∈ velocity S C k j :=
        RationalInterval.add_mem (ih k (by omega) (by omega) (sinIndex j)).1
          (ih k (by omega) (by omega) (cosIndex j)).2
      have hs := (h n (Finset.mem_range.mpr (by omega)) i).1
      have hc := (h n (Finset.mem_range.mpr (by omega)) i).2
      constructor
      · apply RationalInterval.mem_of_included hs
        rw [sin_recurrence, ← Nat.cast_add_one]
        unfold sinStep
        apply RationalInterval.divNat_mem
        apply RationalInterval.sum_mem
        intro k hk
        have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
        exact RationalInterval.mul_mem (ih k (by omega) (by omega) i).2
          (hv (n - k) (Nat.sub_le _ _) i)
      · apply RationalInterval.mem_of_included hc
        rw [cos_recurrence, ← Nat.cast_add_one]
        unfold cosStep
        apply RationalInterval.divNat_mem
        apply RationalInterval.neg_mem
        apply RationalInterval.sum_mem
        intro k hk
        have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
        exact RationalInterval.mul_mem (ih k (by omega) (by omega) i).1
          (hv (n - k) (Nat.sub_le _ _) i)

def position (X : Box) (S C : Table) : ℕ → Fin 3 → Interval
  | 0, i => X i
  | n + 1, i => (velocity S C n i).divNat (n + 1)

theorem coefficient_mem {P : ℕ} {X : Box} {S C : Table} (h : Valid P S C) (x : Space)
    (hX : ∀ i, x i ∈ X i)
    (hS : ∀ i, Real.sin (x i) ∈ S 0 i) (hC : ∀ i, Real.cos (x i) ∈ C 0 i)
    {n : ℕ} (hn : n ≤ P + 1) (i : Fin 3) :
    TimeTaylor.coefficient n x i ∈ position X S C n i := by
  cases n with
  | zero => simpa only [TimeTaylor.coefficient_zero, position] using hX i
  | succ n =>
    rw [position_recurrence, ← Nat.cast_add_one]
    unfold position
    apply RationalInterval.divNat_mem
    exact RationalInterval.add_mem (jets_mem h x hS hC n (by omega) (sinIndex i)).1
      (jets_mem h x hS hC n (by omega) (cosIndex i)).2

def polynomial (n : ℕ) (X : Box) (S C : Table) (T : Interval) (i : Fin 3) : Interval :=
  RationalInterval.sum (Finset.range (n + 1)) (fun k => (position X S C k i).mul (T.pow k))

theorem polynomial_mem {P : ℕ} {X : Box} {S C : Table} (h : Valid P S C) (x : Space)
    (hX : ∀ i, x i ∈ X i)
    (hS : ∀ i, Real.sin (x i) ∈ S 0 i) (hC : ∀ i, Real.cos (x i) ∈ C 0 i)
    {n : ℕ} (hn : n ≤ P + 1) {T : Interval} {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    TimeTaylor.polynomial n x t i ∈ polynomial n X S C T i := by
  unfold TimeTaylor.polynomial polynomial
  apply RationalInterval.sum_mem
  intro k hk
  apply RationalInterval.mul_mem
  · exact coefficient_mem h x hX hS hC ((Nat.le_of_lt_succ (Finset.mem_range.mp hk)).trans hn) i
  · exact RationalInterval.pow_mem ht k

def remainderRadius (n : ℕ) (T : Interval) : ℚ :=
  2 ^ (n + 1) / (n + 1) * (max 0 T.hi) ^ (n + 1)

def step (n : ℕ) (X : Box) (S C : Table) (T : Interval) (i : Fin 3) : Interval :=
  (polynomial n X S C T i).pad (remainderRadius n T)

/-- A checked table plus proved initial trigonometric enclosures gives a
whole-step enclosure of the actual flow. The remainder bound is global. -/
theorem step_mem {P : ℕ} {X : Box} {S C : Table} (h : check P S C = true) (x : Space)
    (hX : ∀ i, x i ∈ X i)
    (hS : ∀ i, Real.sin (x i) ∈ S 0 i) (hC : ∀ i, Real.cos (x i) ∈ C 0 i)
    {n : ℕ} (hn : n ≤ P + 1) {T : Interval} {t : ℝ} (ht : t ∈ T) (ht0 : 0 ≤ t)
    (i : Fin 3) : coverFlow t x i ∈ step n X S C T i := by
  apply RationalInterval.pad_mem (polynomial_mem (valid_of_check h) x hX hS hC hn ht i)
  apply (coverFlow_uniform_taylor_error n x i ht0).trans
  change (2 : ℝ) ^ (n + 1) / (n + 1) * t ^ (n + 1) ≤
    ((2 ^ (n + 1) / (n + 1) * (max 0 T.hi) ^ (n + 1) : ℚ) : ℝ)
  push_cast
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact pow_le_pow_left₀ ht0 (ht.2.trans (le_max_right _ _)) _

end ABCFlow.JetChecker
