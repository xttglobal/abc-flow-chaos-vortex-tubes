/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Observables
import Mathlib.Analysis.Subadditive

/-! Finite orbit names and stationary subadditivity; Walters, Chapter 4,
join partitions and the entropy of a measure preserving transformation. -/
noncomputable section
open scoped BigOperators ENNReal
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- The length zero name is the unique empty function. -/
def name (T : X → X) (ξ : X → J) (n : ℕ) (x : X) (i : Fin n) : J :=
  ξ ((T^[i.val]) x)

theorem measurable_name (T : X → X) (hT : Measurable T)
    (ξ : X → J) (hξ : Measurable ξ) (n : ℕ) : Measurable (name T ξ n) :=
  measurable_pi_lambda _ (fun i => hξ.comp (hT.iterate i.val))

/-- Entropy of the actual length-n orbit name. -/
def nameEntropy (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) (n : ℕ) : ℝ :=
  partitionEntropy μ (name T ξ n) (measurable_name T hT ξ hξ n)

theorem nameEntropy_nonneg (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) (n : ℕ) :
    0 ≤ nameEntropy T μ ξ hT hξ n := partitionEntropy_nonneg _ _ _

@[simp] theorem nameEntropy_zero (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) :
    nameEntropy T μ ξ hT hξ 0 = 0 := by
  have h := partitionEntropy_le_log_card μ (name T ξ 0) (measurable_name T hT ξ hξ 0)
  have hn := nameEntropy_nonneg T μ ξ hT hξ 0
  apply le_antisymm _ hn
  simpa [nameEntropy] using h

@[simp] theorem nameEntropy_one (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hT : Measurable T) (hξ : Measurable ξ) :
    nameEntropy T μ ξ hT hξ 1 = partitionEntropy μ ξ hξ := by
  have h := partitionEntropy_relabel μ (name T ξ 1) (measurable_name T hT ξ hξ 1)
    (fun w : Fin 1 → J => w 0) (by
      intro a b hab
      funext i
      have hi : i = 0 := Subsingleton.elim _ _
      simpa [hi] using hab)
  simpa [nameEntropy, name, Function.comp_def] using h.symm

/-- Splitting a word retains every coordinate, including the empty pieces. -/
def splitName (m n : ℕ) (w : Fin (m + n) → J) : (Fin m → J) × (Fin n → J) :=
  (fun i => w (Fin.castAdd n i), fun i => w (Fin.natAdd m i))

theorem splitName_injective (m n : ℕ) : Function.Injective (splitName (J := J) m n) := by
  intro a b h
  funext i
  refine Fin.addCases (fun j => ?_) (fun j => ?_) i
  · exact congrFun (congrArg Prod.fst h) j
  · exact congrFun (congrArg Prod.snd h) j

/-- The latter segment is the actual name after the m-th iterate. -/
theorem splitName_name (T : X → X) (ξ : X → J) (m n : ℕ) :
    splitName m n ∘ name T ξ (m + n) =
      fun x => (name T ξ m x, name T ξ n ((T^[m]) x)) := by
  funext x
  apply Prod.ext
  · rfl
  · funext i
    change ξ ((T^[m + i.val]) x) = ξ ((T^[i.val]) ((T^[m]) x))
    rw [Nat.add_comm m i.val, Function.iterate_add_apply]

/-- Stationary names satisfy subadditivity without an independence assumption. -/
theorem nameEntropy_subadditive (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : MeasurePreserving T μ μ) (ξ : X → J) (hξ : Measurable ξ) :
    Subadditive (nameEntropy T μ ξ hT.measurable hξ) := by
  intro m n
  have hs := partitionEntropy_relabel μ (name T ξ (m+n))
    (measurable_name T hT.measurable ξ hξ (m+n)) (splitName m n) (splitName_injective m n)
  have hj := partitionEntropy_joint_le μ (name T ξ m) (name T ξ n ∘ T^[m])
    (measurable_name T hT.measurable ξ hξ m)
    ((measurable_name T hT.measurable ξ hξ n).comp (hT.iterate m).measurable)
  have hp := congrArg entropy (observableLaw_pullback μ μ (T^[m])
    (hT.iterate m).measurable (hT.iterate m).map_eq (name T ξ n)
    (measurable_name T hT.measurable ξ hξ n))
  simp only [splitName_name] at hs
  change partitionEntropy μ (name T ξ n ∘ T^[m]) _ = _ at hp
  rw [hp] at hj
  change partitionEntropy μ (name T ξ (m+n)) _ ≤
    partitionEntropy μ (name T ξ m) _ + partitionEntropy μ (name T ξ n) _
  rw [← hs]
  exact hj

end Foundations.Entropy.Metric
