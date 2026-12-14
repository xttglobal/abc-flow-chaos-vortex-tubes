/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalSuspensionMeasure
import Foundations.Entropy.Suspension.ErgodicMeasure

/-! Ergodicity of the whole actual ABC real flow for the normalized physical
suspension of the certified ergodic Parry section probability. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
namespace ABCFlow.PhysicalFlowErgodic
open FullSectionFactor PhysicalSuspensionMeasure PhysicalParryRoof ParrySectionMeasure

local instance sectionCompact (L : SectionLegData) : CompactSpace (invariantSet L) :=
  isCompact_iff_compactSpace.mp (invariantSet_compact L)

/-- Ergodicity refers to the additive action of every real physical flow time. -/
theorem normalizedFlowMeasure_ergodic (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ]
    (herg : Ergodic (returnMap L) μ) :
    letI : VAdd ℝ Torus := torusFlow.toAddAction.toVAdd
    ErgodicVAdd ℝ Torus (normalizedFlowMeasure L μ) := by
  exact Foundations.Entropy.Suspension.suspendedMeasure_ergodic torusFlow
    ⟨Subtype.val,continuous_subtype_val⟩ μ ⟨returnTime L,returnTime_continuous L⟩
    (fun x => (return_firstReturn L x).1.le) (mean_returnTime_pos L μ)
    (returnMap L) herg (returnMap_eq_flow L)

/-- The real-flow invariant-set law with every time map written explicitly,
independent of any ambient additive-action typeclass. -/
theorem normalizedFlowMeasure_aeconst (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ]
    (herg : Ergodic (returnMap L) μ) (A : Set Torus) (hA : MeasurableSet A)
    (hInv : ∀ t : ℝ, torusFlow t ⁻¹' A =ᵐ[normalizedFlowMeasure L μ] A) :
    Filter.EventuallyConst A (ae (normalizedFlowMeasure L μ)) := by
  exact Foundations.Entropy.Suspension.suspendedMeasure_ae_invariant_const torusFlow
    ⟨Subtype.val,continuous_subtype_val⟩ μ ⟨returnTime L,returnTime_continuous L⟩
    (fun x => (return_firstReturn L x).1.le) (mean_returnTime_pos L μ)
    (returnMap L) herg.toPreErgodic (returnMap_eq_flow L) A hA hInv

/-- One section witness supplies all section conclusions and an ergodic
real-flow probability with the exact normalized occupation law. No time-one
or ambient volume ergodicity, and no suspension entropy formula, is asserted. -/
theorem certified_ergodic_section_and_flow :
    letI : VAdd ℝ Torus := torusFlow.toAddAction.toVAdd
    ∃ (μ : Measure (invariantSet certifiedLegData)) (hprob : IsProbabilityMeasure μ),
      letI := hprob
      ∃ herg : Ergodic (returnMap certifiedLegData) μ,
        μ.map (code certifiedLegData) = law ∧
        Integrable (returnTime certifiedLegData) μ ∧
        0 < (∫ x, returnTime certifiedLegData x ∂μ) ∧
        (∫ x, returnTime certifiedLegData x ∂μ) ≤ EntropyConstants.meanTime ∧
        ENNReal.ofReal (Real.log EntropyConstants.root) ≤
          Foundations.Entropy.Metric.metricEntropy (returnMap certifiedLegData) μ herg.measurable ∧
        ∃ σ : Measure Torus, σ = normalizedFlowMeasure certifiedLegData μ ∧
          IsProbabilityMeasure σ ∧ σ (flowTube certifiedLegData)ᶜ = 0 ∧
          ErgodicVAdd ℝ Torus σ ∧
          (∀ t : ℝ, MeasurePreserving (torusFlow t) σ σ) ∧
          ∀ g : C(Torus, ℝ), (∫ y, g y ∂σ) =
            (∫ x, (∫ t in 0..returnTime certifiedLegData x, g (torusFlow t x)) ∂μ) /
              (∫ x, returnTime certifiedLegData x ∂μ) := by
  letI : VAdd ℝ Torus := torusFlow.toAddAction.toVAdd
  obtain ⟨μ,hprob,herg,hpush,hint,hpos,hmean,hent⟩ :=
    PhysicalErgodicParry.certified_ergodic_parry_roof_entropy
  letI := hprob
  obtain ⟨hflowprob,hcon,hinv,htest⟩ := normalizedFlowMeasure_spec certifiedLegData μ herg.toMeasurePreserving
  exact ⟨μ,hprob,herg,hpush,hint,hpos,hmean,hent,
    normalizedFlowMeasure certifiedLegData μ,rfl,hflowprob,hcon,
    normalizedFlowMeasure_ergodic certifiedLegData μ herg,hinv,htest⟩

end ABCFlow.PhysicalFlowErgodic
