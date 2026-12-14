/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalParryRoof
import Foundations.Entropy.Lift.InvariantMeasure

/-! An actual invariant probability on the original certified ABC full-section
system, pushing under its original code to the Parry law. This removes the
existence and invariance premises from the physical roof/entropy comparison.
Ergodicity and a flow suspension measure are not asserted here. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
namespace ABCFlow.PhysicalParryLift
open FullSectionFactor ParrySectionMeasure PhysicalParryRoof

local instance physicalCompact (L : SectionLegData) : CompactSpace (invariantSet L) :=
  isCompact_iff_compactSpace.mp (invariantSet_compact L)

local instance symbolicCompact : CompactSpace admissible :=
  Function.Surjective.compactSpace (code_continuous certifiedLegData)
    (code_surjective certifiedLegData)

/-- The original eight-rectangle first-return system has an invariant
probability whose exact symbolic pushforward is the Parry law. -/
theorem exists_invariant_parry_lift (L : SectionLegData) :
    ∃ μ : Measure (invariantSet L), IsProbabilityMeasure μ ∧
      MeasurePreserving (returnMap L) μ μ ∧ μ.map (code L) = law := by
  exact Foundations.Entropy.Lift.exists_invariant_probability_lift
    ⟨returnMap L, (returnMap L).continuous⟩ symbolicShift
    ⟨code L, code_continuous L⟩ (code_surjective L) law
    law_ergodic.toMeasurePreserving (code_semiconj L)

/-- The actual certified return system has one invariant probability with
positive physical mean roof bounded by E_decl and metric entropy at least
log(root). All measure assertions refer to this same witness. -/
theorem certified_invariant_parry_roof_entropy :
    ∃ (μ : Measure (invariantSet certifiedLegData)) (hprob : IsProbabilityMeasure μ),
      letI := hprob
      ∃ hpres : MeasurePreserving (returnMap certifiedLegData) μ μ,
        μ.map (code certifiedLegData) = law ∧
        Integrable (returnTime certifiedLegData) μ ∧
        0 < (∫ x, returnTime certifiedLegData x ∂μ) ∧
        (∫ x, returnTime certifiedLegData x ∂μ) ≤ EntropyConstants.meanTime ∧
        ENNReal.ofReal (Real.log EntropyConstants.root) ≤
          Foundations.Entropy.Metric.metricEntropy (returnMap certifiedLegData) μ
            hpres.measurable := by
  obtain ⟨μ, hprob, hpres, hpush⟩ := exists_invariant_parry_lift certifiedLegData
  letI := hprob
  exact ⟨μ, hprob, hpres, hpush,
    certified_physical_roof_entropy_comparison μ hpres hpush⟩

end ABCFlow.PhysicalParryLift
