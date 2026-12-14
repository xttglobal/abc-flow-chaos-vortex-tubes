/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JetChecker
import ABCFlow.VariationalJets
import ABCFlow.TrigInterval

/-!
# Rational enclosures of the actual differentiated Taylor coefficients

The tables enclose the spatial derivative in every direction from a supplied
box. Each convolution includes both product-rule terms. The endpoint and
whole-time-interval enclosures include the proved derivative-series tail.
-/

set_option autoImplicit false

namespace ABCFlow.VariationalChecker

open TimeJets JetChecker

def sinStep (S C DS DC : Table) (n : ℕ) (i : Fin 3) : Interval :=
  (RationalInterval.sum (Finset.range (n + 1)) (fun k =>
    ((DC k i).mul (velocity S C (n - k) i)).add
      ((C k i).mul (velocity DS DC (n - k) i)))).divNat (n + 1)

def cosStep (S C DS DC : Table) (n : ℕ) (i : Fin 3) : Interval :=
  ((RationalInterval.sum (Finset.range (n + 1)) (fun k =>
    ((DS k i).mul (velocity S C (n - k) i)).add
      ((S k i).mul (velocity DS DC (n - k) i)))).neg).divNat (n + 1)

def Valid (P : ℕ) (S C DS DC : Table) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep S C DS DC n i).Included (DS (n + 1) i) ∧
      (cosStep S C DS DC n i).Included (DC (n + 1) i)

instance (P : ℕ) (S C DS DC : Table) : Decidable (Valid P S C DS DC) := by
  unfold Valid
  infer_instance

def check (P : ℕ) (S C DS DC : Table) : Bool := decide (Valid P S C DS DC)

theorem valid_of_check {P : ℕ} {S C DS DC : Table} (h : check P S C DS DC = true) :
    Valid P S C DS DC := of_decide_eq_true h

theorem variations_mem {P : ℕ} {S C DS DC : Table}
    (h : JetChecker.Valid P S C) (hd : Valid P S C DS DC) (x u : Space)
    (hS : ∀ i, Real.sin (x i) ∈ S 0 i) (hC : ∀ i, Real.cos (x i) ∈ C 0 i)
    (hDS : ∀ i, Real.cos (x i) * u i ∈ DS 0 i)
    (hDC : ∀ i, -Real.sin (x i) * u i ∈ DC 0 i) :
    ∀ n ≤ P, ∀ i, sinVariation n x u i ∈ DS n i ∧ cosVariation n x u i ∈ DC n i := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn i
    cases n with
    | zero => simpa only [sinVariation_zero, cosVariation_zero] using And.intro (hDS i) (hDC i)
    | succ n =>
      have hj := JetChecker.jets_mem h x hS hC
      have hv (k : ℕ) (hk : k ≤ n) (j : Fin 3) : velocityJet k x j ∈ velocity S C k j :=
        RationalInterval.add_mem (hj k (by omega) (sinIndex j)).1
          (hj k (by omega) (cosIndex j)).2
      have hdv (k : ℕ) (hk : k ≤ n) (j : Fin 3) :
          velocityVariation k x u j ∈ velocity DS DC k j :=
        RationalInterval.add_mem (ih k (by omega) (by omega) (sinIndex j)).1
          (ih k (by omega) (by omega) (cosIndex j)).2
      have hs := (hd n (Finset.mem_range.mpr (by omega)) i).1
      have hc := (hd n (Finset.mem_range.mpr (by omega)) i).2
      constructor
      · apply RationalInterval.mem_of_included hs
        rw [sin_variation_recurrence, ← Nat.cast_add_one]
        unfold sinStep
        apply RationalInterval.divNat_mem
        apply RationalInterval.sum_mem
        intro k hk
        have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
        exact RationalInterval.add_mem
          (RationalInterval.mul_mem (ih k (by omega) (by omega) i).2
            (hv (n - k) (Nat.sub_le _ _) i))
          (RationalInterval.mul_mem (hj k (by omega) i).2
            (hdv (n - k) (Nat.sub_le _ _) i))
      · apply RationalInterval.mem_of_included hc
        rw [cos_variation_recurrence, ← Nat.cast_add_one]
        unfold cosStep
        apply RationalInterval.divNat_mem
        apply RationalInterval.neg_mem
        apply RationalInterval.sum_mem
        intro k hk
        have hkn := Nat.le_of_lt_succ (Finset.mem_range.mp hk)
        exact RationalInterval.add_mem
          (RationalInterval.mul_mem (ih k (by omega) (by omega) i).1
            (hv (n - k) (Nat.sub_le _ _) i))
          (RationalInterval.mul_mem (hj k (by omega) i).1
            (hdv (n - k) (Nat.sub_le _ _) i))

