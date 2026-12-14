/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HalfOpenSuspension
import Foundations.Entropy.Suspension.UnitSlabEntropy
import Foundations.Entropy.Metric.Conull

/-! The actual physical ABC time-one entropy formula, with the original
section probability and literal normalized physical suspension measure. -/
noncomputable section
open Set MeasureTheory
open scoped ENNReal
namespace ABCFlow.PhysicalAbramov
open FullSectionFactor HalfOpenSuspension PhysicalSuspensionMeasure

local instance sectionCompact (L : SectionLegData) : CompactSpace (invariantSet L) :=
  isCompact_iff_compactSpace.mp (invariantSet_compact L)
local instance tubeCompact (L : SectionLegData) : CompactSpace (flowTube L) :=
  isCompact_iff_compactSpace.mp (flowTube_compact L)

theorem returnTime_bounds (L : SectionLegData) (x : invariantSet L) :
    8 ≤ returnTime L x ∧ returnTime L x ≤ 24 := by
  have hlo (e : Fin 9) : 8 ≤ Geometry.lowerTime e := by fin_cases e <;> norm_num [Geometry.lowerTime]
  have hhi (e : Fin 9) : Geometry.upperTime e ≤ 24 := by fin_cases e <;> norm_num [Geometry.upperTime]
  unfold returnTime FullSectionFactor.roof
  exact ⟨(hlo _).trans (L.time_bounds _ _).1,(L.time_bounds _ _).2.trans (hhi _)⟩

/-- Identifies the independently defined physical map, including exact roof hits. -/
theorem stripTimeMap_one_formula (L : SectionLegData) (p : halfOpenStrip L) :
    (stripTimeMap L 1 p).val = if p.val.2+1 < returnTime L p.val.1 then
      (p.val.1,p.val.2+1) else (returnMap L p.val.1,p.val.2+1-returnTime L p.val.1) := by
  by_cases h : p.val.2+1 < returnTime L p.val.1
  · rw [if_pos h,stripTimeMap_within L p 1 ⟨by linarith [p.property.1],h⟩]
  · rw [if_neg h]
    have hp : p.val.2+1-returnTime L p.val.1 ∈ Ico 0 (returnTime L (returnMap L p.val.1)) := by
      constructor
      · linarith
      · have hs : p.val.2 < returnTime L p.val.1 := p.property.2
        linarith [(returnTime_bounds L (returnMap L p.val.1)).1]
    have hc : returnClock L p.val.1 1 = returnTime L p.val.1 := by
      simpa only [returnClock_zero,Function.iterate_zero_apply,zero_add] using
        returnClock_succ L p.val.1 0
    have he := stripTimeMap_returnClock L p 1 1 (by
      simpa only [hc,Function.iterate_one] using hp)
    simpa only [hc,Function.iterate_one] using congrArg Subtype.val he

theorem stripProbability_eq (L : SectionLegData) (μ : Measure (invariantSet L)) :
    HalfOpenSuspension.stripProbability L μ =
      Foundations.Entropy.UnitSlab.stripProbability μ (returnTime L) := by
  have hm : (Foundations.Entropy.UnitSlab.stripProbability μ (returnTime L)).map
      (Subtype.val : Foundations.Entropy.UnitSlab.Strip (returnTime L) → invariantSet L × ℝ) =
      Foundations.Entropy.Suspension.normalizedStrip μ ⟨returnTime L,returnTime_continuous L⟩ := by
    rw [Foundations.Entropy.UnitSlab.stripProbability,Measure.map_smul,
      Foundations.Entropy.UnitSlab.rawStripMeasure_map_coe μ (returnTime L)
        (returnTime_continuous L).measurable]
    rfl
  apply (MeasurableEmbedding.subtype_coe (halfOpenStrip_measurable L)).map_injective
  exact (stripProbability_map_coe L μ).trans hm.symm

