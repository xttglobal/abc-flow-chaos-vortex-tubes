/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalErgodicParry
import Foundations.Entropy.Suspension.Strip

/-! The normalized actual orbit-occupation probability on the original full
section flow tube, and its ambient torus measure. All-time invariance is
proved, with literal normalized strip identification. Suspension dynamics
 and entropy transfer remain separate. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
namespace ABCFlow.PhysicalSuspensionMeasure
open FullSectionFactor ParrySectionMeasure PhysicalParryRoof

local instance sectionCompact (L : SectionLegData) : CompactSpace (invariantSet L) :=
  isCompact_iff_compactSpace.mp (invariantSet_compact L)
local instance tubeCompact (L : SectionLegData) : CompactSpace (flowTube L) :=
  isCompact_iff_compactSpace.mp (flowTube_compact L)

def sectionToTube (L : SectionLegData) : C(invariantSet L, flowTube L) :=
  ⟨fun x => ⟨x.val, subset_flowTube L x.property⟩,
    continuous_subtype_val.subtype_mk _⟩

def tubeFlow (L : SectionLegData) : Flow ℝ (flowTube L) :=
  torusFlow.restrict (flowTube_mapsTo L)

theorem tube_return_seam (L : SectionLegData) (x : invariantSet L) :
    tubeFlow L (returnTime L x) (sectionToTube L x) =
      sectionToTube L (returnMap L x) := by
  apply Subtype.ext
  exact returnMap_eq_flow L x

/-- A probability on the literal full-section tube with the normalized
physical orbit-occupation formula and all-real-time invariance. -/
theorem exists_tube_occupation_probability (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ]
    (hpres : MeasurePreserving (returnMap L) μ μ) :
    ∃ σ : Measure (flowTube L), IsProbabilityMeasure σ ∧
      (∀ t : ℝ, MeasurePreserving (tubeFlow L t) σ σ) ∧
      ∀ g : C(flowTube L, ℝ), (∫ y, g y ∂σ) =
        (∫ x, (∫ t in 0..returnTime L x,
          g (tubeFlow L t (sectionToTube L x))) ∂μ) / (∫ x, returnTime L x ∂μ) := by
  exact Foundations.Entropy.Suspension.exists_invariant_occupation_probability
    (tubeFlow L) (sectionToTube L) ⟨returnTime L, returnTime_continuous L⟩ μ
    (fun x => (return_firstReturn L x).1.le) (mean_returnTime_pos L μ)
    (returnMap L) hpres (tube_return_seam L)

/-- The same occupation measure on the actual torus, concentrated on the
exact full-section tube and preserved by every physical flow time. -/
theorem exists_ambient_occupation_probability (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ]
    (hpres : MeasurePreserving (returnMap L) μ μ) :
    ∃ σ : Measure Torus, IsProbabilityMeasure σ ∧ σ (flowTube L)ᶜ = 0 ∧
      (∀ t : ℝ, MeasurePreserving (torusFlow t) σ σ) ∧
      ∀ g : C(Torus, ℝ), (∫ y, g y ∂σ) =
        (∫ x, (∫ t in 0..returnTime L x, g (torusFlow t x)) ∂μ) /
          (∫ x, returnTime L x ∂μ) := by
  obtain ⟨ρ, hprob, hinv, htest⟩ := exists_tube_occupation_probability L μ hpres
  letI := hprob
  let σ := ρ.map (Subtype.val : flowTube L → Torus)
  have hmap : MeasurePreserving (Subtype.val : flowTube L → Torus) ρ σ :=
    ⟨measurable_subtype_coe, rfl⟩
  refine ⟨σ, Measure.isProbabilityMeasure_map measurable_subtype_coe.aemeasurable, ?_, ?_, ?_⟩
  · rw [Measure.map_apply measurable_subtype_coe (flowTube_compact L).isClosed.measurableSet.compl]
    have he : (Subtype.val : flowTube L → Torus) ⁻¹' (flowTube L)ᶜ = ∅ := by
      ext x
      simp only [mem_preimage, mem_compl_iff, mem_empty_iff_false, iff_false, not_not]
      exact x.property
    rw [he, measure_empty]
  · intro t
    exact hmap.of_semiconj (hinv t) (fun _ => rfl) (torusFlow.continuous_toFun t).measurable
  · intro g
    rw [integral_map measurable_subtype_coe.aemeasurable g.continuous.aestronglyMeasurable]
    exact htest (g.comp ⟨Subtype.val, continuous_subtype_val⟩)

