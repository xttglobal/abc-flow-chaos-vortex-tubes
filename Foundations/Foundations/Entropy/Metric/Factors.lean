/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Rate

/-! Actual finite-name and entropy-rate invariance under factors;
Walters, Chapter 4, factors of measure preserving transformations. -/
noncomputable section
open scoped Topology
open MeasureTheory Filter
namespace Foundations.Entropy.Metric
variable {X Y J K : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [Fintype K] [MeasurableSpace K] [DiscreteMeasurableSpace K]

/-- Pointwise semiconjugacy transports every finite name. -/
theorem name_pullback (T : X → X) (S : Y → Y) (h : X → Y)
    (hc : Function.Semiconj h T S) (ξ : Y → J) (n : ℕ) :
    name T (ξ ∘ h) n = name S ξ n ∘ h := by
  funext x i
  exact congrArg ξ (hc.iterate_right i.val x)

theorem nameEntropy_pullback (T : X → X) (S : Y → Y)
    (μ : Measure X) [IsProbabilityMeasure μ] (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : Measurable T) (hS : Measurable S) (h : X → Y) (hh : Measurable h)
    (hp : μ.map h = ν) (hc : Function.Semiconj h T S)
    (ξ : Y → J) (hξ : Measurable ξ) (n : ℕ) :
    nameEntropy T μ (ξ ∘ h) hT (hξ.comp hh) n = nameEntropy S ν ξ hS hξ n := by
  have he := congrArg entropy (observableLaw_pullback μ ν h hh hp (name S ξ n)
    (measurable_name S hS ξ hξ n))
  simpa only [nameEntropy, partitionEntropy, name_pullback T S h hc ξ n] using he

/-- The canonical infima agree because each actual finite-name law agrees. -/
theorem partitionEntropyRate_pullback (T : X → X) (S : Y → Y)
    (μ : Measure X) [IsProbabilityMeasure μ] (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : Measurable T) (hS : Measurable S) (h : X → Y) (hh : Measurable h)
    (hp : μ.map h = ν) (hc : Function.Semiconj h T S)
    (ξ : Y → J) (hξ : Measurable ξ) :
    partitionEntropyRate T μ (ξ ∘ h) hT (hξ.comp hh) =
      partitionEntropyRate S ν ξ hS hξ := by
  unfold partitionEntropyRate
  simp only [nameEntropy_pullback T S μ ν hT hS h hh hp hc ξ hξ]

/-- Coordinatewise finite relabeling acts on the genuine names. -/
theorem name_relabel (T : X → X) (ξ : X → J) (f : J → K) (n : ℕ) :
    name T (f ∘ ξ) n = (fun w : Fin n → J => f ∘ w) ∘ name T ξ n := rfl

theorem nameEntropy_relabel_le (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : Measurable T) (ξ : X → J) (hξ : Measurable ξ) (f : J → K) (n : ℕ) :
    nameEntropy T μ (f ∘ ξ) hT ((measurable_of_finite f).comp hξ) n ≤
      nameEntropy T μ ξ hT hξ n := by
  exact partitionEntropy_map_le μ (name T ξ n) (measurable_name T hT ξ hξ n)
    (fun w : Fin n → J => f ∘ w)

theorem nameEntropy_relabel (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : Measurable T) (ξ : X → J) (hξ : Measurable ξ) (f : J → K)
    (hf : Function.Injective f) (n : ℕ) :
    nameEntropy T μ (f ∘ ξ) hT ((measurable_of_finite f).comp hξ) n =
      nameEntropy T μ ξ hT hξ n := by
  apply partitionEntropy_relabel μ (name T ξ n) (measurable_name T hT ξ hξ n)
    (fun w : Fin n → J => f ∘ w)
  intro a b hab
  funext i
  exact hf (congrFun hab i)

theorem partitionEntropyRate_relabel (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : Measurable T) (ξ : X → J) (hξ : Measurable ξ)
    (f : J → K) (hf : Function.Injective f) :
    partitionEntropyRate T μ (f ∘ ξ) hT ((measurable_of_finite f).comp hξ) =
      partitionEntropyRate T μ ξ hT hξ := by
  unfold partitionEntropyRate
  simp only [nameEntropy_relabel T μ hT ξ hξ f hf]

theorem partitionEntropyRate_relabel_le (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ) (ξ : X → J)
    (hξ : Measurable ξ) (f : J → K) :
    partitionEntropyRate T μ (f ∘ ξ) hT.measurable ((measurable_of_finite f).comp hξ) ≤
      partitionEntropyRate T μ ξ hT.measurable hξ := by
  apply le_of_tendsto_of_tendsto
    (tendsto_nameEntropy_quotient T μ hT (f ∘ ξ) ((measurable_of_finite f).comp hξ))
    (tendsto_nameEntropy_quotient T μ hT ξ hξ)
  exact Filter.Eventually.of_forall (fun n => div_le_div_of_nonneg_right
    (nameEntropy_relabel_le T μ hT.measurable ξ hξ f n) (Nat.cast_nonneg n))

end Foundations.Entropy.Metric
