/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledHigherVelocityCache

/-! Exact removal of the final neutral interval multiplication.

Every convolution summand is an interval product, hence ordered even when its
input intervals are not.  All four/eight terms and denominator scales remain.
This module does not assume validity or velocity-cache matching to prove the
integer expression identities.  Physical soundness still uses those matches.
-/
set_option autoImplicit false

namespace ABCFlow.ScaledHigherOrderedSteps

def Ordered (I : ScaledInterval) : Prop := I.lo ≤ I.hi

theorem mul_ordered (I J : ScaledInterval) : Ordered (I.mul J) := by
  change min (min (I.lo * J.lo) (I.lo * J.hi)) (min (I.hi * J.lo) (I.hi * J.hi)) ≤
    max (max (I.lo * J.lo) (I.lo * J.hi)) (max (I.hi * J.lo) (I.hi * J.hi))
  exact ((min_le_left _ _).trans (min_le_left _ _)).trans
    ((le_max_left _ _).trans (le_max_left _ _))

theorem add_ordered {I J : ScaledInterval} (hI : Ordered I) (hJ : Ordered J) :
    Ordered (I.add J) :=
  add_le_add hI hJ

theorem neg_ordered {I : ScaledInterval} (hI : Ordered I) : Ordered I.neg :=
  neg_le_neg hI

theorem sumRange_ordered (n : ℕ) (f : ℕ → ScaledInterval)
    (hf : ∀ k, Ordered (f k)) : Ordered (ScaledInterval.sumRange n f) := by
  induction n with
  | zero => change (0 : ℤ) ≤ 0; exact le_rfl
  | succ n ih =>
    rw [ScaledInterval.sumRange_succ]
    exact add_ordered ih (hf n)

/-- This requires ordered endpoints; it is not true for an arbitrary interval. -/
theorem mul_point_one_eq (I : ScaledInterval) (hI : Ordered I) :
    I.mul (ScaledInterval.point 1) = I := by
  rcases I with ⟨lo, hi⟩
  change lo ≤ hi at hI
  simp [ScaledInterval.mul, ScaledInterval.point, min_eq_left hI, max_eq_right hI]

namespace Second
abbrev Tables := ScaledHigherVelocityCache.Second.Tables
abbrev Velocities := ScaledHigherVelocityCache.Second.Velocities

def sinStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ScaledInterval.sumRange (n + 1) (fun k =>
    ((((a.QC k i).mul (v.V (n - k) i)).add
      ((a.BC k i).mul (v.VA (n - k) i))).add
      ((a.AC k i).mul (v.VB (n - k) i))).add
      ((a.C k i).mul (v.VQ (n - k) i)))

def cosStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    ((((a.QS k i).mul (v.V (n - k) i)).add
      ((a.BS k i).mul (v.VA (n - k) i))).add
      ((a.AS k i).mul (v.VB (n - k) i))).add
      ((a.S k i).mul (v.VQ (n - k) i)))).neg

