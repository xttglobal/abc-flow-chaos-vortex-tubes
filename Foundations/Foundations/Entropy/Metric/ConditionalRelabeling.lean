/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.ConditionalObservables

/-! Relabeling and conditioning of actual finite partitions; Walters,
Chapter 4, conditional entropy inequalities. -/
noncomputable section
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {X J K L : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [Fintype K] [MeasurableSpace K] [DiscreteMeasurableSpace K]
variable [Fintype L] [MeasurableSpace L] [DiscreteMeasurableSpace L]

theorem conditionalPartitionEntropy_eq_sub (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    conditionalPartitionEntropy μ ξ η hξ hη =
      partitionEntropy μ (fun x => (ξ x, η x)) (hξ.prodMk hη) -
        partitionEntropy μ η hη := by
  linarith [partitionEntropy_chain μ ξ η hξ hη]

/-- Injective relabeling of the first coordinate preserves conditional entropy. -/
theorem conditionalPartitionEntropy_relabel_first (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η)
    (f : J → L) (hf : Function.Injective f) :
    conditionalPartitionEntropy μ (f ∘ ξ) η ((measurable_of_finite f).comp hξ) hη =
      conditionalPartitionEntropy μ ξ η hξ hη := by
  rw [conditionalPartitionEntropy_eq_sub, conditionalPartitionEntropy_eq_sub]
  congr 1
  exact partitionEntropy_relabel μ (fun x => (ξ x, η x)) (hξ.prodMk hη)
    (fun z : J × K => (f z.1, z.2)) (by
      intro a b h
      apply Prod.ext
      · exact hf (congrArg (fun z : L × K => z.1) h)
      · exact congrArg (fun z : L × K => z.2) h)

/-- Injective relabeling of the conditioning coordinate preserves conditional entropy. -/
theorem conditionalPartitionEntropy_relabel_second (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η)
    (f : K → L) (hf : Function.Injective f) :
    conditionalPartitionEntropy μ ξ (f ∘ η) hξ ((measurable_of_finite f).comp hη) =
      conditionalPartitionEntropy μ ξ η hξ hη := by
  rw [conditionalPartitionEntropy_eq_sub, conditionalPartitionEntropy_eq_sub,
    partitionEntropy_relabel μ η hη f hf]
  congr 1
  exact partitionEntropy_relabel μ (fun x => (ξ x, η x)) (hξ.prodMk hη)
    (fun z : J × K => (z.1, f z.2)) (by
      intro a b h
      apply Prod.ext
      · exact congrArg (fun z : J × L => z.1) h
      · exact hf (congrArg (fun z : J × L => z.2) h))

/-- Forgetting some conditioning information can only increase conditional entropy. -/
theorem conditionalPartitionEntropy_map_conditioning_le (μ : Measure X)
    [IsProbabilityMeasure μ] (ξ : X → J) (η : X → K)
    (hξ : Measurable ξ) (hη : Measurable η) (f : K → L) :
    conditionalPartitionEntropy μ ξ η hξ hη ≤
      conditionalPartitionEntropy μ ξ (f ∘ η) hξ ((measurable_of_finite f).comp hη) := by
  have h := conditionalPartitionEntropy_conditioning_le μ ξ η (f ∘ η)
    hξ hη ((measurable_of_finite f).comp hη)
  have he := conditionalPartitionEntropy_relabel_second μ ξ η hξ hη
    (fun k => (k, f k)) (by intro a b hab; exact congrArg Prod.fst hab)
  exact he ▸ h

end Foundations.Entropy.Metric
