/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalSuspensionMeasure
import ABCFlow.PhysicalReturnSegments
import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-! Unique half-open physical return coordinates and their actual measurable
 equivalence with the original full-section tube. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
namespace ABCFlow.HalfOpenSuspension
open FullSectionFactor PhysicalSuspensionMeasure

local instance sectionCompact (L : SectionLegData) : CompactSpace (invariantSet L) :=
  isCompact_iff_compactSpace.mp (invariantSet_compact L)
local instance tubeCompact (L : SectionLegData) : CompactSpace (flowTube L) :=
  isCompact_iff_compactSpace.mp (flowTube_compact L)

def halfOpenStrip (L : SectionLegData) : Set (invariantSet L × ℝ) :=
  Foundations.Entropy.Suspension.strip ⟨returnTime L, returnTime_continuous L⟩

theorem halfOpenStrip_measurable (L : SectionLegData) : MeasurableSet (halfOpenStrip L) :=
  Foundations.Entropy.Suspension.strip_measurable ⟨returnTime L, returnTime_continuous L⟩

def halfOpenPoint (L : SectionLegData) (p : halfOpenStrip L) : flowTube L :=
  ⟨torusFlow p.val.2 p.val.1, mem_flowTube_of_time L p.val.1 p.val.2⟩

theorem halfOpenPoint_continuous (L : SectionLegData) : Continuous (halfOpenPoint L) := by
  apply Continuous.subtype_mk
  exact torusFlow.continuous (continuous_snd.comp continuous_subtype_val)
    (continuous_subtype_val.comp (continuous_fst.comp continuous_subtype_val))

theorem invariantSet_section (L : SectionLegData) (x : invariantSet L) : (x : Torus) ∈ sectionPlane := by
  obtain ⟨o, ho⟩ := x.property
  change point (o.val 0) = (x : Torus) at ho
  exact ho ▸ point_section (o.val 0)

theorem halfOpenPoint_injective (L : SectionLegData) : Function.Injective (halfOpenPoint L) := by
  intro p q heq
  obtain ⟨hxy, hst⟩ := (return_firstReturn L p.val.1).segment_unique
    (invariantSet_section L p.val.1) (invariantSet_section L q.val.1)
    (return_firstReturn L q.val.1) p.property q.property (congrArg Subtype.val heq)
  exact Subtype.ext (Prod.ext (Subtype.ext hxy) hst)

theorem halfOpenPoint_surjective (L : SectionLegData) : Function.Surjective (halfOpenPoint L) := by
  intro y
  obtain ⟨x, s, hs, hflow⟩ := (mem_flowTube_iff L y.val).mp y.property
  rcases lt_or_eq_of_le hs.2 with hlt | heq
  · exact ⟨⟨(x,s), hs.1, hlt⟩, Subtype.ext hflow⟩
  · refine ⟨⟨(returnMap L x, 0), le_rfl, (return_firstReturn L (returnMap L x)).1⟩, ?_⟩
    apply Subtype.ext
    change torusFlow 0 (returnMap L x) = y.val
    rw [Flow.map_zero_apply, ← returnMap_eq_flow L x, ← heq]
    exact hflow

theorem halfOpenPoint_measurableEmbedding (L : SectionLegData) :
    MeasurableEmbedding (halfOpenPoint L) := by
  letI : StandardBorelSpace (halfOpenStrip L) := (halfOpenStrip_measurable L).standardBorel
  exact (halfOpenPoint_continuous L).measurable.measurableEmbedding (halfOpenPoint_injective L)

/-- This equivalence's forward function is literally the physical flow-out;
its inverse is measurable by the standard-Borel injective-map theorem. -/
def stripEquiv (L : SectionLegData) : halfOpenStrip L ≃ᵐ flowTube L := by
  let e := Equiv.ofBijective (halfOpenPoint L)
    ⟨halfOpenPoint_injective L, halfOpenPoint_surjective L⟩
  refine ⟨e, (halfOpenPoint_continuous L).measurable, ?_⟩
  intro s hs
  rw [← e.image_eq_preimage_symm]
  exact (halfOpenPoint_measurableEmbedding L).measurableSet_image.mpr hs

@[simp] theorem stripEquiv_apply (L : SectionLegData) (p : halfOpenStrip L) :
    stripEquiv L p = halfOpenPoint L p := rfl


