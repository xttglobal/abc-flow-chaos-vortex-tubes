/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ThirdVariationalJets
import ABCFlow.SecondVariationalChecker

/-! Rational endpoint enclosures for the actual third spatial derivative.
The recurrence retains every product term and the tail bounds every real
direction in the three supplied boxes. No numerical certificate is supplied. -/

set_option autoImplicit false

namespace ABCFlow.ThirdVariationalChecker

open TimeJets JetChecker

structure Tables where
  S : Table
  C : Table
  AS : Table
  AC : Table
  BS : Table
  BC : Table
  CS : Table
  CC : Table
  ABS : Table
  ABC : Table
  ACS : Table
  ACC : Table
  BCS : Table
  BCC : Table
  TS : Table
  TC : Table

def sinStep (d : Tables) (n : ℕ) (i : Fin 3) : Interval :=
  (RationalInterval.sum (Finset.range (n + 1)) (fun k =>
    ((((((((d.TC k i).mul (velocity d.S d.C (n-k) i)).add
      ((d.BCC k i).mul (velocity d.AS d.AC (n-k) i))).add
      ((d.ACC k i).mul (velocity d.BS d.BC (n-k) i))).add
      ((d.CC k i).mul (velocity d.ABS d.ABC (n-k) i))).add
      ((d.ABC k i).mul (velocity d.CS d.CC (n-k) i))).add
      ((d.BC k i).mul (velocity d.ACS d.ACC (n-k) i))).add
      ((d.AC k i).mul (velocity d.BCS d.BCC (n-k) i))).add
      ((d.C k i).mul (velocity d.TS d.TC (n-k) i)))).divNat (n+1)

def cosStep (d : Tables) (n : ℕ) (i : Fin 3) : Interval :=
  ((RationalInterval.sum (Finset.range (n + 1)) (fun k =>
    ((((((((d.TS k i).mul (velocity d.S d.C (n-k) i)).add
      ((d.BCS k i).mul (velocity d.AS d.AC (n-k) i))).add
      ((d.ACS k i).mul (velocity d.BS d.BC (n-k) i))).add
      ((d.CS k i).mul (velocity d.ABS d.ABC (n-k) i))).add
      ((d.ABS k i).mul (velocity d.CS d.CC (n-k) i))).add
      ((d.BS k i).mul (velocity d.ACS d.ACC (n-k) i))).add
      ((d.AS k i).mul (velocity d.BCS d.BCC (n-k) i))).add
      ((d.S k i).mul (velocity d.TS d.TC (n-k) i)))).neg).divNat (n+1)

def Valid (P : ℕ) (d : Tables) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep d n i).Included (d.TS (n+1) i) ∧
      (cosStep d n i).Included (d.TC (n+1) i)

instance (P : ℕ) (d : Tables) : Decidable (Valid P d) := by
  unfold Valid
  infer_instance

