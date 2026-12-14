/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Generator
import Foundations.Entropy.Markov

/-! The coordinate-zero generator of the actual two-sided Markov path space;
Walters, Chapter 4, and Parry, *Intrinsic Markov chains* (1964), entropy after Theorem 5. -/
noncomputable section
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {I : Type*} [Fintype I] [DecidableEq I] [Nonempty I]
  [MeasurableSpace I] [DiscreteMeasurableSpace I]

/-- The actual shift and its actual inverse on the product measurable path space. -/
def pathShiftEquiv : (ℤ → I) ≃ᵐ (ℤ → I) where
  toFun := Markov.shift
  invFun := Markov.unshift
  left_inv := Markov.unshift_shift
  right_inv := Markov.shift_unshift
  measurable_toFun := Markov.measurable_shift
  measurable_invFun := Markov.measurable_unshift

/-- The symbol at time zero, as an actual finite observable. -/
def coordinateZero (x : ℤ → I) : I := x 0

theorem measurable_coordinateZero : Measurable (coordinateZero (I := I)) := measurable_pi_apply 0

theorem shift_iterate_apply (n : ℕ) (x : ℤ → I) (k : ℤ) :
    (Markov.shift^[n]) x k = x (k+n) := by
  induction n generalizing k with
  | zero => simp
  | succ n ih =>
      rw [Function.iterate_succ_apply']
      change (Markov.shift^[n]) x (k+1) = _
      rw [ih]
      congr 1
      push_cast
      ring

theorem unshift_iterate_apply (n : ℕ) (x : ℤ → I) (k : ℤ) :
    (Markov.unshift^[n]) x k = x (k-n) := by
  induction n generalizing k with
  | zero => simp
  | succ n ih =>
      rw [Function.iterate_succ_apply']
      change (Markov.unshift^[n]) x (k-1) = _
      rw [ih]
      congr 1
      push_cast
      ring

theorem iterateZ_pathShift (a : ℤ) (x : ℤ → I) (k : ℤ) :
    iterateZ pathShiftEquiv a x k = x (k+a) := by
  cases a with
  | ofNat n => exact shift_iterate_apply n x k
  | negSucc n =>
      have he : Int.negSucc n = -((n+1 : ℕ) : ℤ) := by omega
      rw [he, iterateZ_neg_nat]
      simpa [pathShiftEquiv, sub_eq_add_neg] using unshift_iterate_apply (n+1) x k

/-- Integer translates of coordinate zero generate the product sigma algebra. -/
theorem coordinateZero_isGenerator : IsGenerator pathShiftEquiv (coordinateZero (I := I)) := by
  apply le_antisymm
  · change (⨆ k : ℤ, (inferInstance : MeasurableSpace I).comap (fun x : ℤ → I => x k)) ≤ _
    apply iSup_le
    intro k
    apply measurable_iff_comap_le.mp
    letI : MeasurableSpace (ℤ → I) := MeasurableSpace.generateFrom
      (orbitFibres pathShiftEquiv (coordinateZero (I := I)))
    apply measurable_to_countable'
    intro j
    apply MeasurableSpace.measurableSet_generateFrom
    refine ⟨k, j, ?_⟩
    ext x
    simp [coordinateZero, iterateZ_pathShift]
  · apply MeasurableSpace.generateFrom_le
    rintro s ⟨k, j, rfl⟩
    exact (measurable_coordinateZero.comp (measurable_iterateZ pathShiftEquiv k))
      (measurableSet_singleton j)

/-- Positive-length names are the actual Markov block evaluations `Markov.blockEval`. -/
theorem coordinateZero_name_succ (n : ℕ) :
    name pathShiftEquiv (coordinateZero (I := I)) (n+1) = Markov.blockEval 0 n := by
  funext x i
  simpa [name, coordinateZero, pathShiftEquiv, Markov.blockEval] using shift_iterate_apply i.val x 0

end Foundations.Entropy.Metric