/-- Each real-time map in the unique half-open coordinates. -/
def stripTimeMap (L : SectionLegData) (t : ℝ) : halfOpenStrip L ≃ᵐ halfOpenStrip L :=
  ((stripEquiv L).trans ((tubeFlow L).toHomeomorph t).toMeasurableEquiv).trans
    (stripEquiv L).symm

theorem stripTimeMap_conjugacy (L : SectionLegData) (t : ℝ) (p : halfOpenStrip L) :
    stripEquiv L (stripTimeMap L t p) = tubeFlow L t (stripEquiv L p) :=
  (stripEquiv L).apply_symm_apply _

theorem stripTimeMap_measurable (L : SectionLegData) :
    Measurable (fun q : ℝ × halfOpenStrip L => stripTimeMap L q.1 q.2) := by
  exact (stripEquiv L).symm.measurable.comp
    (((tubeFlow L).continuous continuous_fst continuous_snd).measurable.comp
      (measurable_fst.prodMk ((stripEquiv L).measurable.comp measurable_snd)))

theorem stripTimeMap_zero (L : SectionLegData) (p : halfOpenStrip L) :
    stripTimeMap L 0 p = p := by
  apply (stripEquiv L).injective
  rw [stripTimeMap_conjugacy, Flow.map_zero_apply]

theorem stripTimeMap_add (L : SectionLegData) (s t : ℝ) (p : halfOpenStrip L) :
    stripTimeMap L (s+t) p = stripTimeMap L s (stripTimeMap L t p) := by
  apply (stripEquiv L).injective
  simp only [stripTimeMap_conjugacy, Flow.map_add]

theorem stripTimeMap_within (L : SectionLegData) (p : halfOpenStrip L) (t : ℝ)
    (hphase : p.val.2 + t ∈ Ico 0 (returnTime L p.val.1)) :
    stripTimeMap L t p = ⟨(p.val.1, p.val.2+t), hphase⟩ := by
  apply (stripEquiv L).injective
  rw [stripTimeMap_conjugacy]
  apply Subtype.ext
  change torusFlow t (torusFlow p.val.2 p.val.1) = torusFlow (p.val.2+t) p.val.1
  rw [← Flow.map_add, add_comm]

theorem stripTimeMap_atReturn (L : SectionLegData) (p : halfOpenStrip L) :
    stripTimeMap L (returnTime L p.val.1 - p.val.2) p =
      ⟨(returnMap L p.val.1, 0), le_rfl, (return_firstReturn L (returnMap L p.val.1)).1⟩ := by
  apply (stripEquiv L).injective
  rw [stripTimeMap_conjugacy]
  apply Subtype.ext
  change torusFlow (returnTime L p.val.1-p.val.2) (torusFlow p.val.2 p.val.1) =
    torusFlow 0 (returnMap L p.val.1)
  rw [← Flow.map_add, sub_add_cancel, Flow.map_zero_apply, returnMap_eq_flow]

/-- The transported map has the actual return-clock formula whenever that
clock interval contains the advanced phase. -/
theorem stripTimeMap_returnClock (L : SectionLegData) (p : halfOpenStrip L)
    (t : ℝ) (n : ℕ)
    (hphase : p.val.2+t-returnClock L p.val.1 n ∈
      Ico 0 (returnTime L (((returnMap L)^[n]) p.val.1))) :
    stripTimeMap L t p =
      ⟨(((returnMap L)^[n]) p.val.1, p.val.2+t-returnClock L p.val.1 n), hphase⟩ := by
  apply (stripEquiv L).injective
  rw [stripTimeMap_conjugacy]
  apply Subtype.ext
  change torusFlow t (torusFlow p.val.2 p.val.1) = _
  rw [← Flow.map_add, add_comm t p.val.2]
  exact flow_returnClock_phase L p.val.1 n (p.val.2+t)

/-- The literal normalized strip measure, now on its half-open subtype. -/
def stripProbability (L : SectionLegData) (μ : Measure (invariantSet L)) :
    Measure (halfOpenStrip L) :=
  (Foundations.Entropy.Suspension.normalizedStrip μ
    ⟨returnTime L, returnTime_continuous L⟩).comap Subtype.val