theorem coefficient_mem {P : ℕ} {U : Box} {S C DS DC : Table}
    (h : JetChecker.Valid P S C) (hd : Valid P S C DS DC) (x u : Space)
    (hU : ∀ i, u i ∈ U i)
    (hS : ∀ i, Real.sin (x i) ∈ S 0 i) (hC : ∀ i, Real.cos (x i) ∈ C 0 i)
    (hDS : ∀ i, Real.cos (x i) * u i ∈ DS 0 i)
    (hDC : ∀ i, -Real.sin (x i) * u i ∈ DC 0 i)
    {n : ℕ} (hn : n ≤ P + 1) (i : Fin 3) :
    fderiv ℝ (fun y => TimeTaylor.coefficient n y i) x u ∈ position U DS DC n i := by
  cases n with
  | zero => simpa only [TimeTaylor.coefficient_zero, (hasFDerivAt_apply i x).fderiv,
      ContinuousLinearMap.proj_apply, position] using hU i
  | succ n =>
    rw [position_variation_recurrence, ← Nat.cast_add_one]
    unfold position
    apply RationalInterval.divNat_mem
    exact RationalInterval.add_mem
      (variations_mem h hd x u hS hC hDS hDC n (by omega) (sinIndex i)).1
      (variations_mem h hd x u hS hC hDS hDC n (by omega) (cosIndex i)).2

def polynomial (n : ℕ) (U : Box) (DS DC : Table) (T : Interval) (i : Fin 3) : Interval :=
  RationalInterval.sum (Finset.range (n + 1)) (fun k => (T.pow k).mul (position U DS DC k i))

