/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.AlmostEverywhere

/-! Restriction to an actual measurable conull invariant subtype;
Walters, Chapter 4, measure theoretic isomorphisms modulo null sets. -/
noncomputable section
open MeasureTheory
namespace Foundations.Entropy.Metric
variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]

/-- The restricted system is the actual subtype map. -/
def restrictTransformation (T : X → X) (s : Set X) (hs : Set.MapsTo T s s) : s → s :=
  fun x => ⟨T x, hs x.property⟩

theorem measurable_restrictTransformation (T : X → X) (hT : Measurable T)
    (s : Set X) (hs : Set.MapsTo T s s) : Measurable (restrictTransformation T s hs) :=
  (hT.comp measurable_subtype_coe).subtype_mk

/-- The measure is the actual comap along the measurable subtype inclusion. -/
def conullMeasure (μ : Measure X) (s : Set X) : Measure s := μ.comap Subtype.val

theorem map_conullMeasure (μ : Measure X) (s : Set X) (hs : MeasurableSet s)
    (hc : ∀ᵐ x ∂μ, x ∈ s) : (conullMeasure μ s).map Subtype.val = μ := by
  rw [conullMeasure, map_comap_subtype_coe hs, Measure.restrict_eq_self_of_ae_mem hc]

theorem conullMeasure_isProbability (μ : Measure X) [IsProbabilityMeasure μ]
    (s : Set X) (hs : MeasurableSet s) (hc : ∀ᵐ x ∂μ, x ∈ s) :
    IsProbabilityMeasure (conullMeasure μ s) := by
  constructor
  have h := congrArg (fun ρ : Measure X => ρ Set.univ) (map_conullMeasure μ s hs hc)
  simpa [Measure.map_apply measurable_subtype_coe MeasurableSet.univ] using h

/-- Preservation descends to the actual restriction. -/
theorem restrictTransformation_measurePreserving (T : X → X) (μ : Measure X)
    (hT : MeasurePreserving T μ μ) (s : Set X) (hs : MeasurableSet s)
    (hc : ∀ᵐ x ∂μ, x ∈ s) (hi : Set.MapsTo T s s) :
    MeasurePreserving (restrictTransformation T s hi) (conullMeasure μ s) (conullMeasure μ s) := by
  refine ⟨measurable_restrictTransformation T hT.measurable s hi, ?_⟩
  apply (MeasurableEmbedding.subtype_coe hs).map_injective
  rw [Measure.map_map measurable_subtype_coe (measurable_restrictTransformation T hT.measurable s hi),
    map_conullMeasure μ s hs hc]
  change (conullMeasure μ s).map (T ∘ Subtype.val) = μ
  rw [← Measure.map_map hT.measurable measurable_subtype_coe, map_conullMeasure μ s hs hc, hT.map_eq]

/-- A measurable subtype carrying the ambient measure has the same full entropy. -/
theorem metricEntropy_subtype (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : Measurable T) (s : Set X) (hs : MeasurableSet s) (hi : Set.MapsTo T s s)
    (ν : Measure s) [IsProbabilityMeasure ν] (hp : ν.map Subtype.val = μ) :
    metricEntropy (restrictTransformation T s hi) ν (measurable_restrictTransformation T hT s hi) =
      metricEntropy T μ hT := by
  apply le_antisymm
  · apply metricEntropy_le
    intro k ξ hξ
    obtain ⟨η, hη, he⟩ := (MeasurableEmbedding.subtype_coe hs).exists_measurable_extend hξ
      (fun _ => inferInstance)
    have h := partitionEntropyRate_pullback (restrictTransformation T s hi) T ν μ
      (measurable_restrictTransformation T hT s hi) hT Subtype.val measurable_subtype_coe hp
      (fun _ => rfl) η hη
    simp only [he] at h
    rw [h]
    exact partitionEntropyRate_le_metricEntropy T μ hT k η hη
  · exact metricEntropy_factor (restrictTransformation T s hi) T ν μ
      (measurable_restrictTransformation T hT s hi) hT Subtype.val measurable_subtype_coe hp
      (fun _ => rfl)

/-- Conull restriction preserves the full canonical metric entropy. -/
theorem metricEntropy_conull (T : X → X) (μ : Measure X) [IsProbabilityMeasure μ]
    (hT : Measurable T) (s : Set X) (hs : MeasurableSet s)
    (hc : ∀ᵐ x ∂μ, x ∈ s) (hi : Set.MapsTo T s s) :
    letI := conullMeasure_isProbability μ s hs hc
    metricEntropy (restrictTransformation T s hi) (conullMeasure μ s)
      (measurable_restrictTransformation T hT s hi) = metricEntropy T μ hT := by
  letI := conullMeasure_isProbability μ s hs hc
  exact metricEntropy_subtype T μ hT s hs hi _ (map_conullMeasure μ s hs hc)

/-- Measurable conjugacy of the conull invariant restrictions preserves full entropy. -/
theorem metricEntropy_conull_conjugacy (T : X → X) (S : Y → Y)
    (μ : Measure X) [IsProbabilityMeasure μ] (ν : Measure Y) [IsProbabilityMeasure ν]
    (hT : Measurable T) (hS : Measurable S)
    (s : Set X) (hs : MeasurableSet s) (hcs : ∀ᵐ x ∂μ, x ∈ s) (his : Set.MapsTo T s s)
    (t : Set Y) (ht : MeasurableSet t) (hct : ∀ᵐ y ∂ν, y ∈ t) (hit : Set.MapsTo S t t)
    (e : s ≃ᵐ t) (hp : (conullMeasure μ s).map e = conullMeasure ν t)
    (he : Function.Semiconj e (restrictTransformation T s his) (restrictTransformation S t hit)) :
    metricEntropy T μ hT = metricEntropy S ν hS := by
  letI := conullMeasure_isProbability μ s hs hcs
  letI := conullMeasure_isProbability ν t ht hct
  rw [← metricEntropy_conull T μ hT s hs hcs his,
    ← metricEntropy_conull S ν hS t ht hct hit]
  exact metricEntropy_conjugacy _ _ _ _ _ _ e hp he

end Foundations.Entropy.Metric