/-- Actual physical flow-out, defined at all real times so no default value
outside the half-open strip is introduced. -/
def ambientStripFlow (L : SectionLegData) : C(invariantSet L × ℝ, Torus) :=
  ⟨fun p => torusFlow p.2 p.1, torusFlow.continuous continuous_snd
    (continuous_subtype_val.comp continuous_fst)⟩

/-- The literal normalized half-open product strip pushed by the actual flow. -/
def normalizedFlowMeasure (L : SectionLegData) (μ : Measure (invariantSet L)) : Measure Torus :=
  (Foundations.Entropy.Suspension.normalizedStrip μ
    ⟨returnTime L, returnTime_continuous L⟩).map (ambientStripFlow L)

theorem normalizedFlowMeasure_eq (L : SectionLegData) (μ : Measure (invariantSet L)) :
    normalizedFlowMeasure L μ =
      (ENNReal.ofReal (∫ x, returnTime L x ∂μ))⁻¹ •
        (((μ.prod volume).restrict {p : invariantSet L × ℝ |
          0 ≤ p.2 ∧ p.2 < returnTime L p.1}).map (fun p => torusFlow p.2 p.1)) := by
  rw [normalizedFlowMeasure, Foundations.Entropy.Suspension.normalizedStrip, Measure.map_smul]
  rfl

/-- All properties hold for the explicitly defined normalized
strip pushforward itself, not merely for an unspecified measure witness. -/
theorem normalizedFlowMeasure_spec (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ]
    (hpres : MeasurePreserving (returnMap L) μ μ) :
    IsProbabilityMeasure (normalizedFlowMeasure L μ) ∧
      (normalizedFlowMeasure L μ) (flowTube L)ᶜ = 0 ∧
      (∀ t : ℝ, MeasurePreserving (torusFlow t)
        (normalizedFlowMeasure L μ) (normalizedFlowMeasure L μ)) ∧
      ∀ g : C(Torus, ℝ), (∫ y, g y ∂normalizedFlowMeasure L μ) =
        (∫ x, (∫ t in 0..returnTime L x, g (torusFlow t x)) ∂μ) /
          (∫ x, returnTime L x ∂μ) := by
  obtain ⟨σ, hprob, hcon, hinv, htest⟩ := exists_ambient_occupation_probability L μ hpres
  letI := hprob
  have heq : σ = normalizedFlowMeasure L μ :=
    Foundations.Entropy.Suspension.eq_normalizedStrip_map μ
      ⟨returnTime L, returnTime_continuous L⟩
      (fun x => (return_firstReturn L x).1.le) (mean_returnTime_pos L μ)
      (ambientStripFlow L) σ htest
  exact heq ▸ ⟨hprob, hcon, hinv, htest⟩

/-- One actual ergodic section lift and its normalized, all-time invariant
physical flow probability. No flow-ergodicity or entropy-transfer conclusion
is inferred from this construction. -/
theorem certified_section_and_flow_probabilities :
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
          (∀ t : ℝ, MeasurePreserving (torusFlow t) σ σ) ∧
          ∀ g : C(Torus, ℝ), (∫ y, g y ∂σ) =
            (∫ x, (∫ t in 0..returnTime certifiedLegData x, g (torusFlow t x)) ∂μ) /
              (∫ x, returnTime certifiedLegData x ∂μ) := by
  obtain ⟨μ, hprob, herg, hpush, hint, hpos, hmean, hent⟩ :=
    PhysicalErgodicParry.certified_ergodic_parry_roof_entropy
  letI := hprob
  exact ⟨μ, hprob, herg, hpush, hint, hpos, hmean, hent,
    normalizedFlowMeasure certifiedLegData μ, rfl,
    normalizedFlowMeasure_spec certifiedLegData μ herg.toMeasurePreserving⟩

end ABCFlow.PhysicalSuspensionMeasure