theorem variations_mem {P : ℕ} {d : Tables} (h : Valid P d) (x u v w : Space)
    (hJ : ∀ n ≤ P, ∀ i, sinJet n x i ∈ d.S n i ∧ cosJet n x i ∈ d.C n i)
    (hA : ∀ n ≤ P, ∀ i, sinVariation n x u i ∈ d.AS n i ∧ cosVariation n x u i ∈ d.AC n i)
    (hB : ∀ n ≤ P, ∀ i, sinVariation n x v i ∈ d.BS n i ∧ cosVariation n x v i ∈ d.BC n i)
    (hC : ∀ n ≤ P, ∀ i, sinVariation n x w i ∈ d.CS n i ∧ cosVariation n x w i ∈ d.CC n i)
    (hAB : ∀ n ≤ P, ∀ i, sinSecondVariation n x u v i ∈ d.ABS n i ∧
      cosSecondVariation n x u v i ∈ d.ABC n i)
    (hAC : ∀ n ≤ P, ∀ i, sinSecondVariation n x u w i ∈ d.ACS n i ∧
      cosSecondVariation n x u w i ∈ d.ACC n i)
    (hBC : ∀ n ≤ P, ∀ i, sinSecondVariation n x v w i ∈ d.BCS n i ∧
      cosSecondVariation n x v w i ∈ d.BCC n i)
    (hTS : ∀ i, -Real.cos (x i) * u i * v i * w i ∈ d.TS 0 i)
    (hTC : ∀ i, Real.sin (x i) * u i * v i * w i ∈ d.TC 0 i) :
    ∀ n ≤ P, ∀ i, sinThirdVariation n x u v w i ∈ d.TS n i ∧
      cosThirdVariation n x u v w i ∈ d.TC n i := by
  intro n
  induction n using Nat.strong_induction_on with
  | h n ih =>
    intro hn i
    cases n with
    | zero => simpa only [sinThirdVariation_zero, cosThirdVariation_zero] using And.intro (hTS i) (hTC i)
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
          velocitySecondVariation k x u v i ∈ velocity d.ABS d.ABC k i :=
        RationalInterval.add_mem (hAB k (by omega) (sinIndex i)).1 (hAB k (by omega) (cosIndex i)).2
      have hac (k : ℕ) (hk : k ≤ n) (i : Fin 3) :
          velocitySecondVariation k x u w i ∈ velocity d.ACS d.ACC k i :=
        RationalInterval.add_mem (hAC k (by omega) (sinIndex i)).1 (hAC k (by omega) (cosIndex i)).2
      have hbc (k : ℕ) (hk : k ≤ n) (i : Fin 3) :
          velocitySecondVariation k x v w i ∈ velocity d.BCS d.BCC k i :=
        RationalInterval.add_mem (hBC k (by omega) (sinIndex i)).1 (hBC k (by omega) (cosIndex i)).2
      have ht (k : ℕ) (hk : k ≤ n) (i : Fin 3) :
          velocityThirdVariation k x u v w i ∈ velocity d.TS d.TC k i :=
        RationalInterval.add_mem (ih k (by omega) (by omega) (sinIndex i)).1
          (ih k (by omega) (by omega) (cosIndex i)).2
      constructor
      · apply RationalInterval.mem_of_included (h n (Finset.mem_range.mpr (by omega)) i).1
        rw [sin_third_variation_recurrence, ← Nat.cast_add_one]
        unfold sinStep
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
        rw [cos_third_variation_recurrence, ← Nat.cast_add_one]
        unfold cosStep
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

theorem coefficient_mem {P : ℕ} {TS TC : Table} (x u v w : Space)
    (hT : ∀ n ≤ P, ∀ i, sinThirdVariation n x u v w i ∈ TS n i ∧
      cosThirdVariation n x u v w i ∈ TC n i)
    {n : ℕ} (hn : n ≤ P+1) (i : Fin 3) :
    TimeTaylor.thirdCoefficient n x u v w i ∈ position (fun _ => RationalInterval.point 0) TS TC n i := by
  cases n with
  | zero => simpa only [position_third_variation_zero, position, Rat.cast_zero] using RationalInterval.mem_point 0
  | succ n =>
    rw [position_third_variation_recurrence, ← Nat.cast_add_one]
    unfold position
    apply RationalInterval.divNat_mem
    exact RationalInterval.add_mem (hT n (by omega) (sinIndex i)).1 (hT n (by omega) (cosIndex i)).2

def polynomial (n : ℕ) (TS TC : Table) (T : Interval) (i : Fin 3) : Interval :=
  VariationalChecker.polynomial n (fun _ => RationalInterval.point 0) TS TC T i

