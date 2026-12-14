/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.FiniteLaw

/-! Integration of finite measurable observables.

This is the simple-function integration formula for a finite measurable
partition. Signed values and null fibres are both included. -/
noncomputable section
open scoped BigOperators
open MeasureTheory Finset
namespace Foundations.Entropy.Markov
variable {X J : Type*} [MeasurableSpace X] [Fintype J] [DecidableEq J]
  [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- Finite fibres partition the domain, with no nonnull-fibre requirement. -/
theorem finite_observable_eq_sum (e : X → J) (U : J → ℝ) :
    (fun x => U (e x)) = ∑ j : J, Set.indicator {x | e x = j} (fun _ => U j) := by
  classical
  ext x
  simp [Set.indicator_apply]

/-- Every signed finite-valued measurable observable is integrable for a finite measure. -/
theorem finite_observable_integrable (μ : Measure X) [IsFiniteMeasure μ]
    (e : X → J) (he : Measurable e) (U : J → ℝ) : Integrable (fun x => U (e x)) μ := by
  rw [finite_observable_eq_sum]
  apply integrable_finsetSum'
  intro j _
  exact (integrable_const (U j)).indicator (he (measurableSet_singleton j))

/-- Integration against a finite measurable partition is its weighted finite sum. -/
theorem finite_observable_integral (μ : Measure X) [IsFiniteMeasure μ]
    (e : X → J) (he : Measurable e) (U : J → ℝ) :
    (∫ x, U (e x) ∂μ) = ∑ j, (μ {x | e x = j}).toReal * U j := by
  rw [show (fun x => U (e x)) = _ from finite_observable_eq_sum e U]
  change (∫ x, (∑ j, Set.indicator {x | e x = j} (fun _ => U j)) x ∂μ) = _
  simp_rw [Finset.sum_apply]
  rw [integral_finsetSum]
  · apply Finset.sum_congr rfl
    intro j _
    exact integral_indicator_const (U j) (he (measurableSet_singleton j))
  · intro j _
    exact (integrable_const (U j)).indicator (he (measurableSet_singleton j))

end Foundations.Entropy.Markov
