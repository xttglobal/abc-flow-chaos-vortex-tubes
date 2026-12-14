/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledThirdVariationalChecker
import ABCFlow.ScaledJetTableCache

/-! Exact integer velocity caches for the higher-variation recurrences.

The caches replace repeated cyclic interval additions by table lookups.  Every
product, mixed term, summation order, sign, scale and inclusion is unchanged.
Supplied cache equalities are necessary: arbitrary cached data are not sound.
-/
set_option autoImplicit false

namespace ABCFlow.ScaledHigherVelocityCache
open ScaledJetChecker

theorem velocity_zeroFrom (N : ℕ) (S C : Table)
    (hS : ScaledJetTableCache.ZeroFrom N S)
    (hC : ScaledJetTableCache.ZeroFrom N C) :
    ScaledJetTableCache.ZeroFrom N (velocity S C) := by
  intro n hn i
  change (S n (TimeJets.sinIndex i)).add (C n (TimeJets.cosIndex i)) =
    ScaledInterval.point 0
  rw [hS n hn _, hC n hn _]
  rfl

/-- A finite exact cache, including a correct tail for the actual source
tables.  In particular the longer C0 position table need not have length 12. -/
theorem array_velocity_eq (A : Array Box) (S C : Table)
    (hhead : ∀ n : Fin A.size, ∀ i : Fin 3,
      arrayTable A n i = velocity S C n i)
    (hS : ScaledJetTableCache.ZeroFrom A.size S)
    (hC : ScaledJetTableCache.ZeroFrom A.size C) :
    arrayTable A = velocity S C :=
  ScaledJetTableCache.arrayTable_eq_of_prefix_of_zero A (velocity S C)
    hhead (velocity_zeroFrom A.size S C hS hC)

namespace Second

structure Tables where
  S : Table
  C : Table
  AS : Table
  AC : Table
  BS : Table
  BC : Table
  QS : Table
  QC : Table

structure Velocities where
  V : Table
  VA : Table
  VB : Table
  VQ : Table

def Matches (a : Tables) (v : Velocities) : Prop :=
  v.V = velocity a.S a.C ∧ v.VA = velocity a.AS a.AC ∧
    v.VB = velocity a.BS a.BC ∧ v.VQ = velocity a.QS a.QC

def sinStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    ((((a.QC k i).mul (v.V (n - k) i)).add
      ((a.BC k i).mul (v.VA (n - k) i))).add
      ((a.AC k i).mul (v.VB (n - k) i))).add
      ((a.C k i).mul (v.VQ (n - k) i)))).mul (ScaledInterval.point 1)

def cosStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ((ScaledInterval.sumRange (n + 1) (fun k =>
    ((((a.QS k i).mul (v.V (n - k) i)).add
      ((a.BS k i).mul (v.VA (n - k) i))).add
      ((a.AS k i).mul (v.VB (n - k) i))).add
      ((a.S k i).mul (v.VQ (n - k) i)))).neg).mul (ScaledInterval.point 1)

theorem sinStep_eq (a : Tables) (v : Velocities) (h : Matches a v)
    (n : ℕ) (i : Fin 3) :
    sinStep a v n i = ScaledSecondVariationalChecker.sinStep
      a.S a.C a.AS a.AC a.BS a.BC a.QS a.QC n i := by
  obtain ⟨hV, hVA, hVB, hVQ⟩ := h
  simp only [sinStep, ScaledSecondVariationalChecker.sinStep, hV, hVA, hVB, hVQ]

theorem cosStep_eq (a : Tables) (v : Velocities) (h : Matches a v)
    (n : ℕ) (i : Fin 3) :
    cosStep a v n i = ScaledSecondVariationalChecker.cosStep
      a.S a.C a.AS a.AC a.BS a.BC a.QS a.QC n i := by
  obtain ⟨hV, hVA, hVB, hVQ⟩ := h
  simp only [cosStep, ScaledSecondVariationalChecker.cosStep, hV, hVA, hVB, hVQ]

def Valid (P d : ℕ) (a : Tables) (v : Velocities) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep a v n i).Included (a.QS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep a v n i).Included (a.QC (n + 1) i) (d * d * (n + 1)) d

def validBool (P d : ℕ) (a : Tables) (v : Velocities) : Bool :=
  (List.range P).all fun n => decide (∀ i : Fin 3,
    (sinStep a v n i).Included (a.QS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep a v n i).Included (a.QC (n + 1) i) (d * d * (n + 1)) d)

theorem validBool_iff (P d : ℕ) (a : Tables) (v : Velocities) :
    validBool P d a v = true ↔ Valid P d a v := by
  simp only [validBool, Valid, List.all_eq_true, List.mem_range, Finset.mem_range,
    decide_eq_true_eq]

instance (P d : ℕ) (a : Tables) (v : Velocities) : Decidable (Valid P d a v) :=
  decidable_of_iff _ (validBool_iff P d a v)

