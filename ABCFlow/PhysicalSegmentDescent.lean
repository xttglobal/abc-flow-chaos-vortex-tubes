/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PhysicalReturnSegments

/-! Continuous descent from actual compact return segments. The only gluing
condition is agreement at the actual return seam. The construction uses
physical point equality, not equality of symbolic itineraries. -/
set_option autoImplicit false
namespace ABCFlow.PhysicalReturnCocycle
noncomputable section
open Set Topology CertifiedHyperbolicCocycle

local instance : CompactSpace HSet.square := isCompact_iff_compactSpace.mp isCompact_Icc
local instance : CompactSpace Base := isCompact_iff_compactSpace.mp
  (ClosedOrbits.orbits_compact (ChartSymbolicSystem.relation_closed certifiedLegData))

abbrev SegmentParameter := Base × Icc (0 : ℝ) 1

def parameterTime (p : SegmentParameter) : ℝ := p.2.val * time p.1
def parameterPoint (p : SegmentParameter) : Torus := segmentPoint p.1 (parameterTime p)
def segmentTube : Set Torus := range parameterPoint

theorem parameterTime_continuous : Continuous parameterTime :=
  (continuous_subtype_val.comp continuous_snd).mul (time_continuous.comp continuous_fst)

theorem parameterTime_bounds (p : SegmentParameter) : parameterTime p ∈ Icc 0 (time p.1) := by
  have hp := (time_firstReturn p.1).1
  constructor
  · exact mul_nonneg p.2.property.1 hp.le
  · simpa only [parameterTime, one_mul] using mul_le_mul_of_nonneg_right p.2.property.2 hp.le

theorem parameterPoint_continuous : Continuous parameterPoint := by
  simpa only [Function.comp_def, parameterPoint] using!
    segmentPoint_continuous.comp (continuous_fst.prodMk parameterTime_continuous)

theorem segmentTube_compact : IsCompact segmentTube := isCompact_range parameterPoint_continuous

def parameterProjection (p : SegmentParameter) : segmentTube := ⟨parameterPoint p, mem_range_self p⟩

theorem parameterProjection_continuous : Continuous parameterProjection :=
  parameterPoint_continuous.subtype_mk _

theorem parameterProjection_surjective : Function.Surjective parameterProjection := by
  rintro ⟨q, p, hp⟩
  exact ⟨p, Subtype.ext hp⟩

theorem parameterProjection_quotient : IsQuotientMap parameterProjection :=
  IsQuotientMap.of_surjective_continuous parameterProjection_surjective parameterProjection_continuous

theorem segmentPoint_mem_tube (x : Base) {s : ℝ} (hs : s ∈ Icc 0 (time x)) :
    segmentPoint x s ∈ segmentTube := by
  have ht := (time_firstReturn x).1
  have hu : s / time x ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg hs.1 ht.le, (div_le_one ht).mpr hs.2⟩
  refine ⟨(x, ⟨s / time x, hu⟩), ?_⟩
  change segmentPoint x (s / time x * time x) = segmentPoint x s
  rw [div_mul_cancel₀ _ ht.ne']

/-- Every continuous segment observable which agrees at return endpoints
defines a continuous observable of the physical flow point. -/
theorem exists_continuous_descent {Y : Type*} [TopologicalSpace Y]
    (g : Base × ℝ → Y) (hg : Continuous g)
    (hseam : ∀ x, g (x, time x) = g (baseMap x, 0)) :
    ∃ h : segmentTube → Y, Continuous h ∧
      ∀ p : SegmentParameter, h (parameterProjection p) = g (p.1, parameterTime p) := by
  let f : SegmentParameter → Y := fun p => g (p.1, parameterTime p)
  have hf : Continuous f := hg.comp (continuous_fst.prodMk parameterTime_continuous)
  have hfiber {p q : SegmentParameter} (he : parameterProjection p = parameterProjection q) :
      f p = f q := by
    have he' : segmentPoint p.1 (parameterTime p) = segmentPoint q.1 (parameterTime q) :=
      congrArg Subtype.val he
    rcases segmentPoint_closed_cases (parameterTime_bounds p) (parameterTime_bounds q) he' with
      h | h | h
    · change g (p.1, parameterTime p) = g (q.1, parameterTime q)
      rw [h.1, h.2]
    · change g (p.1, parameterTime p) = g (q.1, parameterTime q)
      rw [h.1, h.2.1, h.2.2]
      exact (hseam q.1).symm
    · change g (p.1, parameterTime p) = g (q.1, parameterTime q)
      rw [h.1, h.2.1, ← h.2.2]
      exact hseam p.1
  let h : segmentTube → Y := fun q => f (Classical.choose (parameterProjection_surjective q))
  have hh (p : SegmentParameter) : h (parameterProjection p) = f p :=
    hfiber (Classical.choose_spec (parameterProjection_surjective (parameterProjection p)))
  refine ⟨h, parameterProjection_quotient.continuous_iff.mpr ?_, hh⟩
  simpa only [show h ∘ parameterProjection = f from funext hh] using hf

end
end ABCFlow.PhysicalReturnCocycle
