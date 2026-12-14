/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.CoordinateConditional
import Foundations.Entropy.Metric.Factors

/-! Conditional comparison of actual partition entropy rates; Walters,
Chapter 4, the conditional entropy bound for finite names. -/
noncomputable section
open scoped BigOperators Topology
open MeasureTheory Filter
namespace Foundations.Entropy.Metric
variable {X Y J K : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [Fintype K] [MeasurableSpace K] [DiscreteMeasurableSpace K]

theorem conditionalPartitionEntropy_pullback (μ : Measure X) [IsProbabilityMeasure μ]
    (ν : Measure Y) [IsProbabilityMeasure ν] (h : X → Y) (hh : Measurable h)
    (hp : μ.map h = ν) (ξ : Y → J) (η : Y → K)
    (hξ : Measurable ξ) (hη : Measurable η) :
    conditionalPartitionEntropy μ (ξ ∘ h) (η ∘ h) (hξ.comp hh) (hη.comp hh) =
      conditionalPartitionEntropy ν ξ η hξ hη := by
  exact congrArg condEntropy (observableLaw_pullback μ ν h hh hp
    (fun x => (ξ x, η x)) (hξ.prodMk hη))

/-- Stationarity turns the coordinatewise conditional sum into n identical terms. -/
theorem conditionalPartitionEntropy_names_le (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ)
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) (n : ℕ) :
    conditionalPartitionEntropy μ (name T ξ n) (name T η n)
      (measurable_name T hT.measurable ξ hξ n) (measurable_name T hT.measurable η hη n) ≤
      n * conditionalPartitionEntropy μ ξ η hξ hη := by
  have h := conditionalPartitionEntropy_coordinates_le μ n (name T ξ n) (name T η n)
    (measurable_name T hT.measurable ξ hξ n) (measurable_name T hT.measurable η hη n)
  have he (i : Fin n) : conditionalPartitionEntropy μ
      (fun x => name T ξ n x i) (fun x => name T η n x i)
      ((measurable_pi_apply i).comp (measurable_name T hT.measurable ξ hξ n))
      ((measurable_pi_apply i).comp (measurable_name T hT.measurable η hη n)) =
        conditionalPartitionEntropy μ ξ η hξ hη :=
    conditionalPartitionEntropy_pullback μ μ (T^[i.val]) (hT.iterate i.val).measurable
      (hT.iterate i.val).map_eq ξ η hξ hη
  simp_rw [he] at h
  simpa using h

theorem nameEntropy_le_add_conditional (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ)
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) (n : ℕ) :
    nameEntropy T μ ξ hT.measurable hξ n ≤ nameEntropy T μ η hT.measurable hη n +
      n * conditionalPartitionEntropy μ ξ η hξ hη :=
  (partitionEntropy_le_add_conditional μ (name T ξ n) (name T η n) _ _).trans
    (add_le_add le_rfl (conditionalPartitionEntropy_names_le T μ hT ξ η hξ hη n))

/-- Dividing genuine finite-name inequalities and taking their proved limits. -/
theorem partitionEntropyRate_le_add_conditional (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ)
    (ξ : X → J) (η : X → K) (hξ : Measurable ξ) (hη : Measurable η) :
    partitionEntropyRate T μ ξ hT.measurable hξ ≤
      partitionEntropyRate T μ η hT.measurable hη + conditionalPartitionEntropy μ ξ η hξ hη := by
  apply le_of_tendsto_of_tendsto (tendsto_nameEntropy_quotient T μ hT ξ hξ)
    ((tendsto_nameEntropy_quotient T μ hT η hη).add_const _)
  filter_upwards [eventually_ge_atTop 1] with n hn
  have hn0 : (n : ℝ) ≠ 0 := by exact_mod_cast (Nat.ne_of_gt (lt_of_lt_of_le Nat.zero_lt_one hn))
  have h := div_le_div_of_nonneg_right (nameEntropy_le_add_conditional T μ hT ξ η hξ hη n)
    (Nat.cast_nonneg n : (0 : ℝ) ≤ n)
  simpa [add_div, mul_div_cancel_left₀ _ hn0] using h

end Foundations.Entropy.Metric
