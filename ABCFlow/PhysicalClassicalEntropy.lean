/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalGoodwyn
import ABCFlow.PhysicalFlowErgodic

/-! The classical entropy chain for one actual certified ABC probability:
ergodic Parry lift, actual roof bound, Abramov, Goodwyn, and the certified rate. -/
noncomputable section
open Set MeasureTheory
open scoped ENNReal
namespace ABCFlow.PhysicalClassicalEntropy
open FullSectionFactor PhysicalSuspensionMeasure

/-- A bound on the actual mean roof is enough; no equality with the declared
edge-bound mean is asserted or used. -/
theorem metricEntropy_flow_ge_declared_rate (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ]
    (hP : MeasurePreserving (returnMap L) μ μ)
    (hmean : (∫ x, returnTime L x ∂μ) ≤ EntropyConstants.meanTime)
    (hbase : ENNReal.ofReal (Real.log EntropyConstants.root) ≤
      Foundations.Entropy.Metric.metricEntropy (returnMap L) μ hP.measurable) :
    letI := (normalizedFlowMeasure_spec L μ hP).1
    ENNReal.ofReal (Real.log EntropyConstants.root / EntropyConstants.meanTime) ≤
      Foundations.Entropy.Metric.metricEntropy (torusFlow 1) (normalizedFlowMeasure L μ)
        (torusFlow.continuous continuous_const continuous_id).measurable := by
  letI := (normalizedFlowMeasure_spec L μ hP).1
  rw [PhysicalAbramov.metricEntropy_flow L μ hP]
  have hpos := PhysicalParryRoof.mean_returnTime_pos L μ
  have hlog : 0 ≤ Real.log EntropyConstants.root :=
    (Real.log_pos EntropyConstants.root_gt_one).le
  calc
    ENNReal.ofReal (Real.log EntropyConstants.root / EntropyConstants.meanTime) ≤
        ENNReal.ofReal (Real.log EntropyConstants.root / (∫ x, returnTime L x ∂μ)) :=
      ENNReal.ofReal_le_ofReal (div_le_div_of_nonneg_left hlog hpos hmean)
    _ = ENNReal.ofReal (1/(∫ x, returnTime L x ∂μ)) *
        ENNReal.ofReal (Real.log EntropyConstants.root) := by
      rw [← ENNReal.ofReal_mul (by positivity)]
      congr 1
      ring
    _ ≤ _ := mul_le_mul_left' hbase _

/-- One existential certified section witness supplies a probability ergodic
for the whole real physical flow, with time-one metric entropy strictly above
0.01313139 and bounded by topological entropy on the exact compact flow tube. -/
theorem certified_ergodic_physical_entropy :
    letI : VAdd ℝ Torus := torusFlow.toAddAction.toVAdd
    ∃ (μ : Measure (invariantSet certifiedLegData)) (hprob : IsProbabilityMeasure μ),
      letI := hprob
      ∃ herg : Ergodic (returnMap certifiedLegData) μ,
        μ.map (code certifiedLegData) = ParrySectionMeasure.law ∧
        letI := (normalizedFlowMeasure_spec certifiedLegData μ herg.toMeasurePreserving).1
        ErgodicVAdd ℝ Torus (normalizedFlowMeasure certifiedLegData μ) ∧
        (∀ t : ℝ, MeasurePreserving (torusFlow t)
          (normalizedFlowMeasure certifiedLegData μ) (normalizedFlowMeasure certifiedLegData μ)) ∧
        (normalizedFlowMeasure certifiedLegData μ) (flowTube certifiedLegData)ᶜ = 0 ∧
        ENNReal.ofReal ((1313139 : ℝ) / 100000000) <
          Foundations.Entropy.Metric.metricEntropy (torusFlow 1)
            (normalizedFlowMeasure certifiedLegData μ)
            (torusFlow.continuous continuous_const continuous_id).measurable ∧
        (Foundations.Entropy.Metric.metricEntropy (torusFlow 1)
          (normalizedFlowMeasure certifiedLegData μ)
          (torusFlow.continuous continuous_const continuous_id).measurable : EReal) ≤
            Dynamics.coverEntropy (torusFlow 1) (flowTube certifiedLegData) := by
  letI : VAdd ℝ Torus := torusFlow.toAddAction.toVAdd
  obtain ⟨μ,hprob,herg,hpush,_hint,_hpos,hmean,hent⟩ :=
    PhysicalErgodicParry.certified_ergodic_parry_roof_entropy
  letI := hprob
  obtain ⟨hflowprob,hcon,hinv,_htest⟩ :=
    normalizedFlowMeasure_spec certifiedLegData μ herg.toMeasurePreserving
  letI := hflowprob
  refine ⟨μ,hprob,herg,hpush,
    PhysicalFlowErgodic.normalizedFlowMeasure_ergodic certifiedLegData μ herg,
    hinv,hcon,?_,PhysicalGoodwyn.metricEntropy_flow_le_tube certifiedLegData μ herg.toMeasurePreserving⟩
  have hrate : ENNReal.ofReal ((1313139 : ℝ)/100000000) <
      ENNReal.ofReal (Real.log EntropyConstants.root/EntropyConstants.meanTime) :=
    (ENNReal.ofReal_lt_ofReal_iff_of_nonneg (by norm_num)).mpr EntropyConstants.rate_gt
  exact hrate.trans_le (metricEntropy_flow_ge_declared_rate certifiedLegData μ
    herg.toMeasurePreserving hmean hent)

end ABCFlow.PhysicalClassicalEntropy
