/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.ConditionalApproximation

/-! Uniform conditional continuity for observables with the same actual first
law, and hence for iterates of any probability-preserving endomorphism. -/
noncomputable section
open MeasureTheory
open scoped Topology
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- Fixing the first law fixes the diagonal law used in the continuity argument. -/
theorem jointLaw_self_eq_of_observableLaw_eq (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ η : X → J) (hξ : Measurable ξ) (hη : Measurable η)
    (hlaw : observableLaw μ η hη = observableLaw μ ξ hξ) :
    jointLaw μ η η hη hη = jointLaw μ ξ ξ hξ hξ := by
  have heη := observableLaw_map μ η hη (fun j => (j,j))
  have heξ := observableLaw_map μ ξ hξ (fun j => (j,j))
  change jointLaw μ η η hη hη = _ at heη
  change jointLaw μ ξ ξ hξ hξ = _ at heξ
  rw [heη,heξ,hlaw]

/-- One tolerance depends only on the fixed first law, not its realization. -/
theorem exists_sameLaw_disagreement_conditional_lt (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (ε : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (η ζ : X → J) (hη : Measurable η) (hζ : Measurable ζ),
      observableLaw μ η hη = observableLaw μ ξ hξ →
      (μ {x | η x ≠ ζ x}).toReal < δ → conditionalPartitionEntropy μ η ζ hη hζ < ε := by
  let p := (jointLaw μ ξ ξ hξ hξ).mass
  have hp : conditionalWeightEntropy p = 0 := by
    rw [conditionalWeightEntropy_mass]
    exact conditionalPartitionEntropy_self μ ξ hξ
  obtain ⟨δ,hδ,hd⟩ := (Metric.continuousAt_iff.mp
    (continuous_conditionalWeightEntropy (J := J) (K := J)).continuousAt) ε hε
  refine ⟨δ,hδ,?_⟩
  intro η ζ hη hζ hlaw herr
  have he := jointLaw_self_eq_of_observableLaw_eq μ ξ η hξ hη hlaw
  have hdist : dist (jointLaw μ η ζ hη hζ).mass p < δ := by
    apply (dist_pi_lt_iff hδ).mpr
    intro z
    rw [Real.dist_eq]
    have hb := (jointLaw_mass_disagreement_bound μ η η ζ hη hη hζ z).trans_lt herr
    rw [he] at hb
    simpa only [p,abs_sub_comm] using hb
  have hh := hd hdist
  rw [hp,Real.dist_eq,sub_zero,conditionalWeightEntropy_mass] at hh
  exact (le_abs_self _).trans_lt hh

/-- A single error tolerance works at every forward iterate of an arbitrary
preserving measurable map; no inverse or ergodicity premise is used. -/
theorem exists_endomorphism_iterate_disagreement_conditional_lt
    (μ : Measure X) [IsProbabilityMeasure μ] (T : X → X)
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ)
    (ε : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (n : ℕ) (ζ : X → J) (hζ : Measurable ζ),
      (μ {x | ξ ((T^[n]) x) ≠ ζ x}).toReal < δ →
      conditionalPartitionEntropy μ (ξ ∘ T^[n]) ζ (hξ.comp (hT.measurable.iterate n)) hζ < ε := by
  obtain ⟨δ,hδ,hbound⟩ := exists_sameLaw_disagreement_conditional_lt μ ξ hξ ε hε
  refine ⟨δ,hδ,?_⟩
  intro n ζ hζ herr
  apply hbound (ξ ∘ T^[n]) ζ (hξ.comp (hT.measurable.iterate n)) hζ
  · exact observableLaw_pullback μ μ (T^[n]) (hT.measurable.iterate n) (hT.iterate n).map_eq ξ hξ
  · exact herr

end Foundations.Entropy.Metric
