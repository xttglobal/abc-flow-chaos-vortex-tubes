/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalParryLift
import Foundations.Entropy.Lift.ErgodicMeasure

/-! An actual ergodic probability on the original certified ABC full-section
return system, with exact Parry pushforward and the physical roof/entropy
comparison for that same measure. Suspension entropy remains separate. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
namespace ABCFlow.PhysicalErgodicParry
open FullSectionFactor ParrySectionMeasure PhysicalParryRoof

local instance physicalCompact (L : SectionLegData) : CompactSpace (invariantSet L) :=
  isCompact_iff_compactSpace.mp (invariantSet_compact L)

local instance symbolicCompact : CompactSpace admissible :=
  Function.Surjective.compactSpace (code_continuous certifiedLegData)
    (code_surjective certifiedLegData)

/-- An ergodic probability on the original eight-rectangle first-return
system whose exact symbolic pushforward is the Parry law. -/
theorem exists_ergodic_parry_lift (L : SectionLegData) :
    ∃ μ : Measure (invariantSet L), IsProbabilityMeasure μ ∧
      Ergodic (returnMap L) μ ∧ μ.map (code L) = law := by
  exact Foundations.Entropy.Lift.exists_ergodic_probability_lift
    ⟨returnMap L, (returnMap L).continuous⟩ symbolicShift
    ⟨code L, code_continuous L⟩ (code_surjective L) law
    law_ergodic (code_semiconj L)

/-- All assertions concern one actual ergodic section probability, with no
cone hypothesis or supplied physical-measure witness. -/
theorem certified_ergodic_parry_roof_entropy :
    ∃ (μ : Measure (invariantSet certifiedLegData)) (hprob : IsProbabilityMeasure μ),
      letI := hprob
      ∃ herg : Ergodic (returnMap certifiedLegData) μ,
        μ.map (code certifiedLegData) = law ∧
        Integrable (returnTime certifiedLegData) μ ∧
        0 < (∫ x, returnTime certifiedLegData x ∂μ) ∧
        (∫ x, returnTime certifiedLegData x ∂μ) ≤ EntropyConstants.meanTime ∧
        ENNReal.ofReal (Real.log EntropyConstants.root) ≤
          Foundations.Entropy.Metric.metricEntropy (returnMap certifiedLegData) μ
            herg.measurable := by
  obtain ⟨μ, hprob, herg, hpush⟩ := exists_ergodic_parry_lift certifiedLegData
  letI := hprob
  exact ⟨μ, hprob, herg, hpush,
    certified_physical_roof_entropy_comparison μ herg.toMeasurePreserving hpush⟩

end ABCFlow.PhysicalErgodicParry
