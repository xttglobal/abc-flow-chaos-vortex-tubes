/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.ConditionalIdentities
import Foundations.Entropy.MeasureBridge

/-! Actual finite observable laws and their entropy, as in Walters,
*An Introduction to Ergodic Theory*, Chapter 4, finite measurable partitions. -/
noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory
namespace Foundations.Entropy.Metric
open FiniteLaw
variable {X Y J K : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [Fintype K] [MeasurableSpace K] [DiscreteMeasurableSpace K]

/-- The weights are the measures of the genuine observable fibres. -/
def observableLaw (μ : Measure X) [IsProbabilityMeasure μ] (ξ : X → J)
    (hξ : Measurable ξ) : FiniteLaw J :=
  ofWeights Finset.univ (fun j => (μ (ξ ⁻¹' {j})).toReal)
    (fun _ => ENNReal.toReal_nonneg)
    (by
      rw [← ENNReal.toReal_sum (fun j _ => measure_ne_top μ _)]
      have h := sum_measure_preimage_singleton (μ := μ) Finset.univ (fun j _ => hξ (measurableSet_singleton j))
      simpa using congrArg ENNReal.toReal h)
    (by simp)

@[simp] theorem observableLaw_mass (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (j : J) :
    (observableLaw μ ξ hξ).mass j = (μ (ξ ⁻¹' {j})).toReal := by
  simp [observableLaw]

/-- Its measure is exactly the actual pushforward. -/
theorem observableLaw_toMeasure (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) :
    (observableLaw μ ξ hξ).toPMF.toMeasure = μ.map ξ := by
  apply Measure.ext_of_singleton
  intro j
  rw [PMF.toMeasure_apply_singleton _ _ (measurableSet_singleton j),
    Measure.map_apply hξ (measurableSet_singleton j)]
  apply (ENNReal.toReal_eq_toReal_iff' ((observableLaw μ ξ hξ).toPMF.apply_ne_top j)
    (measure_ne_top μ _)).mp
  exact observableLaw_mass μ ξ hξ j

/-- Equality of actual pushforwards determines the finite law. -/
theorem observableLaw_ext (μ : Measure X) [IsProbabilityMeasure μ]
    (ν : Measure Y) [IsProbabilityMeasure ν] (ξ : X → J) (η : Y → J)
    (hξ : Measurable ξ) (hη : Measurable η) (h : μ.map ξ = ν.map η) :
    observableLaw μ ξ hξ = observableLaw ν η hη := by
  apply ext_mass
  intro j
  simpa [Measure.map_apply hξ (measurableSet_singleton j),
    Measure.map_apply hη (measurableSet_singleton j)] using
    congrArg (fun ρ : Measure J => (ρ {j}).toReal) h

/-- Almost everywhere equal observables give identical laws, including null fibres. -/
theorem observableLaw_ae (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ η : X → J) (hξ : Measurable ξ) (hη : Measurable η) (h : ξ =ᵐ[μ] η) :
    observableLaw μ ξ hξ = observableLaw μ η hη :=
  observableLaw_ext μ μ ξ η hξ hη (Measure.map_congr h)

/-- Finite relabeling is the pushforward of the actual finite law. -/
theorem observableLaw_map (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (f : J → K) :
    observableLaw μ (f ∘ ξ) ((measurable_of_finite f).comp hξ) =
      map f (observableLaw μ ξ hξ) := by
  apply FiniteLaw.ext
  apply PMF.toMeasure_injective
  rw [observableLaw_toMeasure]
  change μ.map (f ∘ ξ) = ((observableLaw μ ξ hξ).toPMF.map f).toMeasure
  rw [← PMF.toMeasure_map f _ (measurable_of_finite f), observableLaw_toMeasure,
    Measure.map_map (measurable_of_finite f) hξ]

/-- Entropy of a genuine finite measurable partition. -/
def partitionEntropy (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) : ℝ := entropy (observableLaw μ ξ hξ)

theorem partitionEntropy_nonneg (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) : 0 ≤ partitionEntropy μ ξ hξ :=
  entropy_nonneg _

theorem partitionEntropy_le_log_card (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) :
    partitionEntropy μ ξ hξ ≤ Real.log (Fintype.card J) := by
  simpa [partitionEntropy] using entropy_le_log_card (observableLaw μ ξ hξ) Finset.univ (by simp)

theorem partitionEntropy_map_le (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (f : J → K) :
    partitionEntropy μ (f ∘ ξ) ((measurable_of_finite f).comp hξ) ≤
      partitionEntropy μ ξ hξ := by
  unfold partitionEntropy
  rw [observableLaw_map]
  exact entropy_map_le _ _

/-- Pullback along an actual measure factor preserves the law. -/
theorem observableLaw_pullback (μ : Measure X) [IsProbabilityMeasure μ]
    (ν : Measure Y) [IsProbabilityMeasure ν] (h : X → Y) (hh : Measurable h)
    (hp : μ.map h = ν) (ξ : Y → J) (hξ : Measurable ξ) :
    observableLaw μ (ξ ∘ h) (hξ.comp hh) = observableLaw ν ξ hξ := by
  apply observableLaw_ext
  rw [← Measure.map_map hξ hh, hp]

/-- The two coordinates belong to the same actual joint law. -/
def jointLaw (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    FiniteLaw (J × K) := observableLaw μ (fun x => (ξ x, η x)) (hξ.prodMk hη)

@[simp] theorem jointLaw_fst (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    fst (jointLaw μ ξ η hξ hη) = observableLaw μ ξ hξ := by
  exact (observableLaw_map μ (fun x => (ξ x, η x)) (hξ.prodMk hη) Prod.fst).symm

@[simp] theorem jointLaw_snd (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    snd (jointLaw μ ξ η hξ hη) = observableLaw μ η hη := by
  exact (observableLaw_map μ (fun x => (ξ x, η x)) (hξ.prodMk hη) Prod.snd).symm

/-- Conditional entropy conditions on the second actual observable. -/
def conditionalPartitionEntropy (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) : ℝ :=
    condEntropy (jointLaw μ ξ η hξ hη)

theorem partitionEntropy_chain (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    partitionEntropy μ (fun x => (ξ x, η x)) (hξ.prodMk hη) =
      partitionEntropy μ η hη + conditionalPartitionEntropy μ ξ η hξ hη := by
  have h := chain_rule (jointLaw μ ξ η hξ hη)
  rw [jointLaw_snd] at h
  exact h

theorem partitionEntropy_joint_le (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    partitionEntropy μ (fun x => (ξ x, η x)) (hξ.prodMk hη) ≤
      partitionEntropy μ ξ hξ + partitionEntropy μ η hη := by
  have h := joint_subadditive (jointLaw μ ξ η hξ hη)
  rw [jointLaw_fst, jointLaw_snd] at h
  exact h

theorem partitionEntropy_relabel (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (f : J → K) (hf : Function.Injective f) :
    partitionEntropy μ (f ∘ ξ) ((measurable_of_finite f).comp hξ) =
      partitionEntropy μ ξ hξ := by
  unfold partitionEntropy
  rw [observableLaw_map]
  exact entropy_map_of_injective _ _ hf

theorem partitionEntropy_ae (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ η : X → J) (hξ : Measurable ξ) (hη : Measurable η) (h : ξ =ᵐ[μ] η) :
    partitionEntropy μ ξ hξ = partitionEntropy μ η hη :=
  congrArg entropy (observableLaw_ae μ ξ η hξ hη h)

end Foundations.Entropy.Metric