theorem polynomial_mem {P : ℕ} {TS TC : Table} (x u v w : Space)
    (hT : ∀ n ≤ P, ∀ i, sinThirdVariation n x u v w i ∈ TS n i ∧
      cosThirdVariation n x u v w i ∈ TC n i)
    {n : ℕ} (hn : n ≤ P+1) {T : Interval} {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    (∑ k ∈ Finset.range (n+1), t ^ k * TimeTaylor.thirdCoefficient k x u v w i) ∈ polynomial n TS TC T i := by
  apply RationalInterval.sum_mem
  intro k hk
  exact RationalInterval.mul_mem (RationalInterval.pow_mem ht k)
    (coefficient_mem x u v w hT ((Nat.le_of_lt_succ (Finset.mem_range.mp hk)).trans hn) i)

def remainderRadius (n : ℕ) (U V W : Box) (T : Interval) : ℚ :=
  let r := 2 * TrigInterval.magnitude T
  r ^ (n+1) * ((n+1 : ℚ)^2 / (1-r) + 2*(n+1 : ℚ)*r / (1-r)^2 + r*(1+r) / (1-r)^3) *
    (VariationalChecker.boxMagnitude U * (VariationalChecker.boxMagnitude V * VariationalChecker.boxMagnitude W))

theorem remainder_le {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) {U V W : Box} {u v w : Space}
    (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hw : ∀ i, w i ∈ W i) (n : ℕ) :
    TimeTaylor.thirdTail n (2*|t|) * (‖u‖ * (‖v‖ * ‖w‖)) ≤ (remainderRadius n U V W T : ℝ) := by
  have hT' : (TrigInterval.magnitude T : ℝ) < 1/2 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  have hmag : (0 : ℝ) ≤ TrigInterval.magnitude T := by
    exact_mod_cast VariationalChecker.magnitude_nonneg T
  have hU : (0 : ℝ) ≤ VariationalChecker.boxMagnitude U := by
    exact_mod_cast VariationalChecker.boxMagnitude_nonneg U
  have hV : (0 : ℝ) ≤ VariationalChecker.boxMagnitude V := by
    exact_mod_cast VariationalChecker.boxMagnitude_nonneg V
  have htail := TimeTaylor.thirdTail_mono n (by positivity : 0 ≤ 2*|t|)
    (mul_le_mul_of_nonneg_left (TrigInterval.abs_le_magnitude ht) (by norm_num))
    (by linarith : 2 * (TrigInterval.magnitude T : ℝ) < 1)
  unfold remainderRadius
  push_cast
  exact mul_le_mul htail
    (mul_le_mul (VariationalChecker.norm_le_boxMagnitude hu)
      (mul_le_mul (VariationalChecker.norm_le_boxMagnitude hv)
        (VariationalChecker.norm_le_boxMagnitude hw) (norm_nonneg _) hV)
      (by positivity) hU) (by positivity)
    (TimeTaylor.thirdTail_nonneg n (by positivity) (by linarith))

def step (n : ℕ) (U V W : Box) (TS TC : Table) (T : Interval) (i : Fin 3) : Interval :=
  (polynomial n TS TC T i).pad (remainderRadius n U V W T)

/-- Actual third derivative enclosure for every supplied real direction and
every time in the interval, including negative times when the bound permits. -/
theorem step_mem {P : ℕ} {TS TC : Table} (x u v w : Space)
    (hQ : ∀ n ≤ P, ∀ i, sinThirdVariation n x u v w i ∈ TS n i ∧
      cosThirdVariation n x u v w i ∈ TC n i)
    {U V W : Box} (hu : ∀ i, u i ∈ U i) (hv : ∀ i, v i ∈ V i) (hw : ∀ i, w i ∈ W i)
    {n : ℕ} (hn : n ≤ P+1) {T : Interval} (hT : TrigInterval.magnitude T < 1/2)
    {t : ℝ} (ht : t ∈ T) (i : Fin 3) :
    iteratedFDeriv ℝ 3 (fun y => coverFlow t y i) x ![u,v,w] ∈ step n U V W TS TC T i := by
  apply RationalInterval.pad_mem (polynomial_mem x u v w hQ hn ht i)
  have hT' : (TrigInterval.magnitude T : ℝ) < 1/2 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1/2 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  exact (TimeTaylor.coverFlow_third_apply_error n x u v w i
    ((TrigInterval.abs_le_magnitude ht).trans_lt hT')).trans (remainder_le hT ht hu hv hw n)

end ABCFlow.ThirdVariationalChecker

