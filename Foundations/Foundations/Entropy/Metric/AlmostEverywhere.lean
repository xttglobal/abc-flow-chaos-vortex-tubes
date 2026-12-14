/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Supremum

/-! Null-set invariance and almost everywhere semiconjugacy for actual names;
Walters, Chapter 4, partitions modulo null sets and measure factors. -/
noncomputable section
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {X Y J : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- A common conull set carries equality at every nonnegative time. -/
theorem orbit_observable_ae (T : X → X) (μ : Measure X)
    (hT : MeasurePreserving T μ μ) (ξ η : X → J) (h : ξ =ᵐ[μ] η) :
    ∀ᵐ x ∂μ, ∀ n : ℕ, ξ ((T^[n]) x) = η ((T^[n]) x) := by
  apply ae_all_iff.mpr
  intro n
  exact (hT.iterate n).quasiMeasurePreserving.ae h

theorem name_ae (T : X → X) (μ : Measure X) (hT : MeasurePreserving T μ μ)
    (ξ η : X → J) (h : ξ =ᵐ[μ] η) (n : ℕ) :
    name T ξ n =ᵐ[μ] name T η n := by
  filter_upwards [orbit_observable_ae T μ hT ξ η h] with x hx
  exact funext (fun i => hx i.val)

theorem nameEntropy_ae (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ η : X → J)
    (hξ : Measurable ξ) (hη : Measurable η) (h : ξ =ᵐ[μ] η) (n : ℕ) :
    nameEntropy T μ ξ hT.measurable hξ n = nameEntropy T μ η hT.measurable hη n :=
  partitionEntropy_ae μ _ _ _ _ (name_ae T μ hT ξ η h n)

theorem partitionEntropyRate_ae (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ η : X → J)
    (hξ : Measurable ξ) (hη : Measurable η) (h : ξ =ᵐ[μ] η) :
    partitionEntropyRate T μ ξ hT.measurable hξ =
      partitionEntropyRate T μ η hT.measurable hη := by
  unfold partitionEntropyRate
  simp only [nameEntropy_ae T μ hT ξ η hξ hη h]

/-- The one-step intertwining identity propagates on a common conull set. -/
theorem semiconjugacy_iterate_ae (T : X → X) (S : Y → Y) (μ : Measure X)
    (hT : MeasurePreserving T μ μ) (h : X → Y)
    (hc : (h ∘ T) =ᵐ[μ] (S ∘ h)) :
    ∀ᵐ x ∂μ, ∀ n : ℕ, h ((T^[n]) x) = (S^[n]) (h x) := by
  have hall : ∀ᵐ x ∂μ, ∀ n : ℕ, h (T ((T^[n]) x)) = S (h ((T^[n]) x)) := by
    apply ae_all_iff.mpr
    intro n
    exact (hT.iterate n).quasiMeasurePreserving.ae hc
  filter_upwards [hall] with x hx
  intro n
  induction n with
  | zero => rfl
  | succ n ih =>
      rw [Function.iterate_succ_apply', hx n, ih, Function.iterate_succ_apply']

theorem nameEntropy_pullback_ae (T : X → X) (S : Y → Y)
    (μ : Measure X) [IsProbabilityMeasure μ] (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : MeasurePreserving T μ μ) (hS : Measurable S) (h : X → Y) (hh : Measurable h)
    (hp : μ.map h = ν) (hc : (h ∘ T) =ᵐ[μ] (S ∘ h))
    (ξ : Y → J) (hξ : Measurable ξ) (n : ℕ) :
    nameEntropy T μ (ξ ∘ h) hT.measurable (hξ.comp hh) n =
      nameEntropy S ν ξ hS hξ n := by
  have ha : name T (ξ ∘ h) n =ᵐ[μ] name S ξ n ∘ h := by
    filter_upwards [semiconjugacy_iterate_ae T S μ hT h hc] with x hx
    exact funext (fun i => congrArg ξ (hx i.val))
  have he := partitionEntropy_ae μ _ _
    (measurable_name T hT.measurable (ξ ∘ h) (hξ.comp hh) n)
    ((measurable_name S hS ξ hξ n).comp hh) ha
  exact he.trans (congrArg entropy (observableLaw_pullback μ ν h hh hp _ _))

theorem partitionEntropyRate_pullback_ae (T : X → X) (S : Y → Y)
    (μ : Measure X) [IsProbabilityMeasure μ] (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : MeasurePreserving T μ μ) (hS : Measurable S) (h : X → Y) (hh : Measurable h)
    (hp : μ.map h = ν) (hc : (h ∘ T) =ᵐ[μ] (S ∘ h))
    (ξ : Y → J) (hξ : Measurable ξ) :
    partitionEntropyRate T μ (ξ ∘ h) hT.measurable (hξ.comp hh) =
      partitionEntropyRate S ν ξ hS hξ := by
  unfold partitionEntropyRate
  simp only [nameEntropy_pullback_ae T S μ ν hT hS h hh hp hc ξ hξ]

theorem metricEntropy_factor_ae (T : X → X) (S : Y → Y)
    (μ : Measure X) [IsProbabilityMeasure μ] (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : MeasurePreserving T μ μ) (hS : Measurable S) (h : X → Y) (hh : Measurable h)
    (hp : μ.map h = ν) (hc : (h ∘ T) =ᵐ[μ] (S ∘ h)) :
    metricEntropy S ν hS ≤ metricEntropy T μ hT.measurable := by
  apply metricEntropy_le
  intro k ξ hξ
  rw [← partitionEntropyRate_pullback_ae T S μ ν hT hS h hh hp hc ξ hξ]
  exact partitionEntropyRate_le_metricEntropy T μ hT.measurable k _ _

end Foundations.Entropy.Metric
