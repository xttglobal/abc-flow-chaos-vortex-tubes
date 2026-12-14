/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Supremum
import Mathlib.Logic.Equiv.Fin.Basic

/-! Exact finite-name regrouping for powers of a measure-preserving map. -/
noncomputable section
open MeasureTheory Filter Set
open scoped Topology ENNReal
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
    [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

def blockName (n k : ℕ) (w : Fin (n*k) → J) : Fin n → Fin k → J :=
  fun i j => w (finProdFinEquiv (i,j))

omit [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J] in
theorem blockName_injective (n k : ℕ) : Function.Injective (blockName (J := J) n k) := by
  intro a b he
  funext j
  obtain ⟨⟨i,q⟩,rfl⟩ := finProdFinEquiv.surjective j
  exact congrFun (congrFun he i) q

omit [MeasurableSpace X] [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J] in
theorem blockName_name (T : X → X) (ξ : X → J) (n k : ℕ) :
    blockName n k ∘ name T ξ (n*k) = name (T^[k]) (name T ξ k) n := by
  funext x i j
  change ξ ((T^[j.val+k*i.val]) x) = ξ ((T^[j.val]) (((T^[k])^[i.val]) x))
  rw [Function.iterate_add_apply,Function.iterate_mul]

theorem nameEntropy_iterate_block (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : Measurable T) (ξ : X → J) (hξ : Measurable ξ) (n k : ℕ) :
    nameEntropy (T^[k]) μ (name T ξ k) (hT.iterate k) (measurable_name T hT ξ hξ k) n =
      nameEntropy T μ ξ hT hξ (n*k) := by
  have he := partitionEntropy_relabel μ (name T ξ (n*k))
    (measurable_name T hT ξ hξ (n*k)) (blockName n k) (blockName_injective n k)
  simpa only [blockName_name,nameEntropy] using he

theorem partitionEntropyRate_iterate_block (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) (k : ℕ) (hk : 0 < k) :
    partitionEntropyRate (T^[k]) μ (name T ξ k) (hT.iterate k).measurable
      (measurable_name T hT.measurable ξ hξ k) =
      (k : ℝ) * partitionEntropyRate T μ ξ hT.measurable hξ := by
  have hm : Tendsto (fun n : ℕ => n*k) atTop atTop :=
    tendsto_atTop_mono (fun n => Nat.le_mul_of_pos_right n hk) tendsto_id
  have hlim : Tendsto
      (fun n : ℕ => (k : ℝ) * (nameEntropy T μ ξ hT.measurable hξ (n*k) / (n*k)))
      atTop (𝓝 ((k : ℝ) * partitionEntropyRate T μ ξ hT.measurable hξ)) :=
    tendsto_const_nhds.mul (by
      simpa only [Function.comp_def,Nat.cast_mul] using
        (tendsto_nameEntropy_quotient T μ hT ξ hξ).comp hm)
  have he : (fun n : ℕ => (k : ℝ) * (nameEntropy T μ ξ hT.measurable hξ (n*k) / (n*k))) =
      (fun n : ℕ => nameEntropy (T^[k]) μ (name T ξ k) (hT.iterate k).measurable
        (measurable_name T hT.measurable ξ hξ k) n / n) := by
    funext n
    rw [nameEntropy_iterate_block T μ hT.measurable ξ hξ n k]
    by_cases hn : n = 0
    · simp [hn]
    · have hnr : (n : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hn
      have hkr : (k : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr hk.ne'
      field_simp
  rw [he] at hlim
  exact tendsto_nhds_unique
    (tendsto_nameEntropy_quotient (T^[k]) μ (hT.iterate k) (name T ξ k)
      (measurable_name T hT.measurable ξ hξ k)) hlim

theorem partitionEntropyRate_iterate_le (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) (k : ℕ) (hk : 0 < k) :
    partitionEntropyRate (T^[k]) μ ξ (hT.iterate k).measurable hξ ≤
      (k : ℝ) * partitionEntropyRate T μ ξ hT.measurable hξ := by
  have he : (fun w : Fin k → J => w ⟨0,hk⟩) ∘ name T ξ k = ξ := by
    funext x
    simp [name]
  have h := partitionEntropyRate_relabel_le (T^[k]) μ (hT.iterate k)
    (name T ξ k) (measurable_name T hT.measurable ξ hξ k) (fun w => w ⟨0,hk⟩)
  simpa only [he,partitionEntropyRate_iterate_block T μ hT ξ hξ k hk] using h

/-- The full metric entropy power law, allowing infinite entropy and without
any ergodicity or invertibility premise. -/
theorem metricEntropy_iterate (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (k : ℕ) (hk : 0 < k) :
    metricEntropy (T^[k]) μ (hT.iterate k).measurable =
      (k : ℝ≥0∞) * metricEntropy T μ hT.measurable := by
  apply le_antisymm
  · apply metricEntropy_le
    intro j ξ hξ
    calc
      _ ≤ ENNReal.ofReal ((k : ℝ) * partitionEntropyRate T μ ξ hT.measurable hξ) :=
        ENNReal.ofReal_le_ofReal (partitionEntropyRate_iterate_le T μ hT ξ hξ k hk)
      _ = (k : ℝ≥0∞) * ENNReal.ofReal (partitionEntropyRate T μ ξ hT.measurable hξ) := by
        rw [ENNReal.ofReal_mul (Nat.cast_nonneg k),ENNReal.ofReal_natCast]
      _ ≤ _ := mul_le_mul_right (partitionEntropyRate_le_metricEntropy T μ hT.measurable j ξ hξ) _
  · change (k : ℝ≥0∞) * sSup _ ≤ _
    rw [ENNReal.mul_sSup]
    apply iSup_le
    intro v
    apply iSup_le
    rintro ⟨j,ξ,hξ,rfl⟩
    have h := finite_partitionEntropyRate_le_metricEntropy (T^[k]) μ (hT.iterate k).measurable
      (name T ξ k) (measurable_name T hT.measurable ξ hξ k)
    rw [partitionEntropyRate_iterate_block T μ hT ξ hξ k hk] at h
    simpa only [ENNReal.ofReal_mul (Nat.cast_nonneg k),ENNReal.ofReal_natCast] using h

end Foundations.Entropy.Metric