/-- The physical time-one map in its original strip coordinates has the
real-roof entropy formula for every preserving section probability. -/
theorem metricEntropy_strip (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] (hP : MeasurePreserving (returnMap L) μ μ) :
    letI := stripProbability_probability L μ
    Foundations.Entropy.Metric.metricEntropy (stripTimeMap L 1)
      (HalfOpenSuspension.stripProbability L μ) (stripTimeMap L 1).measurable =
      ENNReal.ofReal (1/(∫ x, returnTime L x ∂μ)) *
        Foundations.Entropy.Metric.metricEntropy (returnMap L) μ (returnMap L).continuous.measurable := by
  letI := stripProbability_probability L μ
  have hlow : ∀ x, 1 ≤ returnTime L x := fun x => by linarith [(returnTime_bounds L x).1]
  have he := Foundations.Entropy.UnitSlab.metricEntropy_unitFormula μ
    (returnMap L).toMeasurableEquiv hP (returnTime L) (returnTime_continuous L).measurable
    hlow 24 (fun x => (returnTime_bounds L x).2) (stripTimeMap L 1) (stripTimeMap L 1).measurable
    (stripTimeMap_one_formula L)
  have hh := he
  simp only [← stripProbability_eq L μ,Homeomorph.toMeasurableEquiv_coe] at hh
  convert hh using 1
  rfl

theorem metricEntropy_tube (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] (hP : MeasurePreserving (returnMap L) μ μ) :
    letI := tubeProbability_probability L μ
    Foundations.Entropy.Metric.metricEntropy (tubeFlow L 1) (tubeProbability L μ)
      ((tubeFlow L).continuous continuous_const continuous_id).measurable =
      ENNReal.ofReal (1/(∫ x, returnTime L x ∂μ)) *
        Foundations.Entropy.Metric.metricEntropy (returnMap L) μ (returnMap L).continuous.measurable := by
  letI := stripProbability_probability L μ
  letI := tubeProbability_probability L μ
  have he := Foundations.Entropy.Metric.metricEntropy_conjugacy (stripTimeMap L 1) (tubeFlow L 1)
    (HalfOpenSuspension.stripProbability L μ) (tubeProbability L μ)
    (stripTimeMap L 1).measurable ((tubeFlow L).continuous continuous_const continuous_id).measurable
    (stripEquiv L) (stripEquiv_preserving L μ).map_eq (stripTimeMap_conjugacy L 1)
  exact he.symm.trans (metricEntropy_strip L μ hP)

/-- Full metric entropy of the actual ABC time-one map under its independently
constructed normalized physical suspension probability. -/
theorem metricEntropy_flow (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] (hP : MeasurePreserving (returnMap L) μ μ) :
    letI := (normalizedFlowMeasure_spec L μ hP).1
    Foundations.Entropy.Metric.metricEntropy (torusFlow 1) (normalizedFlowMeasure L μ)
      (torusFlow.continuous continuous_const continuous_id).measurable =
      ENNReal.ofReal (1/(∫ x, returnTime L x ∂μ)) *
        Foundations.Entropy.Metric.metricEntropy (returnMap L) μ (returnMap L).continuous.measurable := by
  letI := (normalizedFlowMeasure_spec L μ hP).1
  letI := tubeProbability_probability L μ
  have he := Foundations.Entropy.Metric.metricEntropy_subtype (torusFlow 1) (normalizedFlowMeasure L μ)
    (torusFlow.continuous continuous_const continuous_id).measurable (flowTube L)
    (flowTube_compact L).isClosed.measurableSet (flowTube_mapsTo L 1)
    (tubeProbability L μ) (tubeProbability_map_coe L μ)
  change Foundations.Entropy.Metric.metricEntropy (tubeFlow L 1) (tubeProbability L μ) _ = _ at he
  exact he.symm.trans (metricEntropy_tube L μ hP)

end ABCFlow.PhysicalAbramov
