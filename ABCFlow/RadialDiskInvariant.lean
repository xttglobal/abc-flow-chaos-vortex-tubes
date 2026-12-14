/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialDiskSeparation
import ABCFlow.CompactLocalFrontier

/-! Boundary invariance for one local homeomorphism fixing the center implies
invariance of the actual radial interior and its closure. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.DomainTopology

theorem open_preconnected_eq_of_frontier_eq {X : Type*} [TopologicalSpace X]
    {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hcU : IsPreconnected U) (hcV : IsPreconnected V)
    (hmeet : (U ∩ V).Nonempty) (hfr : frontier U=frontier V) : U=V := by
  apply Subset.antisymm
  · apply hcU.subset_of_closure_inter_subset hV hmeet
    rintro x ⟨hx,hxU⟩
    by_contra hn
    have hf : x ∈ frontier V := by rw [hV.frontier_eq]; exact ⟨hx,hn⟩
    rw [← hfr,hU.frontier_eq] at hf
    exact hf.2 hxU
  · apply hcV.subset_of_closure_inter_subset hU
      (by simpa only [inter_comm] using hmeet)
    rintro x ⟨hx,hxV⟩
    by_contra hn
    have hf : x ∈ frontier U := by rw [hU.frontier_eq]; exact ⟨hx,hn⟩
    rw [hfr,hV.frontier_eq] at hf
    exact hf.2 hxV

end ABCFlow.DomainTopology
namespace ABCFlow.RadialGeometry

theorem disk_invariant (e : OpenPartialHomeomorph ℂ ℂ) {r : Circle → ℝ}
    (hr : Continuous r) (hp : ∀ w, 0 < r w)
    (hsource : closure (disk r) ⊆ e.source) (hzero : e 0=0)
    (hboundary : e '' graph r=graph r) : e '' disk r=disk r := by
  have hd : disk r ⊆ e.source := subset_closure.trans hsource
  have hfr : frontier (e '' disk r)=frontier (disk r) := by
    rw [← DomainTopology.local_image_frontier e (disk_closure_compact hr hp) hsource,
      disk_frontier_graph hr hp,hboundary]
  exact DomainTopology.open_preconnected_eq_of_frontier_eq
    (e.isOpen_image_of_subset_source (disk_open hr hp) hd) (disk_open hr hp)
    ((disk_preconnected hp).image e (e.continuousOn.mono hd)) (disk_preconnected hp)
    ⟨0,⟨0,zero_mem_disk r,hzero⟩,zero_mem_disk r⟩ hfr

theorem closed_disk_invariant (e : OpenPartialHomeomorph ℂ ℂ) {r : Circle → ℝ}
    (hr : Continuous r) (hp : ∀ w, 0 < r w)
    (hsource : closure (disk r) ⊆ e.source) (hzero : e 0=0)
    (hboundary : e '' graph r=graph r) : e '' closure (disk r)=closure (disk r) := by
  rw [← DomainTopology.local_image_closure e (disk_closure_compact hr hp) hsource,
    disk_invariant e hr hp hsource hzero hboundary]

end ABCFlow.RadialGeometry
