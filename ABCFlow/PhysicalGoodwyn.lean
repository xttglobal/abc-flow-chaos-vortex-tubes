/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalAbramov
import Foundations.Entropy.Metric.Goodwyn
import Mathlib.Dynamics.TopologicalEntropy.Semiconj

/-! Goodwyn comparison on the exact compact physical ABC flow tube, with
its existing normalized probability and its original unscaled time-one map. -/
noncomputable section
open Set MeasureTheory
open scoped ENNReal
namespace ABCFlow.PhysicalGoodwyn
open FullSectionFactor HalfOpenSuspension PhysicalSuspensionMeasure

local instance sectionCompact (L : SectionLegData) : CompactSpace (invariantSet L) :=
  isCompact_iff_compactSpace.mp (invariantSet_compact L)
local instance tubeCompact (L : SectionLegData) : CompactSpace (flowTube L) :=
  isCompact_iff_compactSpace.mp (flowTube_compact L)

/-- The comparison is applied to the actual compact tube, where the physical
time-one map is continuous, under its original literal suspension probability. -/
theorem metricEntropy_tube_le (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] (hP : MeasurePreserving (returnMap L) μ μ) :
    letI := tubeProbability_probability L μ
    (Foundations.Entropy.Metric.metricEntropy (tubeFlow L 1) (tubeProbability L μ)
      ((tubeFlow L).continuous continuous_const continuous_id).measurable : EReal) ≤
        Dynamics.coverEntropy (torusFlow 1) (flowTube L) := by
  letI := tubeProbability_probability L μ
  have hg := Foundations.Entropy.Metric.metricEntropy_le_coverEntropy (tubeProbability L μ)
    (tubeFlow L 1) ((tubeFlow L).continuous continuous_const continuous_id)
    (tubeProbability_invariant L μ hP 1)
  have he := Dynamics.coverEntropy_restrict (flowTube_mapsTo L 1)
  exact hg.trans_eq he

/-- Actual return entropy divided by the actual mean roof is bounded by the
topological entropy of the exact physical tube. -/
theorem entropy_quotient_le_tube (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] (hP : MeasurePreserving (returnMap L) μ μ) :
    ((ENNReal.ofReal (1/(∫ x, returnTime L x ∂μ)) *
      Foundations.Entropy.Metric.metricEntropy (returnMap L) μ
        (returnMap L).continuous.measurable : ℝ≥0∞) : EReal) ≤
      Dynamics.coverEntropy (torusFlow 1) (flowTube L) := by
  have hg := metricEntropy_tube_le L μ hP
  rw [PhysicalAbramov.metricEntropy_tube L μ hP] at hg
  exact hg

/-- The same comparison for the original normalized ambient flow probability. -/
theorem metricEntropy_flow_le_tube (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] (hP : MeasurePreserving (returnMap L) μ μ) :
    letI := (normalizedFlowMeasure_spec L μ hP).1
    (Foundations.Entropy.Metric.metricEntropy (torusFlow 1) (normalizedFlowMeasure L μ)
      (torusFlow.continuous continuous_const continuous_id).measurable : EReal) ≤
        Dynamics.coverEntropy (torusFlow 1) (flowTube L) := by
  letI := (normalizedFlowMeasure_spec L μ hP).1
  rw [PhysicalAbramov.metricEntropy_flow L μ hP]
  exact entropy_quotient_le_tube L μ hP

/-- Monotonicity places the same original physical entropy below torus entropy. -/
theorem metricEntropy_flow_le (L : SectionLegData) (μ : Measure (invariantSet L))
    [IsProbabilityMeasure μ] (hP : MeasurePreserving (returnMap L) μ μ) :
    letI := (normalizedFlowMeasure_spec L μ hP).1
    (Foundations.Entropy.Metric.metricEntropy (torusFlow 1) (normalizedFlowMeasure L μ)
      (torusFlow.continuous continuous_const continuous_id).measurable : EReal) ≤
        Dynamics.coverEntropy (torusFlow 1) univ := by
  exact (metricEntropy_flow_le_tube L μ hP).trans
    (Dynamics.coverEntropy_monotone (torusFlow 1) (subset_univ _))

end ABCFlow.PhysicalGoodwyn