theorem valid_iff (P d : ℕ) (a : Tables) (v : Velocities) (h : Matches a v) :
    Valid P d a v ↔ ScaledSecondVariationalChecker.Valid P d
      a.S a.C a.AS a.AC a.BS a.BC a.QS a.QC := by
  unfold Valid ScaledSecondVariationalChecker.Valid
  simp only [sinStep_eq a v h, cosStep_eq a v h]

end Second

namespace Third

abbrev Tables := ScaledThirdVariationalChecker.Tables

structure Velocities where
  V : Table
  VA : Table
  VB : Table
  VC : Table
  VAB : Table
  VAC : Table
  VBC : Table
  VT : Table

def Matches (a : Tables) (v : Velocities) : Prop :=
  v.V = velocity a.S a.C ∧ v.VA = velocity a.AS a.AC ∧
    v.VB = velocity a.BS a.BC ∧ v.VC = velocity a.CS a.CC ∧
    v.VAB = velocity a.ABS a.ABC ∧ v.VAC = velocity a.ACS a.ACC ∧
    v.VBC = velocity a.BCS a.BCC ∧ v.VT = velocity a.TS a.TC

def sinStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    ((((((((a.TC k i).mul (v.V (n - k) i)).add
      ((a.BCC k i).mul (v.VA (n - k) i))).add
      ((a.ACC k i).mul (v.VB (n - k) i))).add
      ((a.CC k i).mul (v.VAB (n - k) i))).add
      ((a.ABC k i).mul (v.VC (n - k) i))).add
      ((a.BC k i).mul (v.VAC (n - k) i))).add
      ((a.AC k i).mul (v.VBC (n - k) i))).add
      ((a.C k i).mul (v.VT (n - k) i)))).mul (ScaledInterval.point 1)

def cosStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ((ScaledInterval.sumRange (n + 1) (fun k =>
    ((((((((a.TS k i).mul (v.V (n - k) i)).add
      ((a.BCS k i).mul (v.VA (n - k) i))).add
      ((a.ACS k i).mul (v.VB (n - k) i))).add
      ((a.CS k i).mul (v.VAB (n - k) i))).add
      ((a.ABS k i).mul (v.VC (n - k) i))).add
      ((a.BS k i).mul (v.VAC (n - k) i))).add
      ((a.AS k i).mul (v.VBC (n - k) i))).add
      ((a.S k i).mul (v.VT (n - k) i)))).neg).mul (ScaledInterval.point 1)

theorem sinStep_eq (a : Tables) (v : Velocities) (h : Matches a v)
    (n : ℕ) (i : Fin 3) :
    sinStep a v n i = ScaledThirdVariationalChecker.sinStep a n i := by
  obtain ⟨hV, hVA, hVB, hVC, hVAB, hVAC, hVBC, hVT⟩ := h
  simp only [sinStep, ScaledThirdVariationalChecker.sinStep,
    hV, hVA, hVB, hVC, hVAB, hVAC, hVBC, hVT]

theorem cosStep_eq (a : Tables) (v : Velocities) (h : Matches a v)
    (n : ℕ) (i : Fin 3) :
    cosStep a v n i = ScaledThirdVariationalChecker.cosStep a n i := by
  obtain ⟨hV, hVA, hVB, hVC, hVAB, hVAC, hVBC, hVT⟩ := h
  simp only [cosStep, ScaledThirdVariationalChecker.cosStep,
    hV, hVA, hVB, hVC, hVAB, hVAC, hVBC, hVT]

def Valid (P d : ℕ) (a : Tables) (v : Velocities) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep a v n i).Included (a.TS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep a v n i).Included (a.TC (n + 1) i) (d * d * (n + 1)) d

def validBool (P d : ℕ) (a : Tables) (v : Velocities) : Bool :=
  (List.range P).all fun n => decide (∀ i : Fin 3,
    (sinStep a v n i).Included (a.TS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep a v n i).Included (a.TC (n + 1) i) (d * d * (n + 1)) d)

theorem validBool_iff (P d : ℕ) (a : Tables) (v : Velocities) :
    validBool P d a v = true ↔ Valid P d a v := by
  simp only [validBool, Valid, List.all_eq_true, List.mem_range, Finset.mem_range,
    decide_eq_true_eq]

instance (P d : ℕ) (a : Tables) (v : Velocities) : Decidable (Valid P d a v) :=
  decidable_of_iff _ (validBool_iff P d a v)

theorem valid_iff (P d : ℕ) (a : Tables) (v : Velocities) (h : Matches a v) :
    Valid P d a v ↔ ScaledThirdVariationalChecker.Valid P d a := by
  unfold Valid ScaledThirdVariationalChecker.Valid
  simp only [sinStep_eq a v h, cosStep_eq a v h]

end Third
end ABCFlow.ScaledHigherVelocityCache

