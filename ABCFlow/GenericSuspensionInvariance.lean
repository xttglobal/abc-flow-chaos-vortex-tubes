/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.GenericReturnSuspension
import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Order.IntermediateValue

/-! All-time invariance from local seam stability and connected real time. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.CompactReturnData
variable {B : Type*} [TopologicalSpace B] (D : CompactReturnData B)

theorem point_locally_in_flowTube (w : B) :
    ∀ᶠ t : ℝ in 𝓝 0, torusFlow t (D.point w) ∈ D.flowTube := by
  let v := D.baseMap.symm w
  have hprevious : torusFlow (D.roof v) (D.point v)=D.point w := by
    simpa only [v,Homeomorph.apply_symm_apply] using D.endpoint v
  have hn : Ioo (-D.roof v) (D.roof w) ∈ 𝓝 (0 : ℝ) :=
    Ioo_mem_nhds (neg_neg_of_pos (D.roof_pos v)) (D.roof_pos w)
  filter_upwards [hn] with t ht
  by_cases ht0 : 0 ≤ t
  · exact ⟨⟨(w,t),ht0,ht.2.le⟩,rfl⟩
  · have htneg : t < 0 := lt_of_not_ge ht0
    refine ⟨⟨(v,t+D.roof v),?_⟩,?_⟩
    · constructor <;> linarith [ht.1]
    · change torusFlow (t+D.roof v) (D.point v)=torusFlow t (D.point w)
      rw [Flow.map_add,hprevious]

theorem flowTube_locally_invariant {x : Torus} (hx : x ∈ D.flowTube) :
    ∀ᶠ t : ℝ in 𝓝 0, torusFlow t x ∈ D.flowTube := by
  obtain ⟨⟨⟨w,s⟩,hs⟩,rfl⟩ := hx
  change ∀ᶠ t : ℝ in 𝓝 0, torusFlow t (torusFlow s (D.point w)) ∈ D.flowTube
  by_cases hs0 : s=0
  · simpa only [hs0,Flow.map_zero_apply] using D.point_locally_in_flowTube w
  by_cases hsTop : s=D.roof w
  · simpa only [hsTop,D.endpoint] using D.point_locally_in_flowTube (D.baseMap w)
  have hsp : 0 < s := lt_of_le_of_ne hs.1 (Ne.symm hs0)
  have hsR : s < D.roof w := lt_of_le_of_ne hs.2 hsTop
  have hn : Ioo (-s) (D.roof w-s) ∈ 𝓝 (0 : ℝ) :=
    Ioo_mem_nhds (neg_neg_of_pos hsp) (sub_pos.mpr hsR)
  filter_upwards [hn] with t ht
  refine ⟨⟨(w,t+s),?_⟩,?_⟩
  · constructor <;> linarith [ht.1,ht.2]
  · exact Flow.map_add torusFlow t s (D.point w)

theorem flowTube_invariant [CompactSpace B] (t : ℝ) {x : Torus} (hx : x ∈ D.flowTube) :
    torusFlow t x ∈ D.flowTube := by
  let A : Set ℝ := {s | torusFlow s x ∈ D.flowTube}
  have hclosed : IsClosed A := D.flowTube_compact.isClosed.preimage
    (torusFlow.continuous continuous_id continuous_const)
  have hopen : IsOpen A := by
    apply isOpen_iff_mem_nhds.mpr
    intro s hs
    have hlocal := D.flowTube_locally_invariant hs
    have hsub0 : Tendsto (fun u : ℝ => u-s) (𝓝 s) (𝓝 (s-s)) :=
      continuous_id.continuousAt.sub continuousAt_const
    have hsub : Tendsto (fun u : ℝ => u-s) (𝓝 s) (𝓝 (0 : ℝ)) := by
      simpa only [sub_self] using hsub0
    filter_upwards [hsub.eventually hlocal] with u hu
    change torusFlow u x ∈ D.flowTube
    simpa only [← Flow.map_add,sub_add_cancel] using hu
  have hnonempty : A.Nonempty := by
    refine ⟨0,?_⟩
    simpa only [A,mem_setOf_eq,Flow.map_zero_apply] using hx
  have hA : A=univ := (show IsClopen A from ⟨hclosed,hopen⟩).eq_univ hnonempty
  have htA : t ∈ A := hA.symm ▸ mem_univ t
  exact htA

theorem flowTube_image_eq [CompactSpace B] (t : ℝ) : torusFlow t '' D.flowTube=D.flowTube := by
  apply Subset.antisymm
  · rintro y ⟨x,hx,rfl⟩
    exact D.flowTube_invariant t hx
  · intro x hx
    refine ⟨torusFlow (-t) x,D.flowTube_invariant (-t) hx,?_⟩
    simp [← Flow.map_add]

def tubeFlow [CompactSpace B] : Flow ℝ D.flowTube :=
  torusFlow.restrict (fun t _ hx => D.flowTube_invariant t hx)

theorem tubeFlow_coe [CompactSpace B] (t : ℝ) (x : D.flowTube) :
    (D.tubeFlow t x : Torus)=torusFlow t x := rfl

def suspensionFlow [CompactSpace B] : Flow ℝ D.Suspension where
  toFun := fun t p => D.suspensionHomeomorph.symm (D.tubeFlow t (D.suspensionHomeomorph p))
  map_add' := by
    intro s t p
    simp only [Flow.map_add,Homeomorph.apply_symm_apply]
  map_zero' := by
    intro p
    simp only [Flow.map_zero_apply,Homeomorph.symm_apply_apply]
  cont' := D.suspensionHomeomorph.symm.continuous.comp
    (D.tubeFlow.continuous continuous_fst (D.suspensionHomeomorph.continuous.comp continuous_snd))

theorem suspensionFlow_conjugacy [CompactSpace B] (t : ℝ) (p : D.Suspension) :
    D.suspensionHomeomorph (D.suspensionFlow t p)=D.tubeFlow t (D.suspensionHomeomorph p) :=
  D.suspensionHomeomorph.apply_symm_apply _

theorem suspensionFlow_within [CompactSpace B] (p : D.closedStrip) (t : ℝ)
    (hphase : p.val.2+t ∈ Icc 0 (D.roof p.val.1)) :
    D.suspensionFlow t (Quotient.mk _ p)=
      Quotient.mk _ (⟨(p.val.1,p.val.2+t),hphase⟩ : D.closedStrip) := by
  apply D.suspensionHomeomorph.injective
  rw [D.suspensionFlow_conjugacy,D.suspensionHomeomorph_mk,D.suspensionHomeomorph_mk]
  apply Subtype.ext
  change torusFlow t (torusFlow p.val.2 (D.point p.val.1))=
    torusFlow (p.val.2+t) (D.point p.val.1)
  rw [← Flow.map_add,add_comm]

end ABCFlow.CompactReturnData

