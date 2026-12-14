/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.RadialDiskSeparation
import ABCFlow.CompactLocalFrontier
import ABCFlow.WeightedFrontierIntersection

/-! Every sufficiently small continuous positive radial graph meets its actual
image under a local map fixing zero and preserving a positive weighted area. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.NormalForm
open Set MeasureTheory RadialGeometry DomainTopology

theorem radial_graph_intersects_image (e : OpenPartialHomeomorph ℂ ℂ)
    {ρ : ℂ → ℝ} (hρ : Continuous ρ) (h0 : e 0=0)
    (hp : ∀ w∈e.source, 0<ρ w) (hpT : ∀ y∈e.target, 0<ρ y)
    (hm : ∀ S : Set ℂ, MeasurableSet S → S⊆e.source → weightedArea ρ (e '' S)=weightedArea ρ S)
    {r : Circle → ℝ} (hr : Continuous r) (hrp : ∀ u, 0<r u)
    (hs : closure (disk r)⊆e.source) :
    (graph r∩e '' graph r).Nonempty := by
  have hD := disk_open hr hrp
  have hc := disk_closure_compact hr hrp
  have hsub : disk r⊆e.source := subset_closure.trans hs
  have hE := e.isOpen_image_of_subset_source hD hsub
  have hcE := local_image_closure_compact e hc hs
  have hn := disk_frontier_nonempty hr hrp
  have hcommon : (disk r∩e '' disk r).Nonempty :=
    ⟨0,zero_mem_disk r,⟨0,zero_mem_disk r,h0⟩⟩
  have hfar : ((closure (disk r))ᶜ∩(closure (e '' disk r))ᶜ).Nonempty := by
    obtain ⟨z,hz⟩ := (ne_univ_iff_exists_notMem _).mp (hc.union hcE).ne_univ
    exact ⟨z,fun h => hz (Or.inl h),fun h => hz (Or.inr h)⟩
  have hi := weighted_frontiers_intersect hρ hD hE hc (disk_regular hr hrp)
    (disk_preconnected hrp) (disk_exterior_preconnected hr hrp)
    (local_image_frontier_preconnected e hc hs (disk_frontier_preconnected hr hrp))
    hn (local_image_frontier_nonempty e hc hs hn) hcommon hfar
    (fun w hw => hp w (hsub hw))
    (fun y hy => by obtain ⟨w,hw,rfl⟩ := hy; exact hpT _ (e.map_source (hsub hw)))
    (hm _ hD.measurableSet hsub)
  rw [← local_image_frontier e hc hs,disk_frontier_graph hr hrp] at hi
  exact hi

def SmallRadialIntersection (K : ℂ → ℂ) : Prop :=
  ∃ ε>0, ∀ r : Circle → ℝ, Continuous r → (∀ u, 0<r u) → (∀ u, r u<ε) →
    (graph r∩K '' graph r).Nonempty

theorem smallRadialIntersection_of_localEquiv {K : ℂ → ℂ} {ρ : ℂ → ℝ}
    (hρ : Continuous ρ) (h0 : K 0=0) (hL : AnalyticMeasuredLocalEquivData K ρ) :
    SmallRadialIntersection K := by
  obtain ⟨e,he,hsrc,_,_,hp,hpT,hm⟩ := hL
  obtain ⟨ε,hε,hball⟩ := Metric.mem_nhds_iff.mp (e.open_source.mem_nhds hsrc)
  refine ⟨ε,hε,?_⟩
  intro r hr hrp hrε
  have hs : closure (disk r)⊆e.source := by
    intro z hz
    apply hball
    rw [Metric.mem_ball,dist_zero_right]
    rw [disk_closure hr hrp] at hz
    have hnorm : ‖z‖≤r (direction z) := by
      have h := (div_le_iff₀ (hrp (direction z))).mp hz
      simpa using h
    exact hnorm.trans_lt (hrε _)
  have he0 : e 0=0 := by rw [he]; exact h0
  have hmass (S : Set ℂ) (hS : MeasurableSet S) (hSe : S⊆e.source) :
      weightedArea ρ (e '' S)=weightedArea ρ S := by
    rw [he]
    exact (hm S hS hSe).1
  have hi := radial_graph_intersects_image e hρ he0 hp hpT hmass hr hrp hs
  rwa [he] at hi

end ABCFlow.NormalForm

