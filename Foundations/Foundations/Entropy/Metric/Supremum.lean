/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Factors

/-! The full supremum over finite observables and its factor law;
Walters, Chapter 4, measure theoretic entropy and measurable conjugacy. -/
noncomputable section
open scoped ENNReal
open MeasureTheory Set
namespace Foundations.Entropy.Metric
variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]

/-- All finite canonical label sets are admitted; the value may be infinite. -/
def metricEntropy (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : Measurable T) : ℝ≥0∞ :=
  sSup {v | ∃ (k : ℕ) (ξ : X → Fin (k+1)) (hξ : Measurable ξ),
    v = ENNReal.ofReal (partitionEntropyRate T μ ξ hT hξ)}

theorem partitionEntropyRate_le_metricEntropy (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : Measurable T) (k : ℕ)
    (ξ : X → Fin (k+1)) (hξ : Measurable ξ) :
    ENNReal.ofReal (partitionEntropyRate T μ ξ hT hξ) ≤ metricEntropy T μ hT :=
  le_sSup ⟨k, ξ, hξ, rfl⟩

theorem metricEntropy_le (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : Measurable T) (c : ℝ≥0∞)
    (hc : ∀ (k : ℕ) (ξ : X → Fin (k+1)) (hξ : Measurable ξ),
      ENNReal.ofReal (partitionEntropyRate T μ ξ hT hξ) ≤ c) :
    metricEntropy T μ hT ≤ c := by
  apply sSup_le
  rintro v ⟨k, ξ, hξ, rfl⟩
  exact hc k ξ hξ

/-- Pulling back every canonical finite observable proves the actual factor inequality. -/
theorem metricEntropy_factor (T : X → X) (S : Y → Y)
    (μ : Measure X) [IsProbabilityMeasure μ] (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : Measurable T) (hS : Measurable S) (h : X → Y) (hh : Measurable h)
    (hp : μ.map h = ν) (hc : Function.Semiconj h T S) :
    metricEntropy S ν hS ≤ metricEntropy T μ hT := by
  apply metricEntropy_le
  intro k ξ hξ
  rw [← partitionEntropyRate_pullback T S μ ν hT hS h hh hp hc ξ hξ]
  exact partitionEntropyRate_le_metricEntropy T μ hT k (ξ ∘ h) (hξ.comp hh)

/-- An actual measurable equivalence gives equality by its two factor maps. -/
theorem metricEntropy_conjugacy (T : X → X) (S : Y → Y)
    (μ : Measure X) [IsProbabilityMeasure μ] (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : Measurable T) (hS : Measurable S) (e : X ≃ᵐ Y)
    (hp : μ.map e = ν) (hc : Function.Semiconj e T S) :
    metricEntropy T μ hT = metricEntropy S ν hS := by
  apply le_antisymm
  · apply metricEntropy_factor S T ν μ hS hT e.symm e.symm.measurable
    · rw [← hp, Measure.map_map e.symm.measurable e.measurable]
      simpa using Measure.map_id μ
    · intro y
      apply e.injective
      simpa using (hc (e.symm y)).symm
  · exact metricEntropy_factor T S μ ν hT hS e e.measurable hp hc

/-- Every nonempty finite label type is represented in the canonical supremum. -/
theorem finite_partitionEntropyRate_le_metricEntropy {J : Type*}
    [Fintype J] [Nonempty J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
    (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : Measurable T) (ξ : X → J) (hξ : Measurable ξ) :
    ENNReal.ofReal (partitionEntropyRate T μ ξ hT hξ) ≤ metricEntropy T μ hT := by
  have hc : Fintype.card J = (Fintype.card J - 1) + 1 := by
    have := Fintype.card_pos (α := J)
    omega
  let e : J ≃ Fin ((Fintype.card J - 1) + 1) :=
    (Fintype.equivFin J).trans (finCongr hc)
  rw [← partitionEntropyRate_relabel T μ hT ξ hξ e e.injective]
  exact partitionEntropyRate_le_metricEntropy T μ hT _ _ _

/-- The supremum has a concrete singleton-label member. -/
theorem metricEntropy_set_nonempty (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : Measurable T) :
    {v | ∃ (k : ℕ) (ξ : X → Fin (k+1)) (hξ : Measurable ξ),
      v = ENNReal.ofReal (partitionEntropyRate T μ ξ hT hξ)}.Nonempty := by
  exact ⟨_, 0, (fun _ => 0), measurable_const, rfl⟩

end Foundations.Entropy.Metric
