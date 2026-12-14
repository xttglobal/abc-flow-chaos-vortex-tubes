/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Foundations.Entropy.Metric.AlgebraSelector
import Foundations.Entropy.Metric.ConditionalContinuity

/-! Actual finite partition approximation by a generating algebra; Walters,
Chapter 4, the approximation lemma used in the finite generator theorem. -/
noncomputable section
open scoped Classical BigOperators ENNReal symmDiff
open MeasureTheory Set
namespace Foundations.Entropy.Metric
variable {X : Type*} [MeasurableSpace X]

/-- The Mathlib set-ring approximation applies because the algebra contains the whole space. -/
theorem exists_algebra_set_symmDiff_lt (μ : Measure X) [IsFiniteMeasure μ]
    (C : Set (Set X)) (hC : IsSetRing C) (hu : Set.univ ∈ C)
    (hg : (inferInstance : MeasurableSpace X) = MeasurableSpace.generateFrom C)
    (s : Set X) (hs : MeasurableSet s) (ε : ℝ≥0∞) (hε : 0 < ε) :
    ∃ A ∈ C, μ (A ∆ s) < ε := by
  apply exists_measure_symmDiff_lt_of_generateFrom_isSetRing hC _ hg hs hε
  exact ⟨{Set.univ}, Set.countable_singleton _, by simpa, by simp⟩

/-- Every finite observable admits an algebra-valued approximation with small disagreement. -/
theorem exists_algebra_observable_disagreement_lt (μ : Measure X) [IsProbabilityMeasure μ]
    (C : Set (Set X)) (hC : IsSetRing C) (hu : Set.univ ∈ C)
    (hg : (inferInstance : MeasurableSpace X) = MeasurableSpace.generateFrom C)
    (q : ℕ) (η : X → Fin (q+1)) (hη : Measurable η) (δ : ℝ) (hδ : 0 < δ) :
    ∃ (ζ : X → Fin (q+1)) (hζ : Measurable ζ),
      (∀ j, ζ ⁻¹' {j} ∈ C) ∧ (μ {x | η x ≠ ζ x}).toReal < δ := by
  have hq : (0 : ℝ) < q+1 := by positivity
  have he : 0 < ENNReal.ofReal (δ / (q+1)) := ENNReal.ofReal_pos.mpr (div_pos hδ hq)
  choose A hAC hAerr using fun j : Fin (q+1) =>
    exists_algebra_set_symmDiff_lt μ C hC hu hg (η ⁻¹' {j}) (hη (measurableSet_singleton j)) _ he
  have hAm j : MeasurableSet (A j) :=
    hg.ge _ (MeasurableSpace.measurableSet_generateFrom (hAC j))
  refine ⟨algebraSelector q A, measurable_algebraSelector q A hAm,
    algebraSelector_fibre_mem q C hC hu A hAC, ?_⟩
  have hm : μ {x | η x ≠ algebraSelector q A x} ≤
      ∑ j : Fin (q+1), μ (A j ∆ (η ⁻¹' {j})) :=
    (measure_mono (algebraSelector_disagreement_subset q A η)).trans (measure_iUnion_fintype_le μ _)
  have hr j : (μ (A j ∆ (η ⁻¹' {j}))).toReal < δ / (q+1) := by
    have h := (ENNReal.toReal_lt_toReal (measure_ne_top μ _) ENNReal.ofReal_ne_top).mpr (hAerr j)
    simpa [ENNReal.toReal_ofReal (div_nonneg hδ.le hq.le)] using h
  have hs : (∑ j : Fin (q+1), (μ (A j ∆ (η ⁻¹' {j}))).toReal) < δ := by
    calc
      _ < ∑ _j : Fin (q+1), δ / (q+1) :=
        Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty (fun j _ => hr j)
      _ = δ := by simp; field_simp
  have ht := ENNReal.toReal_mono (by simp) hm
  rw [ENNReal.toReal_sum (fun j _ => measure_ne_top μ _)] at ht
  exact ht.trans_lt hs

/-- Approximation has arbitrarily small actual conditional entropy. -/
theorem exists_algebra_observable_conditional_lt (μ : Measure X) [IsProbabilityMeasure μ]
    (C : Set (Set X)) (hC : IsSetRing C) (hu : Set.univ ∈ C)
    (hg : (inferInstance : MeasurableSpace X) = MeasurableSpace.generateFrom C)
    (q : ℕ) (η : X → Fin (q+1)) (hη : Measurable η) (ε : ℝ) (hε : 0 < ε) :
    ∃ (ζ : X → Fin (q+1)) (hζ : Measurable ζ),
      (∀ j, ζ ⁻¹' {j} ∈ C) ∧ conditionalPartitionEntropy μ η ζ hη hζ < ε := by
  obtain ⟨δ, hδ, hd⟩ := exists_disagreement_conditional_lt μ η hη ε hε
  obtain ⟨ζ, hζ, hCζ, hζerr⟩ := exists_algebra_observable_disagreement_lt μ C hC hu hg q η hη δ hδ
  exact ⟨ζ, hζ, hCζ, hd ζ hζ hζerr⟩

end Foundations.Entropy.Metric
