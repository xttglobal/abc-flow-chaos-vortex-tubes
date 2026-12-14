/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericFlowoutNeighborhood

/-! Localization in the entire compact return tube, in arbitrary continuous
section coordinates. The localized representatives retain membership in the
coordinate image of the whole base, including both sides of the roof seam. -/
set_option autoImplicit false
noncomputable section
open Set Filter Topology
open scoped Topology
namespace ABCFlow

def coordinateFlowout {E : Type*} (j : E → Torus) (p : ℝ × E) : Torus :=
  torusFlow p.1 (j p.2)

theorem coordinateFlowout_continuous {E : Type*} [TopologicalSpace E]
    {j : E → Torus} (hj : Continuous j) : Continuous (coordinateFlowout j) :=
  torusFlow.continuous continuous_fst (hj.comp continuous_snd)

namespace CompactReturnData
variable {B E : Type*} [TopologicalSpace B] [TopologicalSpace E] [CompactSpace B]
  (D : CompactReturnData B) (χ : B → E) (j : E → Torus)
  (hp : ∀ x, D.point x = j (χ x))
include hp

theorem coordinateFlowout_mem (t : ℝ) (x : B) :
    ABCFlow.coordinateFlowout j (t,χ x) ∈ D.flowTube := by
  rw [ABCFlow.coordinateFlowout,← hp]
  apply D.flowTube_invariant
  exact ⟨⟨(x,0),le_rfl,(D.roof_pos x).le⟩,Flow.map_zero_apply torusFlow _⟩

theorem coordinateFlowout_zero_neighborhood (hχ : Continuous χ) (x : B)
    {O : Set (ℝ × E)} (hO : O ∈ 𝓝 (0,χ x)) :
    ∃ V ∈ 𝓝 (D.point x), V ∩ D.flowTube ⊆
      ABCFlow.coordinateFlowout j '' (O ∩ (univ ×ˢ range χ)) := by
  letI : CompactSpace D.closedStrip := isCompact_iff_compactSpace.mp D.closedStrip_compact
  apply closedMap_fiber_neighborhood D.stripPoint_continuous.isClosedMap
  have hb : Continuous (fun q : D.closedStrip => q.val.1) :=
    continuous_fst.comp continuous_subtype_val
  have ht : Continuous (fun q : D.closedStrip => q.val.2) :=
    continuous_snd.comp continuous_subtype_val
  let b : D.closedStrip := ⟨(x,0),le_rfl,(D.roof_pos x).le⟩
  intro p hpoint
  have he : D.stripPoint p = D.stripPoint b := by
    simpa only [stripPoint,b,Flow.map_zero_apply] using hpoint
  rcases (D.seamRel_iff_point_eq p b).mpr he with h | h | h
  · subst p
    have hc : Continuous (fun q : D.closedStrip => (q.val.2,χ q.val.1)) :=
      ht.prodMk (hχ.comp hb)
    have hn : ∀ᶠ q : D.closedStrip in 𝓝 b, (q.val.2,χ q.val.1) ∈ O :=
      hc.continuousAt.eventually_mem hO
    filter_upwards [hn] with q hq
    refine ⟨(q.val.2,χ q.val.1),⟨hq,mem_univ _,⟨q.val.1,rfl⟩⟩,?_⟩
    simp only [ABCFlow.coordinateFlowout,← hp,stripPoint]
  · have hz : (0 : ℝ) = D.roof x := h.2.1
    exact False.elim ((D.roof_pos x).ne' hz.symm)
  · have htop : p.val.2 = D.roof p.val.1 := h.1
    have hbase : D.baseMap p.val.1 = x := h.2.2
    have hc : Continuous
        (fun q : D.closedStrip => (q.val.2-D.roof q.val.1,χ (D.baseMap q.val.1))) :=
      (ht.sub (D.roof_continuous.comp hb)).prodMk
        (hχ.comp (D.baseMap.continuous.comp hb))
    have hn : ∀ᶠ q : D.closedStrip in 𝓝 p,
        (q.val.2-D.roof q.val.1,χ (D.baseMap q.val.1)) ∈ O :=
      hc.continuousAt.eventually_mem (by simpa only [htop,sub_self,hbase] using hO)
    filter_upwards [hn] with q hq
    refine ⟨(q.val.2-D.roof q.val.1,χ (D.baseMap q.val.1)),
      ⟨hq,mem_univ _,⟨D.baseMap q.val.1,rfl⟩⟩,?_⟩
    simp only [ABCFlow.coordinateFlowout,← hp,← D.endpoint,← Flow.map_add,
      sub_add_cancel,stripPoint]

theorem coordinateFlowout_neighborhood (hχ : Continuous χ) (t : ℝ) (x : B)
    {O : Set (ℝ × E)} (hO : O ∈ 𝓝 (t,χ x)) :
    ∃ V ∈ 𝓝 (ABCFlow.coordinateFlowout j (t,χ x)), V ∩ D.flowTube ⊆
      ABCFlow.coordinateFlowout j '' (O ∩ (univ ×ˢ range χ)) := by
  let shift : (ℝ × E) → (ℝ × E) := fun q => (t+q.1,q.2)
  have hc : Continuous shift := (continuous_const.add continuous_fst).prodMk continuous_snd
  have hshift : shift ⁻¹' O ∈ 𝓝 (0,χ x) :=
    hc.continuousAt.preimage_mem_nhds (by simpa only [shift,add_zero] using hO)
  obtain ⟨V,hV,hsub⟩ := D.coordinateFlowout_zero_neighborhood χ j hp hχ x hshift
  refine ⟨(torusFlow (-t)) ⁻¹' V,?_,?_⟩
  · apply (torusFlow.continuous continuous_const continuous_id).continuousAt.preimage_mem_nhds
    simpa only [ABCFlow.coordinateFlowout,← hp,id_eq,← Flow.map_add,neg_add_cancel,
      Flow.map_zero_apply] using hV
  · rintro y ⟨hyV,hy⟩
    obtain ⟨q,hq,he⟩ := hsub ⟨hyV,D.flowTube_invariant (-t) hy⟩
    refine ⟨shift q,⟨hq.1,hq.2⟩,?_⟩
    have hi := congrArg (torusFlow t) he
    simpa only [ABCFlow.coordinateFlowout,shift,← Flow.map_add,add_neg_cancel,
      Flow.map_zero_apply] using hi

end CompactReturnData
end ABCFlow
