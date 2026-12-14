/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HalfOpenSuspension

/-! The literal closed roof strip with only its return endpoints glued is
homeomorphic to the original physical flow tube. -/
set_option autoImplicit false
noncomputable section
open Set Topology
namespace ABCFlow.ClosedSuspension
open FullSectionFactor HalfOpenSuspension PhysicalSuspensionMeasure
local instance sectionCompact (L : SectionLegData) : CompactSpace (invariantSet L) :=
  isCompact_iff_compactSpace.mp (invariantSet_compact L)
local instance unitCompact : CompactSpace (Icc (0 : ℝ) 1) :=
  isCompact_iff_compactSpace.mp isCompact_Icc

def closedStrip (L : SectionLegData) : Set (invariantSet L × ℝ) :=
  {p | p.2 ∈ Icc 0 (returnTime L p.1)}

theorem closedStrip_compact (L : SectionLegData) : IsCompact (closedStrip L) := by
  let f : invariantSet L × Icc (0 : ℝ) 1 → invariantSet L × ℝ :=
    fun p => (p.1, p.2.val * returnTime L p.1)
  have hf : Continuous f := continuous_fst.prodMk
    ((continuous_subtype_val.comp continuous_snd).mul ((returnTime_continuous L).comp continuous_fst))
  have hr : range f = closedStrip L := by
    ext p
    constructor
    · rintro ⟨⟨x,u⟩, rfl⟩
      exact ⟨mul_nonneg u.property.1 (return_firstReturn L x).1.le,
        (mul_le_mul_of_nonneg_right u.property.2 (return_firstReturn L x).1.le).trans_eq (one_mul _)⟩
    · intro hp
      have hpos := (return_firstReturn L p.1).1
      refine ⟨(p.1, ⟨p.2 / returnTime L p.1, div_nonneg hp.1 hpos.le,
        (div_le_one hpos).mpr hp.2⟩), ?_⟩
      exact Prod.ext rfl (div_mul_cancel₀ _ hpos.ne')
  exact hr ▸ isCompact_range hf

local instance stripCompact (L : SectionLegData) : CompactSpace (closedStrip L) :=
  isCompact_iff_compactSpace.mp (closedStrip_compact L)

def closedPoint (L : SectionLegData) (p : closedStrip L) : flowTube L :=
  ⟨torusFlow p.val.2 p.val.1, mem_flowTube_of_time L p.val.1 p.val.2⟩

theorem closedPoint_continuous (L : SectionLegData) : Continuous (closedPoint L) := by
  apply Continuous.subtype_mk
  exact torusFlow.continuous (continuous_snd.comp continuous_subtype_val)
    (continuous_subtype_val.comp (continuous_fst.comp continuous_subtype_val))

theorem closedPoint_surjective (L : SectionLegData) : Function.Surjective (closedPoint L) := by
  intro y
  obtain ⟨x,s,hs,he⟩ := (mem_flowTube_iff L y.val).mp y.property
  exact ⟨⟨(x,s),hs⟩,Subtype.ext he⟩

/-- Equality, or one of the two orientations of the single return seam.
This relation is stated purely in terms of the original base map and roof. -/
def seamRel (L : SectionLegData) (p q : closedStrip L) : Prop :=
  p = q ∨
  (p.val.2 = 0 ∧ q.val.2 = returnTime L q.val.1 ∧ p.val.1 = returnMap L q.val.1) ∨
  (p.val.2 = returnTime L p.val.1 ∧ q.val.2 = 0 ∧ returnMap L p.val.1 = q.val.1)

theorem seamRel_iff_point_eq (L : SectionLegData) (p q : closedStrip L) :
    seamRel L p q ↔ closedPoint L p = closedPoint L q := by
  constructor
  · rintro (rfl | h | h)
    · rfl
    · apply Subtype.ext
      change torusFlow p.val.2 p.val.1 = torusFlow q.val.2 q.val.1
      rw [h.1,h.2.1,Flow.map_zero_apply,returnMap_eq_flow,h.2.2]
    · apply Subtype.ext
      change torusFlow p.val.2 p.val.1 = torusFlow q.val.2 q.val.1
      rw [h.1,h.2.1,Flow.map_zero_apply,returnMap_eq_flow,h.2.2]
  · intro he
    rcases (return_firstReturn L p.val.1).closed_segment_cases
      (invariantSet_section L p.val.1) (invariantSet_section L q.val.1)
      (return_firstReturn L q.val.1) p.property q.property (congrArg Subtype.val he) with h | h | h
    · exact Or.inl (Subtype.ext (Prod.ext (Subtype.ext h.1) h.2))
    · exact Or.inr (Or.inl ⟨h.1,h.2.1,Subtype.ext (h.2.2.trans (returnMap_eq_flow L q.val.1))⟩)
    · exact Or.inr (Or.inr ⟨h.1,h.2.1,Subtype.ext ((returnMap_eq_flow L p.val.1).symm.trans h.2.2)⟩)

def seamSetoid (L : SectionLegData) : Setoid (closedStrip L) where
  r := seamRel L
  iseqv := ⟨fun p => (seamRel_iff_point_eq L p p).mpr rfl,
    fun {p q} h => (seamRel_iff_point_eq L q p).mpr ((seamRel_iff_point_eq L p q).mp h).symm,
    fun {p q r} h h' => (seamRel_iff_point_eq L p r).mpr
      (((seamRel_iff_point_eq L p q).mp h).trans ((seamRel_iff_point_eq L q r).mp h'))⟩

abbrev Suspension (L : SectionLegData) := Quotient (seamSetoid L)

def suspensionPoint (L : SectionLegData) : Suspension L → flowTube L :=
  Quotient.lift (closedPoint L) (fun p q h => (seamRel_iff_point_eq L p q).mp h)

theorem suspensionPoint_continuous (L : SectionLegData) : Continuous (suspensionPoint L) :=
  (closedPoint_continuous L).quotient_lift _

theorem suspensionPoint_bijective (L : SectionLegData) : Function.Bijective (suspensionPoint L) := by
  constructor
  · intro p q
    induction p using Quotient.inductionOn with | h p =>
      induction q using Quotient.inductionOn with | h q =>
        intro he
        exact Quotient.sound ((seamRel_iff_point_eq L p q).mpr he)
  · intro y
    obtain ⟨p,hp⟩ := closedPoint_surjective L y
    exact ⟨Quotient.mk _ p,hp⟩

/-- The actual flow-out homeomorphism on the literal return-seam quotient. -/
def suspensionHomeomorph (L : SectionLegData) : Suspension L ≃ₜ flowTube L :=
  (Equiv.ofBijective (suspensionPoint L) (suspensionPoint_bijective L)).toHomeomorphOfContinuousClosed
    (suspensionPoint_continuous L) (suspensionPoint_continuous L).isClosedMap

@[simp] theorem suspensionHomeomorph_mk (L : SectionLegData) (p : closedStrip L) :
    suspensionHomeomorph L (Quotient.mk _ p) = closedPoint L p := rfl

theorem seam_identification (L : SectionLegData) (x : invariantSet L) :
    Quotient.mk (seamSetoid L)
      (⟨(x,returnTime L x),(return_firstReturn L x).1.le,le_rfl⟩ : closedStrip L) =
    Quotient.mk (seamSetoid L)
      (⟨(returnMap L x,0),le_rfl,(return_firstReturn L (returnMap L x)).1.le⟩ : closedStrip L) :=
  Quotient.sound (Or.inr (Or.inr ⟨rfl,rfl,rfl⟩))

/-- The continuous real flow on the glued suspension; its coordinate rule
is fixed by the original physical flow and the proved homeomorphism. -/
def suspensionFlow (L : SectionLegData) : Flow ℝ (Suspension L) where
  toFun := fun t p => (suspensionHomeomorph L).symm (tubeFlow L t (suspensionHomeomorph L p))
  map_add' := by
    intro s t p
    simp only [Flow.map_add,Homeomorph.apply_symm_apply]
  map_zero' := by
    intro p
    simp only [Flow.map_zero_apply,Homeomorph.symm_apply_apply]
  cont' := (suspensionHomeomorph L).symm.continuous.comp
    ((tubeFlow L).continuous continuous_fst ((suspensionHomeomorph L).continuous.comp continuous_snd))

theorem suspensionFlow_conjugacy (L : SectionLegData) (t : ℝ) (p : Suspension L) :
    suspensionHomeomorph L (suspensionFlow L t p) = tubeFlow L t (suspensionHomeomorph L p) :=
  (suspensionHomeomorph L).apply_symm_apply _

theorem suspensionFlow_within (L : SectionLegData) (p : closedStrip L) (t : ℝ)
    (hphase : p.val.2+t ∈ Icc 0 (returnTime L p.val.1)) :
    suspensionFlow L t (Quotient.mk _ p) =
      Quotient.mk _ (⟨(p.val.1,p.val.2+t),hphase⟩ : closedStrip L) := by
  apply (suspensionHomeomorph L).injective
  rw [suspensionFlow_conjugacy,suspensionHomeomorph_mk,suspensionHomeomorph_mk]
  apply Subtype.ext
  change torusFlow t (torusFlow p.val.2 p.val.1) = torusFlow (p.val.2+t) p.val.1
  rw [← Flow.map_add,add_comm]

theorem suspensionFlow_returnClock (L : SectionLegData) (p : closedStrip L)
    (t : ℝ) (n : ℕ)
    (hphase : p.val.2+t-returnClock L p.val.1 n ∈
      Icc 0 (returnTime L (((returnMap L)^[n]) p.val.1))) :
    suspensionFlow L t (Quotient.mk _ p) = Quotient.mk _
      (⟨(((returnMap L)^[n]) p.val.1,p.val.2+t-returnClock L p.val.1 n),hphase⟩ : closedStrip L) := by
  apply (suspensionHomeomorph L).injective
  rw [suspensionFlow_conjugacy,suspensionHomeomorph_mk,suspensionHomeomorph_mk]
  apply Subtype.ext
  change torusFlow t (torusFlow p.val.2 p.val.1) = _
  rw [← Flow.map_add,add_comm t p.val.2]
  exact flow_returnClock_phase L p.val.1 n (p.val.2+t)

end ABCFlow.ClosedSuspension