theorem polynomial_mem {P : ℕ} {U : Box} {S C DS DC : Table}
    (h : JetChecker.Valid P S C) (hd : Valid P S C DS DC) (x u : Space)
    (hU : ∀ i, u i ∈ U i)
    (hS : ∀ i, Real.sin (x i) ∈ S 0 i) (hC : ∀ i, Real.cos (x i) ∈ C 0 i)
    (hDS : ∀ i, Real.cos (x i) * u i ∈ DS 0 i)
    (hDC : ∀ i, -Real.sin (x i) * u i ∈ DC 0 i)
    {n : ℕ} (hn : n ≤ P + 1) {T : Interval} {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    (∑ k ∈ Finset.range (n + 1),
      t ^ k * fderiv ℝ (fun y => TimeTaylor.coefficient k y i) x u) ∈ polynomial n U DS DC T i := by
  apply RationalInterval.sum_mem
  intro k hk
  exact RationalInterval.mul_mem (RationalInterval.pow_mem ht k)
    (coefficient_mem h hd x u hU hS hC hDS hDC
      ((Nat.le_of_lt_succ (Finset.mem_range.mp hk)).trans hn) i)

def boxMagnitude (U : Box) : ℚ :=
  max (TrigInterval.magnitude (U 0)) (max (TrigInterval.magnitude (U 1)) (TrigInterval.magnitude (U 2)))

theorem magnitude_nonneg (I : Interval) : 0 ≤ TrigInterval.magnitude I :=
  (abs_nonneg _).trans (le_max_left _ _)

theorem boxMagnitude_nonneg (U : Box) : 0 ≤ boxMagnitude U :=
  (magnitude_nonneg _).trans (le_max_left _ _)

theorem norm_le_boxMagnitude {U : Box} {u : Space} (hu : ∀ i, u i ∈ U i) :
    ‖u‖ ≤ (boxMagnitude U : ℝ) := by
  apply (pi_norm_le_iff_of_nonneg (by exact_mod_cast boxMagnitude_nonneg U)).mpr
  intro i
  apply (TrigInterval.abs_le_magnitude (hu i)).trans
  change (TrigInterval.magnitude (U i) : ℝ) ≤ (boxMagnitude U : ℝ)
  exact_mod_cast (show TrigInterval.magnitude (U i) ≤ boxMagnitude U by
    fin_cases i
    · exact le_max_left _ _
    · exact (le_max_left _ _).trans (le_max_right _ _)
    · exact (le_max_right _ _).trans (le_max_right _ _))

def remainderRadius (n : ℕ) (U : Box) (T : Interval) : ℚ :=
  (2 * TrigInterval.magnitude T) ^ (n + 1) / (1 - 2 * TrigInterval.magnitude T) * boxMagnitude U

theorem remainder_le {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2)
    {t : ℝ} (ht : t ∈ T) {U : Box} {u : Space} (hu : ∀ i, u i ∈ U i) (n : ℕ) :
    (2 * |t|) ^ (n + 1) / (1 - 2 * |t|) * ‖u‖ ≤ (remainderRadius n U T : ℝ) := by
  have htB := TrigInterval.abs_le_magnitude ht
  have hT' : (TrigInterval.magnitude T : ℝ) < 1 / 2 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1 / 2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  have hmag : 0 ≤ (TrigInterval.magnitude T : ℝ) := by exact_mod_cast magnitude_nonneg T
  have hden : 0 < 1 - 2 * (TrigInterval.magnitude T : ℝ) := by linarith
  unfold remainderRadius
  push_cast
  apply mul_le_mul _ (norm_le_boxMagnitude hu) (norm_nonneg _) (by positivity)
  exact div_le_div₀ (by positivity)
    (pow_le_pow_left₀ (by positivity) (by linarith) _) hden (by linarith)

def step (n : ℕ) (U : Box) (DS DC : Table) (T : Interval) (i : Fin 3) : Interval :=
  (polynomial n U DS DC T i).pad (remainderRadius n U T)

/-- The rational enclosure includes the derivative of the actual flow on
every point and every input direction satisfying the supplied intervals. -/
theorem step_mem {P : ℕ} {U : Box} {S C DS DC : Table}
    (h : JetChecker.check P S C = true) (hd : check P S C DS DC = true) (x u : Space)
    (hU : ∀ i, u i ∈ U i)
    (hS : ∀ i, Real.sin (x i) ∈ S 0 i) (hC : ∀ i, Real.cos (x i) ∈ C 0 i)
    (hDS : ∀ i, Real.cos (x i) * u i ∈ DS 0 i)
    (hDC : ∀ i, -Real.sin (x i) * u i ∈ DC 0 i)
    {n : ℕ} (hn : n ≤ P + 1) {T : Interval} (hT : TrigInterval.magnitude T < 1 / 2)
    {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    fderiv ℝ (coverFlow t) x u i ∈ step n U DS DC T i := by
  apply RationalInterval.pad_mem
    (polynomial_mem (JetChecker.valid_of_check h) (valid_of_check hd) x u hU hS hC hDS hDC hn ht i)
  have hT' : (TrigInterval.magnitude T : ℝ) < 1 / 2 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1 / 2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  exact (TimeTaylor.coverFlow_fderiv_apply_error n x u i
    ((TrigInterval.abs_le_magnitude ht).trans_lt hT')).trans (remainder_le hT ht hU n)

end ABCFlow.VariationalChecker
