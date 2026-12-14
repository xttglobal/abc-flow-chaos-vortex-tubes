/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericReturnSuspension

/-! Disjoint bases in one common first-return section give disjoint full
closed flow tubes, including both possible roof seam coincidences. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.CompactReturnData

theorem flowTube_disjoint {B₁ B₂ : Type*} [TopologicalSpace B₁] [TopologicalSpace B₂]
    (D₁ : CompactReturnData B₁) (D₂ : CompactReturnData B₂)
    (hsection : D₁.sectionSet=D₂.sectionSet)
    (hbase : Disjoint (range D₁.point) (range D₂.point)) :
    Disjoint D₁.flowTube D₂.flowTube := by
  apply Set.disjoint_left.mpr
  rintro y ⟨p,hp⟩ ⟨q,hq⟩
  have hy : D₂.point q.val.1 ∈ D₁.sectionSet := by
    rw [hsection]
    exact D₂.point_mem q.val.1
  have hret : IsFirstReturn D₁.sectionSet (D₂.point q.val.1) (D₂.roof q.val.1) := by
    rw [hsection]
    exact D₂.firstReturn q.val.1
  have he : torusFlow p.val.2 (D₁.point p.val.1)=torusFlow q.val.2 (D₂.point q.val.1) :=
    hp.trans hq.symm
  have hne := Set.disjoint_range_iff.mp hbase
  rcases GenericReturnSegments.closed_segment_cases (D₁.point_mem p.val.1) hy
    (D₁.firstReturn p.val.1) hret p.property q.property he with h | h | h
  · exact hne p.val.1 q.val.1 h.1
  · exact hne p.val.1 (D₂.baseMap q.val.1) (h.2.2.trans (D₂.endpoint q.val.1))
  · exact hne (D₁.baseMap p.val.1) q.val.1 ((D₁.endpoint p.val.1).symm.trans h.2.2)

end ABCFlow.CompactReturnData
