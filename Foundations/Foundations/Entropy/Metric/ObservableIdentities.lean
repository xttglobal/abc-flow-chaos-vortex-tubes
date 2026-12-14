/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.Observables

/-! The actual normalized measure entropy and finite observable boundary identities;
Walters, Chapter 4, finite measurable partitions and null atoms. -/
noncomputable section
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {X J : Type*} [MeasurableSpace X]
variable [Fintype J] [MeasurableSpace J] [DiscreteMeasurableSpace J]

/-- The ambient discrete measurable structure agrees with the finite-law structure. -/
theorem finiteLaw_entropy_measure (p : FiniteLaw J) :
    entropy p = measureEntropy p.toPMF.toMeasure := by
  have hm : (inferInstance : MeasurableSpace J) = ⊤ := by
    apply top_unique
    intro s _
    exact MeasurableSet.of_discrete
  cases hm
  exact entropy_eq_measureEntropy p

/-- Partition entropy is precisely entropy of the actual pushforward measure. -/
theorem partitionEntropy_eq_measureEntropy (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) :
    partitionEntropy μ ξ hξ = measureEntropy (μ.map ξ) := by
  rw [partitionEntropy, finiteLaw_entropy_measure, observableLaw_toMeasure]

/-- Zero-measure observable fibres really have zero weight. -/
theorem observableLaw_null (μ : Measure X) [IsProbabilityMeasure μ]
    (ξ : X → J) (hξ : Measurable ξ) (j : J) (hj : μ (ξ ⁻¹' {j}) = 0) :
    (observableLaw μ ξ hξ).mass j = 0 := by simp [hj]

/-- The constant observable has exactly one occupied atom. -/
theorem observableLaw_const (μ : Measure X) [IsProbabilityMeasure μ] (j : J) :
    observableLaw μ (fun _ => j) measurable_const = FiniteLaw.dirac j := by
  apply FiniteLaw.ext_mass
  intro k
  by_cases hk : j = k
  · subst k
    simp
  · rw [observableLaw_mass]
    simp [FiniteLaw.mass, FiniteLaw.dirac, PMF.pure_apply, hk, Ne.symm hk]

@[simp] theorem partitionEntropy_const (μ : Measure X) [IsProbabilityMeasure μ] (j : J) :
    partitionEntropy μ (fun _ => j) measurable_const = 0 := by
  simp [partitionEntropy, observableLaw_const]

end Foundations.Entropy.Metric
