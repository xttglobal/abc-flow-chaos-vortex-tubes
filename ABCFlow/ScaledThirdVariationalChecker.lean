/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledSecondVariationalChecker
import ABCFlow.ThirdVariationalChecker

/-! Integer-only recurrence gates for the actual eight-term cubic checker.
One positive common denominator; no approximation or dropped mixed terms. -/
set_option autoImplicit false
namespace ABCFlow.ScaledThirdVariationalChecker
open ScaledJetChecker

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

def Tables.toRational (a : Tables) (d : ℕ) : ThirdVariationalChecker.Tables :=
  ⟨rationalTable d a.S,rationalTable d a.C,rationalTable d a.AS,rationalTable d a.AC,
   rationalTable d a.BS,rationalTable d a.BC,rationalTable d a.CS,rationalTable d a.CC,
   rationalTable d a.ABS,rationalTable d a.ABC,rationalTable d a.ACS,rationalTable d a.ACC,
   rationalTable d a.BCS,rationalTable d a.BCC,rationalTable d a.TS,rationalTable d a.TC⟩

def sinStep (a : Tables) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n+1) (fun k =>
    ((((((((a.TC k i).mul (velocity a.S a.C (n-k) i)).add
      ((a.BCC k i).mul (velocity a.AS a.AC (n-k) i))).add
      ((a.ACC k i).mul (velocity a.BS a.BC (n-k) i))).add
      ((a.CC k i).mul (velocity a.ABS a.ABC (n-k) i))).add
      ((a.ABC k i).mul (velocity a.CS a.CC (n-k) i))).add
      ((a.BC k i).mul (velocity a.ACS a.ACC (n-k) i))).add
      ((a.AC k i).mul (velocity a.BCS a.BCC (n-k) i))).add
      ((a.C k i).mul (velocity a.TS a.TC (n-k) i)))).mul (ScaledInterval.point 1)

def cosStep (a : Tables) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ((ScaledInterval.sumRange (n+1) (fun k =>
    ((((((((a.TS k i).mul (velocity a.S a.C (n-k) i)).add
      ((a.BCS k i).mul (velocity a.AS a.AC (n-k) i))).add
      ((a.ACS k i).mul (velocity a.BS a.BC (n-k) i))).add
      ((a.CS k i).mul (velocity a.ABS a.ABC (n-k) i))).add
      ((a.ABS k i).mul (velocity a.CS a.CC (n-k) i))).add
      ((a.BS k i).mul (velocity a.ACS a.ACC (n-k) i))).add
      ((a.AS k i).mul (velocity a.BCS a.BCC (n-k) i))).add
      ((a.S k i).mul (velocity a.TS a.TC (n-k) i)))).neg).mul (ScaledInterval.point 1)

theorem sinStep_toRational (a : Tables) {d : ℕ} (hd : 0<d) (n : ℕ) (i : Fin 3) :
    (sinStep a n i).toRational (d*d*(n+1)) = ThirdVariationalChecker.sinStep (a.toRational d) n i := by
  simp only [sinStep,ThirdVariationalChecker.sinStep,Tables.toRational,
    ScaledInterval.toRational_divNat _ (Nat.mul_pos hd hd) (Nat.succ_pos n),
    ScaledInterval.sumRange_eq,ScaledInterval.toRational_sum,ScaledInterval.toRational_add,
    ScaledInterval.toRational_mul _ _ hd hd,velocity_toRational,rationalTable]

theorem cosStep_toRational (a : Tables) {d : ℕ} (hd : 0<d) (n : ℕ) (i : Fin 3) :
    (cosStep a n i).toRational (d*d*(n+1)) = ThirdVariationalChecker.cosStep (a.toRational d) n i := by
  simp only [cosStep,ThirdVariationalChecker.cosStep,Tables.toRational,
    ScaledInterval.toRational_divNat _ (Nat.mul_pos hd hd) (Nat.succ_pos n),
    ScaledInterval.toRational_neg,ScaledInterval.sumRange_eq,ScaledInterval.toRational_sum,
    ScaledInterval.toRational_add,ScaledInterval.toRational_mul _ _ hd hd,
    velocity_toRational,rationalTable]

def Valid (P d : ℕ) (a : Tables) : Prop :=
  ∀ n ∈ Finset.range P, ∀ i : Fin 3,
    (sinStep a n i).Included (a.TS (n+1) i) (d*d*(n+1)) d ∧
    (cosStep a n i).Included (a.TC (n+1) i) (d*d*(n+1)) d

def validBool (P d : ℕ) (a : Tables) : Bool :=
  (List.range P).all fun n => decide (∀ i : Fin 3,
    (sinStep a n i).Included (a.TS (n+1) i) (d*d*(n+1)) d ∧
    (cosStep a n i).Included (a.TC (n+1) i) (d*d*(n+1)) d)

theorem validBool_iff (P d : ℕ) (a : Tables) : validBool P d a = true ↔ Valid P d a := by
  simp only [validBool,Valid,List.all_eq_true,List.mem_range,Finset.mem_range,decide_eq_true_eq]

instance (P d : ℕ) (a : Tables) : Decidable (Valid P d a) :=
  decidable_of_iff _ (validBool_iff P d a)

theorem valid_iff (P : ℕ) {d : ℕ} (hd : 0<d) (a : Tables) :
    ThirdVariationalChecker.Valid P (a.toRational d) ↔ Valid P d a := by
  unfold ThirdVariationalChecker.Valid Valid
  constructor <;> intro h n hn i
  · have hi := h n hn i
    rw [←sinStep_toRational a hd,←cosStep_toRational a hd] at hi
    exact ⟨(ScaledInterval.included_iff _ _ (by positivity) hd).mp hi.1,
      (ScaledInterval.included_iff _ _ (by positivity) hd).mp hi.2⟩
  · have hi := h n hn i
    rw [←sinStep_toRational a hd,←cosStep_toRational a hd]
    exact ⟨(ScaledInterval.included_iff _ _ (by positivity) hd).mpr hi.1,
      (ScaledInterval.included_iff _ _ (by positivity) hd).mpr hi.2⟩

end ABCFlow.ScaledThirdVariationalChecker

