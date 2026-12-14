/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.ConditionalRelabeling
import Foundations.Entropy.Metric.ObservableIdentities

/-! Finite coordinate continuity of conditional entropy, including zero weights;
Walters, Chapter 4, continuity of entropy of finite partitions. -/
noncomputable section
open scoped Classical BigOperators Topology
open MeasureTheory
namespace Foundations.Entropy.Metric
open FiniteLaw
variable {X J K : Type*} [MeasurableSpace X]
variable [Fintype J] [Fintype K]

/-- The finite continuous weight expression H(X,Y)-H(Y), also defined off the simplex. -/
def conditionalWeightEntropy (w : J × K → ℝ) : ℝ :=
  (∑ z, Real.negMulLog (w z)) - ∑ k, Real.negMulLog (∑ j, w (j,k))

theorem continuous_conditionalWeightEntropy : Continuous (conditionalWeightEntropy (J := J) (K := K)) := by
  unfold conditionalWeightEntropy
  fun_prop

theorem finiteLaw_mass_map_univ {L : Type*} (p : FiniteLaw J) (f : J → L) (l : L) :
    (map f p).mass l = ∑ j, if f j = l then p.mass j else 0 := by
  rw [mass_map]
  apply Finset.sum_subset (Finset.subset_univ _)
  intro j _ hj
  simp [(mass_eq_zero p j).mpr hj]

theorem finiteLaw_mass_snd_univ (p : FiniteLaw (J × K)) (k : K) :
    (snd p).mass k = ∑ j, p.mass (j,k) := by
  rw [snd, finiteLaw_mass_map_univ, Fintype.sum_prod_type]
  simp

/-- The coordinate formula agrees with the conditional entropy `condEntropy` of an actual law. -/
theorem conditionalWeightEntropy_mass (p : FiniteLaw (J × K)) :
    conditionalWeightEntropy p.mass = condEntropy p := by
  have h1 := entropy_eq_sum_of_support_subset p Finset.univ (Finset.subset_univ _)
  have h2 := entropy_eq_sum_of_support_subset (snd p) Finset.univ (Finset.subset_univ _)
  have hc := chain_rule p
  simp only [conditionalWeightEntropy, ← finiteLaw_mass_snd_univ]
  rw [← h1, ← h2]
  linarith

variable [MeasurableSpace J] [DiscreteMeasurableSpace J]
variable [MeasurableSpace K] [DiscreteMeasurableSpace K]

/-- Conditioning an observable on itself has zero entropy, including null labels. -/
theorem conditionalPartitionEntropy_self (μ : Measure X) [IsProbabilityMeasure μ]
    (η : X → J) (hη : Measurable η) : conditionalPartitionEntropy μ η η hη hη = 0 := by
  rw [conditionalPartitionEntropy_eq_sub]
  have h := partitionEntropy_relabel μ η hη (fun j => (j,j))
    (by intro a b hab; exact congrArg Prod.fst hab)
  change partitionEntropy μ (fun x => (η x,η x)) _ = partitionEntropy μ η hη at h
  rw [h, sub_self]

/-- Actual joint coordinates vary by at most the disagreement measure. -/
theorem jointLaw_mass_disagreement_bound (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (η ζ : X → K) (hξ : Measurable ξ) (hη : Measurable η) (hζ : Measurable ζ)
    (z : J × K) :
    |(jointLaw μ ξ η hξ hη).mass z - (jointLaw μ ξ ζ hξ hζ).mass z| ≤
      (μ {x | η x ≠ ζ x}).toReal := by
  simp only [jointLaw, observableLaw_mass]
  refine (abs_measureReal_sub_le_measureReal_symmDiff
    ((hξ.prodMk hη) (measurableSet_singleton z)).nullMeasurableSet
    ((hξ.prodMk hζ) (measurableSet_singleton z)).nullMeasurableSet).trans ?_
  apply ENNReal.toReal_mono (measure_ne_top μ _)
  apply measure_mono
  intro x hx
  by_contra hn
  have he : η x = ζ x := by simpa using hn
  simpa [Set.mem_symmDiff, Set.mem_preimage, he] using hx

/-- A sufficiently small actual disagreement gives arbitrarily small conditional entropy. -/
theorem exists_disagreement_conditional_lt (μ : Measure X) [IsProbabilityMeasure μ]
    (η : X → J) (hη : Measurable η) (ε : ℝ) (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (ζ : X → J) (hζ : Measurable ζ),
      (μ {x | η x ≠ ζ x}).toReal < δ → conditionalPartitionEntropy μ η ζ hη hζ < ε := by
  let p := (jointLaw μ η η hη hη).mass
  have hp : conditionalWeightEntropy p = 0 := by
    rw [conditionalWeightEntropy_mass]
    exact conditionalPartitionEntropy_self μ η hη
  obtain ⟨δ, hδ, hd⟩ := (Metric.continuousAt_iff.mp
    (continuous_conditionalWeightEntropy (J := J) (K := J)).continuousAt) ε hε
  refine ⟨δ, hδ, ?_⟩
  intro ζ hζ hz
  have hdist : dist (jointLaw μ η ζ hη hζ).mass p < δ := by
    apply (dist_pi_lt_iff hδ).mpr
    intro z
    rw [Real.dist_eq]
    simpa [p, abs_sub_comm] using
      (jointLaw_mass_disagreement_bound μ η η ζ hη hη hζ z).trans_lt hz
  have h := hd hdist
  rw [hp, Real.dist_eq, sub_zero, conditionalWeightEntropy_mass] at h
  exact (le_abs_self _).trans_lt h

end Foundations.Entropy.Metric
