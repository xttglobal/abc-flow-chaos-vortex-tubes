/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledIntervalFastMul
import ABCFlow.ScaledHigherOrderedSteps

/-! Exact product substitution in the accepted four/eight-term recurrences.
The single-coefficient predicate supports reusable finite slices. No actual
coefficient certificate or velocity matching is assumed or manufactured here.
-/
set_option autoImplicit false

namespace ABCFlow.ScaledHigherFastSteps
open ScaledIntervalFastMul

namespace Second
abbrev Tables := ScaledHigherVelocityCache.Second.Tables
abbrev Velocities := ScaledHigherVelocityCache.Second.Velocities

def sinStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ScaledInterval.sumRange (n + 1) (fun k =>
    (((mul (a.QC k i) (v.V (n - k) i)).add
      (mul (a.BC k i) (v.VA (n - k) i))).add
      (mul (a.AC k i) (v.VB (n - k) i))).add
      (mul (a.C k i) (v.VQ (n - k) i)))

def cosStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    (((mul (a.QS k i) (v.V (n - k) i)).add
      (mul (a.BS k i) (v.VA (n - k) i))).add
      (mul (a.AS k i) (v.VB (n - k) i))).add
      (mul (a.S k i) (v.VQ (n - k) i)))).neg

theorem sinStep_eq (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    sinStep a v n i = ScaledHigherVelocityCache.Second.sinStep a v n i := by
  rw [← ScaledHigherOrderedSteps.Second.sinStep_eq]
  simp only [sinStep, ScaledHigherOrderedSteps.Second.sinStep, mul_eq]

theorem cosStep_eq (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    cosStep a v n i = ScaledHigherVelocityCache.Second.cosStep a v n i := by
  rw [← ScaledHigherOrderedSteps.Second.cosStep_eq]
  simp only [cosStep, ScaledHigherOrderedSteps.Second.cosStep, mul_eq]

def Gate (d : ℕ) (a : Tables) (v : Velocities) (n : ℕ) : Prop :=
  ∀ i : Fin 3,
    (sinStep a v n i).Included (a.QS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep a v n i).Included (a.QC (n + 1) i) (d * d * (n + 1)) d

instance (d : ℕ) (a : Tables) (v : Velocities) (n : ℕ) :
    Decidable (Gate d a v n) := inferInstanceAs (Decidable (∀ i : Fin 3, _))

theorem gate_iff (d : ℕ) (a : Tables) (v : Velocities) (n : ℕ) :
    Gate d a v n ↔ ∀ i : Fin 3,
      (ScaledHigherVelocityCache.Second.sinStep a v n i).Included
        (a.QS (n + 1) i) (d * d * (n + 1)) d ∧
      (ScaledHigherVelocityCache.Second.cosStep a v n i).Included
        (a.QC (n + 1) i) (d * d * (n + 1)) d := by
  simp only [Gate, sinStep_eq, cosStep_eq]

theorem cached_valid_of_gates (P d : ℕ) (a : Tables) (v : Velocities)
    (h : ∀ n ∈ Finset.range P, Gate d a v n) :
    ScaledHigherVelocityCache.Second.Valid P d a v := by
  intro n hn
  exact (gate_iff d a v n).mp (h n hn)

end Second

namespace Third
abbrev Tables := ScaledHigherVelocityCache.Third.Tables
abbrev Velocities := ScaledHigherVelocityCache.Third.Velocities

def sinStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ScaledInterval.sumRange (n + 1) (fun k =>
    (((((((mul (a.TC k i) (v.V (n - k) i)).add
      (mul (a.BCC k i) (v.VA (n - k) i))).add
      (mul (a.ACC k i) (v.VB (n - k) i))).add
      (mul (a.CC k i) (v.VAB (n - k) i))).add
      (mul (a.ABC k i) (v.VC (n - k) i))).add
      (mul (a.BC k i) (v.VAC (n - k) i))).add
      (mul (a.AC k i) (v.VBC (n - k) i))).add
      (mul (a.C k i) (v.VT (n - k) i)))

def cosStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    (((((((mul (a.TS k i) (v.V (n - k) i)).add
      (mul (a.BCS k i) (v.VA (n - k) i))).add
      (mul (a.ACS k i) (v.VB (n - k) i))).add
      (mul (a.CS k i) (v.VAB (n - k) i))).add
      (mul (a.ABS k i) (v.VC (n - k) i))).add
      (mul (a.BS k i) (v.VAC (n - k) i))).add
      (mul (a.AS k i) (v.VBC (n - k) i))).add
      (mul (a.S k i) (v.VT (n - k) i)))).neg

theorem sinStep_eq (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    sinStep a v n i = ScaledHigherVelocityCache.Third.sinStep a v n i := by
  rw [← ScaledHigherOrderedSteps.Third.sinStep_eq]
  simp only [sinStep, ScaledHigherOrderedSteps.Third.sinStep, mul_eq]

theorem cosStep_eq (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    cosStep a v n i = ScaledHigherVelocityCache.Third.cosStep a v n i := by
  rw [← ScaledHigherOrderedSteps.Third.cosStep_eq]
  simp only [cosStep, ScaledHigherOrderedSteps.Third.cosStep, mul_eq]

def Gate (d : ℕ) (a : Tables) (v : Velocities) (n : ℕ) : Prop :=
  ∀ i : Fin 3,
    (sinStep a v n i).Included (a.TS (n + 1) i) (d * d * (n + 1)) d ∧
      (cosStep a v n i).Included (a.TC (n + 1) i) (d * d * (n + 1)) d

instance (d : ℕ) (a : Tables) (v : Velocities) (n : ℕ) :
    Decidable (Gate d a v n) := inferInstanceAs (Decidable (∀ i : Fin 3, _))

theorem gate_iff (d : ℕ) (a : Tables) (v : Velocities) (n : ℕ) :
    Gate d a v n ↔ ∀ i : Fin 3,
      (ScaledHigherVelocityCache.Third.sinStep a v n i).Included
        (a.TS (n + 1) i) (d * d * (n + 1)) d ∧
      (ScaledHigherVelocityCache.Third.cosStep a v n i).Included
        (a.TC (n + 1) i) (d * d * (n + 1)) d := by
  simp only [Gate, sinStep_eq, cosStep_eq]

theorem cached_valid_of_gates (P d : ℕ) (a : Tables) (v : Velocities)
    (h : ∀ n ∈ Finset.range P, Gate d a v n) :
    ScaledHigherVelocityCache.Third.Valid P d a v := by
  intro n hn
  exact (gate_iff d a v n).mp (h n hn)

end Third
end ABCFlow.ScaledHigherFastSteps

