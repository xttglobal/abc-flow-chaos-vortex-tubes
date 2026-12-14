/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.GeneratorApproximation
import Foundations.Entropy.Metric.WindowRate
import Foundations.Entropy.Metric.RateComparison
import Foundations.Entropy.Metric.Supremum

/-! The actual finite-generator entropy theorem; Walters,
*An Introduction to Ergodic Theory*, Chapter 4, the Kolmogorov-Sinai generator theorem. -/
noncomputable section
open scoped ENNReal
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [Nonempty J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- A generating observable bounds every actual finite-observable rate. -/
theorem partitionEntropyRate_le_generator (T : X ≃ᵐ X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ)
    (ξ : X → J) (hξ : Measurable ξ) (hg : IsGenerator T ξ)
    (q : ℕ) (η : X → Fin (q+1)) (hη : Measurable η) :
    partitionEntropyRate T μ η T.measurable hη ≤ partitionEntropyRate T μ ξ T.measurable hξ := by
  apply le_of_forall_pos_le_add
  intro ε hε
  obtain ⟨m, f, hf⟩ := exists_window_conditional_lt T μ ξ hξ hg q η hη ε hε
  have h := partitionEntropyRate_le_add_conditional T μ hT η (f ∘ window T ξ m) hη
    ((measurable_of_finite f).comp (measurable_window T ξ hξ m))
  have hr := partitionEntropyRate_relabel_le T μ hT (window T ξ m) (measurable_window T ξ hξ m) f
  rw [partitionEntropyRate_window T μ hT ξ hξ m] at hr
  exact h.trans (add_le_add hr hf.le)

/-- The full supremum over actual finite observables is computed by a genuine finite generator. -/
theorem metricEntropy_eq_generator (T : X ≃ᵐ X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ)
    (ξ : X → J) (hξ : Measurable ξ) (hg : IsGenerator T ξ) :
    metricEntropy T μ T.measurable = ENNReal.ofReal (partitionEntropyRate T μ ξ T.measurable hξ) := by
  apply le_antisymm
  · apply metricEntropy_le
    intro q η hη
    exact ENNReal.ofReal_le_ofReal (partitionEntropyRate_le_generator T μ hT ξ hξ hg q η hη)
  · exact finite_partitionEntropyRate_le_metricEntropy T μ T.measurable ξ hξ

end Foundations.Entropy.Metric
