/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Names

/-! The canonical infimum entropy rate and Fekete convergence; Walters,
*An Introduction to Ergodic Theory*, Chapter 4, entropy relative to a partition. -/
noncomputable section
open scoped Topology
open MeasureTheory Filter Set
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- The rate is the infimum of the actual positive-length entropy quotients. -/
def partitionEntropyRate (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) : ℝ :=
  sInf ((fun n : ℕ => nameEntropy T μ ξ hT hξ n / n) '' Ici 1)

theorem nameEntropy_quotients_bddBelow (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) :
    BddBelow (range (fun n : ℕ => nameEntropy T μ ξ hT hξ n / n)) := by
  refine ⟨0, ?_⟩
  rintro _ ⟨n, rfl⟩
  exact div_nonneg (nameEntropy_nonneg T μ ξ hT hξ n) (Nat.cast_nonneg n)

theorem partitionEntropyRate_nonneg (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) :
    0 ≤ partitionEntropyRate T μ ξ hT hξ := by
  unfold partitionEntropyRate
  apply le_csInf (by exact ⟨_, 1, by simp, rfl⟩)
  rintro _ ⟨n, hn, rfl⟩
  exact div_nonneg (nameEntropy_nonneg T μ ξ hT hξ n) (Nat.cast_nonneg n)

theorem partitionEntropyRate_le_quotient (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ)
    (n : ℕ) (hn : 1 ≤ n) :
    partitionEntropyRate T μ ξ hT hξ ≤ nameEntropy T μ ξ hT hξ n / n := by
  exact csInf_le ((nameEntropy_quotients_bddBelow T μ ξ hT hξ).mono
    (image_subset_range _ _)) ⟨n, hn, rfl⟩

theorem partitionEntropyRate_le (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) :
    partitionEntropyRate T μ ξ hT hξ ≤ partitionEntropy μ ξ hξ := by
  simpa using partitionEntropyRate_le_quotient T μ ξ hT hξ 1 le_rfl

theorem partitionEntropyRate_le_log_card (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) :
    partitionEntropyRate T μ ξ hT hξ ≤ Real.log (Fintype.card J) :=
  (partitionEntropyRate_le T μ ξ hT hξ).trans (partitionEntropy_le_log_card μ ξ hξ)

/-- Fekete's limit is precisely the specified infimum; no limit is assumed. -/
theorem partitionEntropyRate_eq_lim (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ) (ξ : X → J)
    (hξ : Measurable ξ) : partitionEntropyRate T μ ξ hT.measurable hξ =
      (nameEntropy_subadditive T μ hT ξ hξ).lim := by
  rw [Subadditive.lim]
  rfl

theorem tendsto_nameEntropy_quotient (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ) (ξ : X → J)
    (hξ : Measurable ξ) :
    Tendsto (fun n : ℕ => nameEntropy T μ ξ hT.measurable hξ n / n)
      atTop (𝓝 (partitionEntropyRate T μ ξ hT.measurable hξ)) := by
  rw [partitionEntropyRate_eq_lim T μ hT ξ hξ]
  exact (nameEntropy_subadditive T μ hT ξ hξ).tendsto_lim
    (nameEntropy_quotients_bddBelow T μ ξ hT.measurable hξ)

end Foundations.Entropy.Metric
