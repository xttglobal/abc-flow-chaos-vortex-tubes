/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.IntegerWindows

/-! Finite-window names and equality of their actual entropy rates;
Walters, Chapter 4, finite joins of translates of a partition. -/
noncomputable section
open scoped Topology
open MeasureTheory Filter
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- Read all overlapping length-(2m+1) windows from one forward word. -/
def assembleWindows (m n : ℕ) (w : Fin (n+2*m) → J) (i : Fin n)
    (j : Fin (2*m+1)) : J := w ⟨i.val+j.val, by omega⟩

/-- A window-name is an actual relabeling of a single longer name. -/
theorem name_window_eq (T : X ≃ᵐ X) (ξ : X → J) (m n : ℕ) :
    name T (window T ξ m) n = assembleWindows m n ∘
      (name T ξ (n+2*m) ∘ iterateZ T (-(m : ℤ))) := by
  funext x i j
  change ξ (iterateZ T ((j.val : ℤ)-m) ((T^[i.val]) x)) =
    ξ ((T^[i.val+j.val]) (iterateZ T (-(m : ℤ)) x))
  rw [← iterateZ_nat T i.val, ← iterateZ_nat T (i.val+j.val), ← iterateZ_add, ← iterateZ_add]
  congr 2
  push_cast
  ring

theorem nameEntropy_window_lower (T : X ≃ᵐ X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (m n : ℕ) :
    nameEntropy T μ ξ T.measurable hξ n ≤
      nameEntropy T μ (window T ξ m) T.measurable (measurable_window T ξ hξ m) n := by
  have h := nameEntropy_relabel_le T μ T.measurable (window T ξ m)
    (measurable_window T ξ hξ m) (fun w : Fin (2*m+1) → J => w ⟨m, by omega⟩) n
  simpa only [window_middle] using h

theorem nameEntropy_window_upper (T : X ≃ᵐ X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) (m n : ℕ) :
    nameEntropy T μ (window T ξ m) T.measurable (measurable_window T ξ hξ m) n ≤
      nameEntropy T μ ξ T.measurable hξ (n+2*m) := by
  have hm := measurable_name T T.measurable ξ hξ (n+2*m)
  have ht := iterateZ_measurePreserving T μ hT (-(m : ℤ))
  have h := partitionEntropy_map_le μ (name T ξ (n+2*m) ∘ iterateZ T (-(m : ℤ)))
    (hm.comp ht.measurable) (assembleWindows m n)
  have he := congrArg entropy (observableLaw_pullback μ μ (iterateZ T (-(m : ℤ)))
    ht.measurable ht.map_eq _ hm)
  change partitionEntropy μ _ _ = partitionEntropy μ _ _ at he
  rw [he] at h
  simpa only [nameEntropy, name_window_eq] using h

/-- Deleting the final c coordinates is an actual finite relabeling. -/
theorem nameEntropy_le_add_length (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : Measurable T) (ξ : X → J) (hξ : Measurable ξ) (n c : ℕ) :
    nameEntropy T μ ξ hT hξ n ≤ nameEntropy T μ ξ hT hξ (n+c) :=
  partitionEntropy_map_le μ (name T ξ (n+c)) (measurable_name T hT ξ hξ (n+c))
    (fun w : Fin (n+c) → J => fun i : Fin n => w (Fin.castAdd c i))

/-- Adding a fixed finite number of coordinates does not change the quotient limit. -/
theorem tendsto_nameEntropy_shifted_quotient (T : X → X) (μ : Measure X)
    [IsProbabilityMeasure μ] (hT : MeasurePreserving T μ μ)
    (ξ : X → J) (hξ : Measurable ξ) (c : ℕ) :
    Tendsto (fun n : ℕ => nameEntropy T μ ξ hT.measurable hξ (n+c) / n)
      atTop (𝓝 (partitionEntropyRate T μ ξ hT.measurable hξ)) := by
  have hl := tendsto_nameEntropy_quotient T μ hT ξ hξ
  have hz : Tendsto (fun n : ℕ => nameEntropy T μ ξ hT.measurable hξ c / (n : ℝ))
      atTop (𝓝 0) := tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le hl (by simpa using hl.add hz)
  · intro n
    exact div_le_div_of_nonneg_right (nameEntropy_le_add_length T μ hT.measurable ξ hξ n c)
      (Nat.cast_nonneg n : (0 : ℝ) ≤ n)
  · intro n
    simpa [add_div] using div_le_div_of_nonneg_right
      (nameEntropy_subadditive T μ hT ξ hξ n c) (Nat.cast_nonneg n : (0 : ℝ) ≤ n)

/-- Symmetric finite windows have exactly the original partition's rate. -/
theorem partitionEntropyRate_window (T : X ≃ᵐ X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) (m : ℕ) :
    partitionEntropyRate T μ (window T ξ m) T.measurable (measurable_window T ξ hξ m) =
      partitionEntropyRate T μ ξ T.measurable hξ := by
  apply le_antisymm
  · apply le_of_tendsto_of_tendsto
      (tendsto_nameEntropy_quotient T μ hT (window T ξ m) (measurable_window T ξ hξ m))
      (tendsto_nameEntropy_shifted_quotient T μ hT ξ hξ (2*m))
    exact Filter.Eventually.of_forall (fun n => div_le_div_of_nonneg_right
      (nameEntropy_window_upper T μ hT ξ hξ m n) (Nat.cast_nonneg n : (0 : ℝ) ≤ n))
  · apply le_of_tendsto_of_tendsto
      (tendsto_nameEntropy_quotient T μ hT ξ hξ)
      (tendsto_nameEntropy_quotient T μ hT (window T ξ m) (measurable_window T ξ hξ m))
    exact Filter.Eventually.of_forall (fun n => div_le_div_of_nonneg_right
      (nameEntropy_window_lower T μ ξ hξ m n) (Nat.cast_nonneg n : (0 : ℝ) ≤ n))

end Foundations.Entropy.Metric