theorem stripProbability_map_coe (L : SectionLegData) (μ : Measure (invariantSet L)) :
    (stripProbability L μ).map (Subtype.val : halfOpenStrip L → invariantSet L × ℝ) =
      Foundations.Entropy.Suspension.normalizedStrip μ
        ⟨returnTime L, returnTime_continuous L⟩ := by
  rw [stripProbability, map_comap_subtype_coe (halfOpenStrip_measurable L)]
  rw [Foundations.Entropy.Suspension.normalizedStrip, Measure.restrict_smul]
  change _ • (((μ.prod volume).restrict (halfOpenStrip L)).restrict (halfOpenStrip L)) = _
  rw [Measure.restrict_restrict (halfOpenStrip_measurable L), inter_self]
  rfl

theorem stripProbability_probability (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ] :
    IsProbabilityMeasure (stripProbability L μ) := by
  have hprob := Foundations.Entropy.Suspension.normalizedStrip_probability μ
    ⟨returnTime L, returnTime_continuous L⟩ (fun x => (return_firstReturn L x).1.le)
    (PhysicalParryRoof.mean_returnTime_pos L μ)
  have hmap : IsProbabilityMeasure ((stripProbability L μ).map
      (Subtype.val : halfOpenStrip L → invariantSet L × ℝ)) :=
    (stripProbability_map_coe L μ).symm ▸ hprob
  letI := hmap
  exact Measure.isProbabilityMeasure_of_map (Subtype.val : halfOpenStrip L → invariantSet L × ℝ)

def tubeProbability (L : SectionLegData) (μ : Measure (invariantSet L)) : Measure (flowTube L) :=
  (stripProbability L μ).map (stripEquiv L)

theorem stripEquiv_preserving (L : SectionLegData) (μ : Measure (invariantSet L)) :
    MeasurePreserving (stripEquiv L) (stripProbability L μ) (tubeProbability L μ) :=
  ⟨(stripEquiv L).measurable, rfl⟩

theorem tubeProbability_probability (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ] :
    IsProbabilityMeasure (tubeProbability L μ) := by
  letI := stripProbability_probability L μ
  exact Measure.isProbabilityMeasure_map (stripEquiv L).measurable.aemeasurable

theorem tubeProbability_map_coe (L : SectionLegData) (μ : Measure (invariantSet L)) :
    (tubeProbability L μ).map (Subtype.val : flowTube L → Torus) = normalizedFlowMeasure L μ := by
  rw [tubeProbability, Measure.map_map measurable_subtype_coe (stripEquiv L).measurable]
  have he : (Subtype.val : flowTube L → Torus) ∘ stripEquiv L =
      ambientStripFlow L ∘ (Subtype.val : halfOpenStrip L → invariantSet L × ℝ) := rfl
  rw [he, ← Measure.map_map (ambientStripFlow L).continuous.measurable measurable_subtype_coe,
    stripProbability_map_coe]
  rfl

theorem tubeProbability_invariant (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ]
    (hpres : MeasurePreserving (returnMap L) μ μ) (t : ℝ) :
    MeasurePreserving (tubeFlow L t) (tubeProbability L μ) (tubeProbability L μ) := by
  refine ⟨(tubeFlow L).continuous_toFun t |>.measurable, ?_⟩
  apply (MeasurableEmbedding.subtype_coe (flowTube_compact L).isClosed.measurableSet).map_injective
  rw [Measure.map_map measurable_subtype_coe ((tubeFlow L).continuous_toFun t).measurable]
  have he : (Subtype.val : flowTube L → Torus) ∘ tubeFlow L t =
      torusFlow t ∘ (Subtype.val : flowTube L → Torus) := rfl
  rw [he, ← Measure.map_map (torusFlow.continuous_toFun t).measurable measurable_subtype_coe,
    tubeProbability_map_coe]
  exact (normalizedFlowMeasure_spec L μ hpres).2.2.1 t |>.map_eq

/-- The actual physical coordinate equivalence preserves the normalized
strip/tube measures, and every half-open time map preserves the strip law. -/
theorem stripTimeMap_preserving (L : SectionLegData)
    (μ : Measure (invariantSet L)) [IsProbabilityMeasure μ]
    (hpres : MeasurePreserving (returnMap L) μ μ) (t : ℝ) :
    MeasurePreserving (stripTimeMap L t) (stripProbability L μ) (stripProbability L μ) := by
  have hJ : MeasurePreserving (stripEquiv L) (stripProbability L μ) (tubeProbability L μ) :=
    ⟨(stripEquiv L).measurable, rfl⟩
  exact (hJ.symm (stripEquiv L)).comp ((tubeProbability_invariant L μ hpres t).comp hJ)

end ABCFlow.HalfOpenSuspension