theorem sinStep_ordered (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    Ordered (sinStep a v n i) := by
  unfold sinStep
  apply sumRange_ordered
  intro k
  exact add_ordered
    (add_ordered (add_ordered (mul_ordered _ _) (mul_ordered _ _)) (mul_ordered _ _))
    (mul_ordered _ _)

theorem cosStep_ordered (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    Ordered (cosStep a v n i) := by
  unfold cosStep
  apply neg_ordered
  apply sumRange_ordered
  intro k
  exact add_ordered
    (add_ordered (add_ordered (mul_ordered _ _) (mul_ordered _ _)) (mul_ordered _ _))
    (mul_ordered _ _)

theorem sinStep_eq (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    sinStep a v n i = ScaledHigherVelocityCache.Second.sinStep a v n i := by
  change sinStep a v n i = (sinStep a v n i).mul (ScaledInterval.point 1)
  exact (mul_point_one_eq _ (sinStep_ordered a v n i)).symm

theorem cosStep_eq (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    cosStep a v n i = ScaledHigherVelocityCache.Second.cosStep a v n i := by
  change cosStep a v n i = (cosStep a v n i).mul (ScaledInterval.point 1)
  exact (mul_point_one_eq _ (cosStep_ordered a v n i)).symm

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

theorem valid_iff (P d : ℕ) (a : Tables) (v : Velocities) :
    Valid P d a v ↔ ScaledHigherVelocityCache.Second.Valid P d a v := by
  unfold Valid ScaledHigherVelocityCache.Second.Valid
  simp only [sinStep_eq, cosStep_eq]

theorem cached_valid_of_bool (P d : ℕ) (a : Tables) (v : Velocities)
    (h : validBool P d a v = true) : ScaledHigherVelocityCache.Second.Valid P d a v :=
  (valid_iff P d a v).mp ((validBool_iff P d a v).mp h)

end Second

namespace Third
abbrev Tables := ScaledHigherVelocityCache.Third.Tables
abbrev Velocities := ScaledHigherVelocityCache.Third.Velocities

def sinStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  ScaledInterval.sumRange (n + 1) (fun k =>
    ((((((((a.TC k i).mul (v.V (n - k) i)).add
      ((a.BCC k i).mul (v.VA (n - k) i))).add
      ((a.ACC k i).mul (v.VB (n - k) i))).add
      ((a.CC k i).mul (v.VAB (n - k) i))).add
      ((a.ABC k i).mul (v.VC (n - k) i))).add
      ((a.BC k i).mul (v.VAC (n - k) i))).add
      ((a.AC k i).mul (v.VBC (n - k) i))).add
      ((a.C k i).mul (v.VT (n - k) i)))

def cosStep (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) : ScaledInterval :=
  (ScaledInterval.sumRange (n + 1) (fun k =>
    ((((((((a.TS k i).mul (v.V (n - k) i)).add
      ((a.BCS k i).mul (v.VA (n - k) i))).add
      ((a.ACS k i).mul (v.VB (n - k) i))).add
      ((a.CS k i).mul (v.VAB (n - k) i))).add
      ((a.ABS k i).mul (v.VC (n - k) i))).add
      ((a.BS k i).mul (v.VAC (n - k) i))).add
      ((a.AS k i).mul (v.VBC (n - k) i))).add
      ((a.S k i).mul (v.VT (n - k) i)))).neg

theorem sinStep_ordered (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    Ordered (sinStep a v n i) := by
  unfold sinStep
  apply sumRange_ordered
  intro k
  exact add_ordered
    (add_ordered
      (add_ordered
        (add_ordered
          (add_ordered
            (add_ordered (add_ordered (mul_ordered _ _) (mul_ordered _ _)) (mul_ordered _ _))
            (mul_ordered _ _))
          (mul_ordered _ _))
        (mul_ordered _ _))
      (mul_ordered _ _))
    (mul_ordered _ _)

theorem cosStep_ordered (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    Ordered (cosStep a v n i) := by
  unfold cosStep
  apply neg_ordered
  apply sumRange_ordered
  intro k
  exact add_ordered
    (add_ordered
      (add_ordered
        (add_ordered
          (add_ordered
            (add_ordered (add_ordered (mul_ordered _ _) (mul_ordered _ _)) (mul_ordered _ _))
            (mul_ordered _ _))
          (mul_ordered _ _))
        (mul_ordered _ _))
      (mul_ordered _ _))
    (mul_ordered _ _)

theorem sinStep_eq (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    sinStep a v n i = ScaledHigherVelocityCache.Third.sinStep a v n i := by
  change sinStep a v n i = (sinStep a v n i).mul (ScaledInterval.point 1)
  exact (mul_point_one_eq _ (sinStep_ordered a v n i)).symm

theorem cosStep_eq (a : Tables) (v : Velocities) (n : ℕ) (i : Fin 3) :
    cosStep a v n i = ScaledHigherVelocityCache.Third.cosStep a v n i := by
  change cosStep a v n i = (cosStep a v n i).mul (ScaledInterval.point 1)
  exact (mul_point_one_eq _ (cosStep_ordered a v n i)).symm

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

theorem valid_iff (P d : ℕ) (a : Tables) (v : Velocities) :
    Valid P d a v ↔ ScaledHigherVelocityCache.Third.Valid P d a v := by
  unfold Valid ScaledHigherVelocityCache.Third.Valid
  simp only [sinStep_eq, cosStep_eq]

theorem cached_valid_of_bool (P d : ℕ) (a : Tables) (v : Velocities)
    (h : validBool P d a v = true) : ScaledHigherVelocityCache.Third.Valid P d a v :=
  (valid_iff P d a v).mp ((validBool_iff P d a v).mp h)

end Third
end ABCFlow.ScaledHigherOrderedSteps

