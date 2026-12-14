/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Powers
import Foundations.Entropy.Metric.RateComparison

/-! A fixed-block comparison for an actual probability factor.
The comparison observable may depend on the block N, but is held fixed
throughout the separate entropy-rate limit for T^N. -/
noncomputable section
open MeasureTheory
open scoped ENNReal
namespace Foundations.Entropy.Metric
variable {X Y J K : Type*} [MeasurableSpace X] [MeasurableSpace Y]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [Fintype K] [MeasurableSpace K] [DiscreteMeasurableSpace K]

/-- Apply rate comparison at time N to the whole N-name, then use the
actual probability factor and the proved entropy power inequality. -/
theorem partitionEntropyRate_fixed_block_le
    (T : X → X) (S : Y → Y) (μ : Measure X) [IsProbabilityMeasure μ]
    (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : MeasurePreserving T μ μ) (hS : MeasurePreserving S ν ν)
    (π : X → Y) (hπ : Measurable π) (hp : μ.map π = ν)
    (hc : Function.Semiconj π T S) (ξ : X → J) (hξ : Measurable ξ)
    (N : ℕ) (hN : 0 < N) (β : Y → K) (hβ : Measurable β) :
    (N : ℝ) * partitionEntropyRate T μ ξ hT.measurable hξ ≤
      N * partitionEntropyRate S ν β hS.measurable hβ +
      conditionalPartitionEntropy μ (name T ξ N) (β ∘ π)
        (measurable_name T hT.measurable ξ hξ N) (hβ.comp hπ) := by
  have h := partitionEntropyRate_le_add_conditional (T^[N]) μ (hT.iterate N)
    (name T ξ N) (β ∘ π) (measurable_name T hT.measurable ξ hξ N) (hβ.comp hπ)
  rw [partitionEntropyRate_iterate_block T μ hT ξ hξ N hN] at h
  rw [partitionEntropyRate_pullback (T^[N]) (S^[N]) μ ν
    (hT.iterate N).measurable (hS.iterate N).measurable π hπ hp (hc.iterate_right N) β hβ] at h
  exact h.trans (add_le_add_left (partitionEntropyRate_iterate_le S ν hS β hβ N hN) _)

/-- Vanishing per-coordinate error and a fixed finite block overhead suffice.
The universal N occurs after choosing C; no overhead depending on N is allowed. -/
theorem partitionEntropyRate_le_of_factored_block_bounds
    (T : X → X) (S : Y → Y) (μ : Measure X) [IsProbabilityMeasure μ]
    (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : MeasurePreserving T μ μ) (hS : MeasurePreserving S ν ν)
    (π : X → Y) (hπ : Measurable π) (hp : μ.map π = ν)
    (hc : Function.Semiconj π T S) (ξ : X → J) (hξ : Measurable ξ)
    (H : ℝ)
    (hbound : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ N : ℕ, 0 < N →
      ∃ (k : ℕ) (β : Y → Fin (k+1)) (hβ : Measurable β),
        partitionEntropyRate S ν β hS.measurable hβ ≤ H ∧
        conditionalPartitionEntropy μ (name T ξ N) (β ∘ π)
          (measurable_name T hT.measurable ξ hξ N) (hβ.comp hπ) ≤ C + N*ε) :
    partitionEntropyRate T μ ξ hT.measurable hξ ≤ H := by
  by_contra hnot
  have hgap : 0 < partitionEntropyRate T μ ξ hT.measurable hξ - H := sub_pos.mpr (lt_of_not_ge hnot)
  let ε := (partitionEntropyRate T μ ξ hT.measurable hξ - H)/2
  have hε : 0 < ε := half_pos hgap
  obtain ⟨C,hC⟩ := hbound ε hε
  obtain ⟨N,hN⟩ := exists_nat_gt (max (C/ε) 1)
  have hn1 : (1 : ℝ) < N := (le_max_right _ _).trans_lt hN
  have hn : 0 < N := by exact_mod_cast (lt_trans zero_lt_one hn1)
  have hcn : C < (N : ℝ)*ε := (div_lt_iff₀ hε).mp ((le_max_left _ _).trans_lt hN)
  obtain ⟨k,β,hβ,hbase,herr⟩ := hC N hn
  have h := partitionEntropyRate_fixed_block_le T S μ ν hT hS π hπ hp hc ξ hξ N hn β hβ
  have hb := mul_le_mul_of_nonneg_left hbase (Nat.cast_nonneg N : (0 : ℝ) ≤ N)
  dsimp [ε] at hcn herr
  nlinarith

/-- Each actual finite test is bounded by the real value of a finite full entropy. -/
theorem partitionEntropyRate_le_toReal_metricEntropy
    (S : Y → Y) (ν : Measure Y) [IsProbabilityMeasure ν] (hS : MeasurePreserving S ν ν)
    (k : ℕ) (β : Y → Fin (k+1)) (hβ : Measurable β)
    (hfinite : metricEntropy S ν hS.measurable ≠ ∞) :
    partitionEntropyRate S ν β hS.measurable hβ ≤ (metricEntropy S ν hS.measurable).toReal := by
  have h := ENNReal.toReal_mono hfinite (partitionEntropyRate_le_metricEntropy S ν hS.measurable k β hβ)
  simpa only [ENNReal.toReal_ofReal (partitionEntropyRate_nonneg S ν β hS.measurable hβ)] using h

/-- A sublinear-overhead conditional block approximation gives the full factor
entropy as an upper bound for this observable, including the infinite case. -/
theorem partitionEntropyRate_le_factor_of_block_approximation
    (T : X → X) (S : Y → Y) (μ : Measure X) [IsProbabilityMeasure μ]
    (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : MeasurePreserving T μ μ) (hS : MeasurePreserving S ν ν)
    (π : X → Y) (hπ : Measurable π) (hp : μ.map π = ν)
    (hc : Function.Semiconj π T S) (ξ : X → J) (hξ : Measurable ξ)
    (hbound : ∀ ε : ℝ, 0 < ε → ∃ C : ℝ, ∀ N : ℕ, 0 < N →
      ∃ (k : ℕ) (β : Y → Fin (k+1)) (hβ : Measurable β),
        conditionalPartitionEntropy μ (name T ξ N) (β ∘ π)
          (measurable_name T hT.measurable ξ hξ N) (hβ.comp hπ) ≤ C + N*ε) :
    ENNReal.ofReal (partitionEntropyRate T μ ξ hT.measurable hξ) ≤ metricEntropy S ν hS.measurable := by
  by_cases hfinite : metricEntropy S ν hS.measurable = ∞
  · simp [hfinite]
  have h := partitionEntropyRate_le_of_factored_block_bounds T S μ ν hT hS π hπ hp hc ξ hξ
    (metricEntropy S ν hS.measurable).toReal (by
      intro ε hε
      obtain ⟨C,hC⟩ := hbound ε hε
      refine ⟨C,?_⟩
      intro N hN
      obtain ⟨k,β,hβ,herr⟩ := hC N hN
      exact ⟨k,β,hβ,partitionEntropyRate_le_toReal_metricEntropy S ν hS k β hβ hfinite,herr⟩)
  exact (ENNReal.ofReal_le_ofReal h).trans_eq (ENNReal.ofReal_toReal hfinite)

end Foundations.Entropy.Metric
