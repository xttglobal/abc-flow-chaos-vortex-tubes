/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericReturnSegments
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Separation.Hausdorff

/-! Exact physical embedding of a compact-base return suspension. -/
set_option autoImplicit false
noncomputable section
open Set Topology
namespace ABCFlow

structure CompactReturnData (B : Type*) [TopologicalSpace B] where
  sectionSet : Set Torus
  point : B → Torus
  point_continuous : Continuous point
  point_injective : Function.Injective point
  point_mem : ∀ w, point w ∈ sectionSet
  baseMap : B ≃ₜ B
  roof : B → ℝ
  roof_continuous : Continuous roof
  firstReturn : ∀ w, IsFirstReturn sectionSet (point w) (roof w)
  endpoint : ∀ w, torusFlow (roof w) (point w)=point (baseMap w)

namespace CompactReturnData
variable {B : Type*} [TopologicalSpace B] (D : CompactReturnData B)

theorem roof_pos (w : B) : 0 < D.roof w := (D.firstReturn w).1

def closedStrip : Set (B × ℝ) := {p | p.2 ∈ Icc 0 (D.roof p.1)}

def stripPoint (p : D.closedStrip) : Torus := torusFlow p.val.2 (D.point p.val.1)

def flowTube : Set Torus := range D.stripPoint

theorem stripPoint_continuous : Continuous D.stripPoint :=
  torusFlow.continuous (continuous_snd.comp continuous_subtype_val)
    (D.point_continuous.comp (continuous_fst.comp continuous_subtype_val))

