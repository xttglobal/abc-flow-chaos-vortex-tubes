/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.IntegerWindows
import Foundations.Entropy.Metric.Supremum

/-! Entropy is invariant under reversing an invertible measure preserving transformation;
Walters, Chapter 4, entropy of inverse transformations. -/
noncomputable section
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- Reverse every coordinate of a finite word. -/
def reverseWord (n : ℕ) (w : Fin n → J) (i : Fin n) : J := w i.rev

theorem reverseWord_injective (n : ℕ) : Function.Injective (reverseWord (J := J) n) := by
  intro a b h
  funext i
  simpa [reverseWord] using congrFun h i.rev

/-- A positive-length inverse name is a reversed forward name starting at the opposite endpoint. -/
theorem name_inverse_succ (T : X ≃ᵐ X) (ξ : X → J) (n : ℕ) :
    name T.symm ξ (n+1) = reverseWord (n+1) ∘
      (name T ξ (n+1) ∘ iterateZ T (-(n : ℤ))) := by
  funext x i
  change ξ ((T.symm^[i.val]) x) = ξ ((T^[i.rev.val]) (iterateZ T (-(n : ℤ)) x))
  rw [← iterateZ_neg_nat T i.val, ← iterateZ_nat T i.rev.val, ← iterateZ_add]
  congr 2
  rw [Fin.val_rev]
  omega

/-- The actual forward and inverse finite names have equal entropy. -/
theorem nameEntropy_inverse (T : X ≃ᵐ X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) (n : ℕ) :
    nameEntropy T.symm μ ξ T.symm.measurable hξ n = nameEntropy T μ ξ T.measurable hξ n := by
  cases n with
  | zero => simp
  | succ n =>
      have ht := iterateZ_measurePreserving T μ hT (-(n : ℤ))
      have hm := measurable_name T T.measurable ξ hξ (n+1)
      have he := partitionEntropy_relabel μ (name T ξ (n+1) ∘ iterateZ T (-(n : ℤ)))
        (hm.comp ht.measurable) (reverseWord (n+1)) (reverseWord_injective (n+1))
      have hp := congrArg entropy (observableLaw_pullback μ μ (iterateZ T (-(n : ℤ)))
        ht.measurable ht.map_eq _ hm)
      change partitionEntropy μ _ _ = partitionEntropy μ _ _ at hp
      rw [hp] at he
      simpa only [nameEntropy, name_inverse_succ] using he

theorem partitionEntropyRate_inverse (T : X ≃ᵐ X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) :
    partitionEntropyRate T.symm μ ξ T.symm.measurable hξ =
      partitionEntropyRate T μ ξ T.measurable hξ := by
  unfold partitionEntropyRate
  simp only [nameEntropy_inverse T μ hT ξ hξ]

/-- The full canonical supremum is unchanged by the actual inverse map. -/
theorem metricEntropy_inverse (T : X ≃ᵐ X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) :
    metricEntropy T.symm μ T.symm.measurable = metricEntropy T μ T.measurable := by
  unfold metricEntropy
  simp only [partitionEntropyRate_inverse T μ hT]

end Foundations.Entropy.Metric
