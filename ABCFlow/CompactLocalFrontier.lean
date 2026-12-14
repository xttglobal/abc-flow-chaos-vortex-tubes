/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticMeasuredLocalEquiv
import Mathlib.Topology.OpenPartialHomeomorph.IsImage

/-! Compact closure containment removes target-relative qualifications from
local-homeomorphism boundary transport. No global extension is used. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.DomainTopology
open Set

theorem local_image_closure (e : OpenPartialHomeomorph ℂ ℂ) {D : Set ℂ}
    (hc : IsCompact (closure D)) (hs : closure D⊆e.source) :
    closure (e '' D)=e '' closure D := by
  have hcont : ContinuousOn e (closure D) := e.continuousOn.mono hs
  apply Subset.antisymm
  · exact closure_minimal (image_mono subset_closure) (hc.image_of_continuousOn hcont).isClosed
  · exact hcont.image_closure

theorem local_image_frontier (e : OpenPartialHomeomorph ℂ ℂ) {D : Set ℂ}
    (hc : IsCompact (closure D)) (hs : closure D⊆e.source) :
    e '' frontier D=frontier (e '' D) := by
  have hd : D⊆e.source := subset_closure.trans hs
  have hi : e.IsImage D (e '' D) := by
    intro x hx
    constructor
    · rintro ⟨y,hy,he⟩
      have hyx : y=x := e.injOn (hd hy) hx he
      rwa [← hyx]
    · intro hxD
      exact ⟨x,hxD,rfl⟩
  have hfD : frontier D⊆e.source := frontier_subset_closure.trans hs
  have hfE : frontier (e '' D)⊆e.target := by
    intro y hy
    have hyc := frontier_subset_closure hy
    rw [local_image_closure e hc hs] at hyc
    obtain ⟨x,hx,rfl⟩ := hyc
    exact e.map_source (hs hx)
  simpa only [inter_eq_right.mpr hfD,inter_eq_right.mpr hfE] using hi.frontier.image_eq

theorem local_image_closure_compact (e : OpenPartialHomeomorph ℂ ℂ) {D : Set ℂ}
    (hc : IsCompact (closure D)) (hs : closure D⊆e.source) :
    IsCompact (closure (e '' D)) := by
  rw [local_image_closure e hc hs]
  exact hc.image_of_continuousOn (e.continuousOn.mono hs)

theorem local_image_frontier_preconnected (e : OpenPartialHomeomorph ℂ ℂ) {D : Set ℂ}
    (hc : IsCompact (closure D)) (hs : closure D⊆e.source)
    (hp : IsPreconnected (frontier D)) : IsPreconnected (frontier (e '' D)) := by
  rw [← local_image_frontier e hc hs]
  exact hp.image e (e.continuousOn.mono (frontier_subset_closure.trans hs))

theorem local_image_frontier_nonempty (e : OpenPartialHomeomorph ℂ ℂ) {D : Set ℂ}
    (hc : IsCompact (closure D)) (hs : closure D⊆e.source)
    (hp : (frontier D).Nonempty) : (frontier (e '' D)).Nonempty := by
  rw [← local_image_frontier e hc hs]
  exact hp.image e

end ABCFlow.DomainTopology