theorem halfOpenPoint_injective : Function.Injective
    (fun p : {p : B × ℝ // p.2 ∈ Ico 0 (D.roof p.1)} =>
      torusFlow p.val.2 (D.point p.val.1)) := by
  intro p q he
  obtain ⟨hb,ht⟩ := GenericReturnSegments.segment_unique
    (D.point_mem p.val.1) (D.point_mem q.val.1)
    (D.firstReturn p.val.1) (D.firstReturn q.val.1) p.property q.property he
  exact Subtype.ext (Prod.ext (D.point_injective hb) ht)

def seamRel (p q : D.closedStrip) : Prop :=
  p=q ∨
  (p.val.2=0 ∧ q.val.2=D.roof q.val.1 ∧ p.val.1=D.baseMap q.val.1) ∨
  (p.val.2=D.roof p.val.1 ∧ q.val.2=0 ∧ D.baseMap p.val.1=q.val.1)

theorem seamRel_iff_point_eq (p q : D.closedStrip) :
    D.seamRel p q ↔ D.stripPoint p=D.stripPoint q := by
  constructor
  · rintro (rfl | h | h)
    · rfl
    · change torusFlow p.val.2 (D.point p.val.1)=torusFlow q.val.2 (D.point q.val.1)
      rw [h.1,h.2.1,Flow.map_zero_apply,D.endpoint,h.2.2]
    · change torusFlow p.val.2 (D.point p.val.1)=torusFlow q.val.2 (D.point q.val.1)
      rw [h.1,h.2.1,Flow.map_zero_apply,D.endpoint,h.2.2]
  · intro he
    rcases GenericReturnSegments.closed_segment_cases
      (D.point_mem p.val.1) (D.point_mem q.val.1)
      (D.firstReturn p.val.1) (D.firstReturn q.val.1) p.property q.property he with h | h | h
    · exact Or.inl (Subtype.ext (Prod.ext (D.point_injective h.1) h.2))
    · exact Or.inr (Or.inl ⟨h.1,h.2.1,
        D.point_injective (h.2.2.trans (D.endpoint q.val.1))⟩)
    · exact Or.inr (Or.inr ⟨h.1,h.2.1,
        D.point_injective ((D.endpoint p.val.1).symm.trans h.2.2)⟩)

def seamSetoid : Setoid D.closedStrip where
  r := D.seamRel
  iseqv := ⟨fun p => (D.seamRel_iff_point_eq p p).mpr rfl,
    fun {p q} h => (D.seamRel_iff_point_eq q p).mpr ((D.seamRel_iff_point_eq p q).mp h).symm,
    fun {p q r} h h' => (D.seamRel_iff_point_eq p r).mpr
      (((D.seamRel_iff_point_eq p q).mp h).trans ((D.seamRel_iff_point_eq q r).mp h'))⟩

abbrev Suspension := Quotient D.seamSetoid

def closedPoint (p : D.closedStrip) : D.flowTube := ⟨D.stripPoint p,⟨p,rfl⟩⟩

theorem closedPoint_continuous : Continuous D.closedPoint :=
  D.stripPoint_continuous.subtype_mk _

theorem closedPoint_surjective : Function.Surjective D.closedPoint := by
  intro y
  obtain ⟨p,hp⟩ := y.property
  exact ⟨p,Subtype.ext hp⟩

def suspensionPoint : D.Suspension → D.flowTube :=
  Quotient.lift D.closedPoint (fun p q h => Subtype.ext ((D.seamRel_iff_point_eq p q).mp h))

theorem suspensionPoint_continuous : Continuous D.suspensionPoint :=
  D.closedPoint_continuous.quotient_lift _

theorem suspensionPoint_bijective : Function.Bijective D.suspensionPoint := by
  constructor
  · intro p q
    induction p using Quotient.inductionOn with | h p =>
      induction q using Quotient.inductionOn with | h q =>
        intro he
        exact Quotient.sound ((D.seamRel_iff_point_eq p q).mpr (congrArg Subtype.val he))
  · intro y
    obtain ⟨p,hp⟩ := D.closedPoint_surjective y
    exact ⟨Quotient.mk _ p,hp⟩

local instance unitCompact : CompactSpace (Icc (0 : ℝ) 1) :=
  isCompact_iff_compactSpace.mp isCompact_Icc

theorem closedStrip_compact [CompactSpace B] : IsCompact D.closedStrip := by
  let f : B × Icc (0 : ℝ) 1 → B × ℝ := fun p => (p.1,p.2.val * D.roof p.1)
  have hf : Continuous f := continuous_fst.prodMk
    ((continuous_subtype_val.comp continuous_snd).mul (D.roof_continuous.comp continuous_fst))
  have hr : range f=D.closedStrip := by
    ext p
    constructor
    · rintro ⟨⟨w,u⟩,rfl⟩
      exact ⟨mul_nonneg u.property.1 (D.roof_pos w).le,
        (mul_le_mul_of_nonneg_right u.property.2 (D.roof_pos w).le).trans_eq (one_mul _)⟩
    · intro hp
      have hpos := D.roof_pos p.1
      refine ⟨(p.1,⟨p.2 / D.roof p.1,div_nonneg hp.1 hpos.le,
        (div_le_one hpos).mpr hp.2⟩),?_⟩
      exact Prod.ext rfl (div_mul_cancel₀ _ hpos.ne')
  exact hr ▸ isCompact_range hf

local instance stripCompact [CompactSpace B] : CompactSpace D.closedStrip :=
  isCompact_iff_compactSpace.mp D.closedStrip_compact

theorem flowTube_compact [CompactSpace B] : IsCompact D.flowTube :=
  isCompact_range D.stripPoint_continuous

def suspensionHomeomorph [CompactSpace B] : D.Suspension ≃ₜ D.flowTube :=
  (Equiv.ofBijective D.suspensionPoint D.suspensionPoint_bijective).toHomeomorphOfContinuousClosed
    D.suspensionPoint_continuous D.suspensionPoint_continuous.isClosedMap

@[simp] theorem suspensionHomeomorph_mk [CompactSpace B] (p : D.closedStrip) :
    D.suspensionHomeomorph (Quotient.mk _ p)=D.closedPoint p := rfl

theorem seam_identification (w : B) :
    Quotient.mk D.seamSetoid (⟨(w,D.roof w),(D.roof_pos w).le,le_rfl⟩ : D.closedStrip)=
    Quotient.mk D.seamSetoid
      (⟨(D.baseMap w,0),le_rfl,(D.roof_pos (D.baseMap w)).le⟩ : D.closedStrip) :=
  Quotient.sound (Or.inr (Or.inr ⟨rfl,rfl,rfl⟩))

end CompactReturnData
end ABCFlow

