/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericSuspensionInvariance
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-! A two-sided flow-out contains a relative neighborhood in its entire
physical return tube, including both representatives of the roof seam. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow

theorem closedMap_fiber_neighborhood {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsClosedMap f) {y : Y} {A : Set Y}
    (h : ∀ x, f x=y → f ⁻¹' A ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 y, V ∩ range f ⊆ A := by
  let V := kernImage f (interior (f ⁻¹' A))
  have ho : IsOpen V := (isClosedMap_iff_kernImage.mp hf) isOpen_interior
  have hy : y ∈ V := fun x hx => mem_interior_iff_mem_nhds.mpr (h x hx)
  refine ⟨V,ho.mem_nhds hy,?_⟩
  rintro z ⟨hz,⟨x,rfl⟩⟩
  change x ∈ f ⁻¹' A
  exact interior_subset (hz rfl)

namespace CompactReturnData
variable (D : CompactReturnData Circle)

def circleFlowout (p : ℝ × ℝ) : Torus := torusFlow p.1 (D.point (Circle.exp p.2))

theorem circleFlowout_continuous : Continuous D.circleFlowout :=
  torusFlow.continuous continuous_fst
    (D.point_continuous.comp (Circle.exp.continuous.comp continuous_snd))

theorem circleFlowout_mem (p : ℝ × ℝ) : D.circleFlowout p ∈ D.flowTube := by
  apply D.flowTube_invariant
  refine ⟨⟨(Circle.exp p.2,0),le_rfl,(D.roof_pos _).le⟩,?_⟩
  exact Flow.map_zero_apply torusFlow _

theorem circleFlowout_zero_neighborhood (u : ℝ) {O : Set (ℝ × ℝ)}
    (hO : O ∈ 𝓝 (0,u)) :
    ∃ V ∈ 𝓝 (D.point (Circle.exp u)), V ∩ D.flowTube ⊆ D.circleFlowout '' O := by
  letI : CompactSpace D.closedStrip := isCompact_iff_compactSpace.mp D.closedStrip_compact
  apply closedMap_fiber_neighborhood D.stripPoint_continuous.isClosedMap
  let a := isLocalHomeomorph_circleExp.localInverseAt u
  have ha : Circle.exp u ∈ a.source :=
    isLocalHomeomorph_circleExp.apply_self_mem_localInverseAt_source
  have hau : a (Circle.exp u)=u := isLocalHomeomorph_circleExp.localInverseAt_apply_self
  have hangle : ∀ w ∈ a.source, Circle.exp (a w)=w :=
    fun _ hw => isLocalHomeomorph_circleExp.apply_localInverseAt_of_mem hw
  have hb : Continuous (fun q : D.closedStrip => q.val.1) :=
    continuous_fst.comp continuous_subtype_val
  have ht : Continuous (fun q : D.closedStrip => q.val.2) :=
    continuous_snd.comp continuous_subtype_val
  let b : D.closedStrip := ⟨(Circle.exp u,0),le_rfl,(D.roof_pos _).le⟩
  intro p hp
  have he : D.stripPoint p=D.stripPoint b := by
    simpa only [stripPoint,b,Flow.map_zero_apply] using hp
  rcases (D.seamRel_iff_point_eq p b).mpr he with h | h | h
  · subst p
    have hc : ContinuousAt (fun q : D.closedStrip => (q.val.2,a q.val.1)) b :=
      ht.continuousAt.prodMk ((a.continuousAt ha).comp_of_eq hb.continuousAt rfl)
    have hn : ∀ᶠ q : D.closedStrip in 𝓝 b, (q.val.2,a q.val.1) ∈ O :=
      hc.eventually_mem (by simpa only [b,hau] using hO)
    have hs : ∀ᶠ q : D.closedStrip in 𝓝 b, q.val.1 ∈ a.source :=
      hb.continuousAt.eventually_mem (a.open_source.mem_nhds ha)
    filter_upwards [hn,hs] with q hq hqs
    exact ⟨(q.val.2,a q.val.1),hq,by simp only [circleFlowout,hangle _ hqs,stripPoint]⟩
  · have hz : (0 : ℝ)=D.roof (Circle.exp u) := h.2.1
    exact False.elim ((D.roof_pos (Circle.exp u)).ne' hz.symm)
  · have htop : p.val.2=D.roof p.val.1 := h.1
    have hbase : D.baseMap p.val.1=Circle.exp u := h.2.2
    have hbp : D.baseMap p.val.1 ∈ a.source := by rwa [hbase]
    have hc : ContinuousAt
        (fun q : D.closedStrip => (q.val.2-D.roof q.val.1,a (D.baseMap q.val.1))) p :=
      (ht.continuousAt.sub (D.roof_continuous.comp hb).continuousAt).prodMk
        ((a.continuousAt hbp).comp_of_eq (D.baseMap.continuous.comp hb).continuousAt rfl)
    have hn : ∀ᶠ q : D.closedStrip in 𝓝 p,
        (q.val.2-D.roof q.val.1,a (D.baseMap q.val.1)) ∈ O :=
      hc.eventually_mem (by simpa only [htop,sub_self,hbase,hau] using hO)
    have hs : ∀ᶠ q : D.closedStrip in 𝓝 p, D.baseMap q.val.1 ∈ a.source :=
      (D.baseMap.continuous.comp hb).continuousAt.eventually_mem (a.open_source.mem_nhds hbp)
    filter_upwards [hn,hs] with q hq hqs
    refine ⟨(q.val.2-D.roof q.val.1,a (D.baseMap q.val.1)),hq,?_⟩
    simp only [circleFlowout,hangle _ hqs,← D.endpoint,← Flow.map_add,sub_add_cancel,stripPoint]

theorem circleFlowout_neighborhood (p : ℝ × ℝ) {O : Set (ℝ × ℝ)} (hO : O ∈ 𝓝 p) :
    ∃ V ∈ 𝓝 (D.circleFlowout p), V ∩ D.flowTube ⊆ D.circleFlowout '' O := by
  let shift : (ℝ × ℝ) → (ℝ × ℝ) := fun q => (p.1+q.1,q.2)
  have hc : Continuous shift := (continuous_const.add continuous_fst).prodMk continuous_snd
  have hshift : shift ⁻¹' O ∈ 𝓝 (0,p.2) :=
    hc.continuousAt.preimage_mem_nhds (by simpa only [shift,add_zero] using hO)
  obtain ⟨V,hV,hsub⟩ := D.circleFlowout_zero_neighborhood p.2 hshift
  refine ⟨(torusFlow (-p.1)) ⁻¹' V,?_,?_⟩
  · apply (torusFlow.continuous continuous_const continuous_id).continuousAt.preimage_mem_nhds
    simpa only [circleFlowout,id_eq,← Flow.map_add,neg_add_cancel,Flow.map_zero_apply] using hV
  · rintro x ⟨hxV,hx⟩
    obtain ⟨q,hq,he⟩ := hsub ⟨hxV,D.flowTube_invariant (-p.1) hx⟩
    refine ⟨shift q,hq,?_⟩
    have hi := congrArg (torusFlow p.1) he
    simpa only [circleFlowout,shift,← Flow.map_add,add_neg_cancel,Flow.map_zero_apply] using hi

end CompactReturnData
end ABCFlow
