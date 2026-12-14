/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ParrySectionMeasure
import ABCFlow.FullSectionTube
import ABCFlow.CertifiedConsequences
import Mathlib.MeasureTheory.Function.LocallyIntegrable

/-! Actual physical roof and entropy comparisons for a probability lift of
 the manuscript Parry law. Existence, invariance and ergodicity of that lift
 are not asserted here. The physical return, code, edge bounds and symbolic
 law are the original installed objects. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
open scoped BigOperators
namespace ABCFlow.PhysicalParryRoof
open FullSectionFactor ParrySectionMeasure

/-- The actual first-return time uses the bound of the edge read by its code,
including the two different outgoing edges at N0. -/
theorem returnTime_le_declaredRoof (L : SectionLegData) (x : invariantSet L) :
    returnTime L x ≤ declaredRoof (code L x) := by
  let o := (evaluateHomeomorph L).symm x
  obtain ⟨e, hs, ht, _⟩ := o.property 0
  have he : code L x ∈ edgeCylinder e := by
    change (o.val 0).1 = Geometry.source e ∧ (o.val 1).1 = Geometry.target e
    exact ⟨hs.symm, ht.symm⟩
  have hf : IsFirstReturn sectionPlane (point (o.val 0)) (L.time e (o.val 0).2) := by
    simpa only [point, hs] using L.firstReturn e (o.val 0).2
  have htime : returnTime L x = L.time e (o.val 0).2 :=
    (roof_firstReturn L (o.val 0)).time_unique hf
  rw [htime]
  apply (L.time_bounds e (o.val 0).2).2.trans
  unfold declaredRoof
  have hnonneg (j : Fin 9) : 0 ≤ Geometry.upperTime j := by
    fin_cases j <;> norm_num [Geometry.upperTime]
  calc
    Geometry.upperTime e =
        (edgeCylinder e).indicator (fun _ => Geometry.upperTime e) (code L x) :=
      (indicator_of_mem he (fun _ => Geometry.upperTime e)).symm
    _ ≤ ∑ j : Fin 9, (edgeCylinder j).indicator (fun _ => Geometry.upperTime j) (code L x) :=
      Finset.single_le_sum (fun j _ => indicator_nonneg (fun _ _ => hnonneg j) _) (Finset.mem_univ e)

local instance physicalCompact (L : SectionLegData) : CompactSpace (invariantSet L) :=
  isCompact_iff_compactSpace.mp (invariantSet_compact L)

/-- The physical roof is integrable for every finite Borel measure on the
actual compact section set. -/
theorem returnTime_integrable (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsFiniteMeasure μ] : Integrable (returnTime L) μ := by
  simpa only [IntegrableOn, Measure.restrict_univ] using
    ((returnTime_continuous L).continuousOn.integrableOn_compact isCompact_univ :
      IntegrableOn (returnTime L) univ μ)

/-- The mean is strictly positive for every probability on the actual set. -/
theorem mean_returnTime_pos (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] : 0 < ∫ x, returnTime L x ∂μ := by
  obtain ⟨r, hr, hbound⟩ := returnTime_uniform_lower L
  have h := integral_mono (integrable_const r) (returnTime_integrable L μ) hbound
  have hrle : r ≤ ∫ x, returnTime L x ∂μ := by simpa using h
  exact hr.trans_le hrle

/-- Every actual probability lift has physical mean roof at most the declared
Parry mean; no physical roof integral is equated to the declared mean. -/
theorem mean_returnTime_le (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] (hpush : μ.map (code L) = law) :
    (∫ x, returnTime L x ∂μ) ≤ EntropyConstants.meanTime := by
  have hcode := (code_continuous L).measurable
  have hdecl : Integrable declaredRoof (μ.map (code L)) := by
    rw [hpush]
    exact declaredRoof_integrable
  have hmean : (∫ x, declaredRoof (code L x) ∂μ) = EntropyConstants.meanTime := by
    rw [← integral_map hcode.aemeasurable hdecl.aestronglyMeasurable, hpush]
    exact declaredRoof_mean
  rw [← hmean]
  exact integral_mono (returnTime_integrable L μ) (hdecl.comp_measurable hcode)
    (returnTime_le_declaredRoof L)

/-- The literal finite-observable supremum of infimum entropy rates is at
least log(root) for every probability pushing to the Parry law. An invariant
measure is needed to identify these infima with entropy limits; this lemma
alone does not assert invariance. -/
theorem return_metricEntropy_ge (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] (hpush : μ.map (code L) = law) :
    ENNReal.ofReal (Real.log EntropyConstants.root) ≤
      Foundations.Entropy.Metric.metricEntropy (returnMap L) μ (returnMap L).measurable := by
  rw [← law_entropy]
  exact Foundations.Entropy.Metric.metricEntropy_factor (returnMap L) symbolicShift
    μ law (returnMap L).measurable symbolicShift.measurable (code L)
    (code_continuous L).measurable hpush (code_semiconj L)

/-- The conditional physical measure comparison on the original certified
ABC full-section system for an explicitly invariant probability lift.
Existence or ergodicity of such a lift is not asserted here. -/
theorem certified_physical_roof_entropy_comparison
    (μ : Measure (invariantSet certifiedLegData)) [IsProbabilityMeasure μ]
    (hpres : MeasurePreserving (returnMap certifiedLegData) μ μ)
    (hpush : μ.map (code certifiedLegData) = law) :
    Integrable (returnTime certifiedLegData) μ ∧
    0 < (∫ x, returnTime certifiedLegData x ∂μ) ∧
    (∫ x, returnTime certifiedLegData x ∂μ) ≤ EntropyConstants.meanTime ∧
    ENNReal.ofReal (Real.log EntropyConstants.root) ≤
      Foundations.Entropy.Metric.metricEntropy (returnMap certifiedLegData) μ
        hpres.measurable :=
  ⟨returnTime_integrable _ μ, mean_returnTime_pos _ μ,
    mean_returnTime_le _ μ hpush, return_metricEntropy_ge _ μ hpush⟩

end ABCFlow.PhysicalParryRoof
