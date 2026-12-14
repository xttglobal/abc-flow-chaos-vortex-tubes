/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Observables

/-! Conditional inequalities for coordinates of one actual joint law;
Walters, Chapter 4, conditional entropy of finite partitions. -/
noncomputable section
open MeasureTheory
namespace Foundations.Entropy.Metric
open FiniteLaw
variable {X J K L : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [Fintype K] [MeasurableSpace K] [DiscreteMeasurableSpace K]
variable [Fintype L] [MeasurableSpace L] [DiscreteMeasurableSpace L]

/-- Comparing two actual observables by their averaged conditional entropy. -/
theorem partitionEntropy_le_add_conditional (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    partitionEntropy μ ξ hξ ≤ partitionEntropy μ η hη +
      conditionalPartitionEntropy μ ξ η hξ hη := by
  rw [← partitionEntropy_chain]
  exact partitionEntropy_map_le μ (fun x => (ξ x, η x)) (hξ.prodMk hη) Prod.fst

theorem conditionalPartitionEntropy_nonneg (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    0 ≤ conditionalPartitionEntropy μ ξ η hξ hη := condEntropy_nonneg _

/-- Additional actual conditioning cannot increase conditional entropy. -/
theorem conditionalPartitionEntropy_conditioning_le (μ : Measure X)
    [IsProbabilityMeasure μ] (ξ : X → J) (η : X → K) (ζ : X → L)
    (hξ : Measurable ξ) (hη : Measurable η) (hζ : Measurable ζ) :
    conditionalPartitionEntropy μ ξ (fun x => (η x, ζ x)) hξ (hη.prodMk hζ) ≤
      conditionalPartitionEntropy μ ξ ζ hξ hζ := by
  let p := observableLaw μ (fun x => ((ξ x, η x), ζ x)) ((hξ.prodMk hη).prodMk hζ)
  have h := condEntropy_conditioning_le p
  have h1 : map (fun z : (J × K) × L => (z.1.1, (z.1.2, z.2))) p =
      jointLaw μ ξ (fun x => (η x, ζ x)) hξ (hη.prodMk hζ) := by
    exact (observableLaw_map μ _ _ _).symm
  have h2 : mapFirst Prod.fst p = jointLaw μ ξ ζ hξ hζ := by
    exact (observableLaw_map μ _ _ _).symm
  rw [h1, h2] at h
  exact h

/-- Joining first coordinates is subadditive inside each actual conditioning fibre. -/
theorem conditionalPartitionEntropy_joint_le (μ : Measure X)
    [IsProbabilityMeasure μ] (ξ : X → J) (η : X → K) (ζ : X → L)
    (hξ : Measurable ξ) (hη : Measurable η) (hζ : Measurable ζ) :
    conditionalPartitionEntropy μ (fun x => (ξ x, η x)) ζ (hξ.prodMk hη) hζ ≤
      conditionalPartitionEntropy μ ξ ζ hξ hζ +
        conditionalPartitionEntropy μ η ζ hη hζ := by
  let p := jointLaw μ (fun x => (ξ x, η x)) ζ (hξ.prodMk hη) hζ
  have h := conditional_subadditive p
  have h1 : mapFirst Prod.fst p = jointLaw μ ξ ζ hξ hζ := by
    exact (observableLaw_map μ _ _ _).symm
  have h2 : mapFirst Prod.snd p = jointLaw μ η ζ hη hζ := by
    exact (observableLaw_map μ _ _ _).symm
  rw [h1, h2] at h
  exact h

end Foundations.Entropy.Metric
