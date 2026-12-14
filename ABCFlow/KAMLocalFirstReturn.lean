/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreLocalHits
import ABCFlow.LocalReturnAvoidance

/-! Genuine first return to one small embedded closed section disc, for the
same stored KAM return map and time. The source neighborhood need not be invariant. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow

theorem eventually_time_interval_of_prod
    {X : Type*} [TopologicalSpace X] {x : X} {t : ℝ} {P : X → ℝ → Prop}
    (h : ∀ᶠ p : X × ℝ in 𝓝 (x,t), P p.1 p.2) :
    ∃ d > 0, ∀ᶠ v in 𝓝 x, ∀ s ∈ Ioo (t-d) (t+d), P v s := by
  rw [nhds_prod_eq] at h
  obtain ⟨U,hU,W,hW,hUW⟩ := mem_prod_iff.mp h
  obtain ⟨d,hd,hball⟩ := Metric.mem_nhds_iff.mp hW
  refine ⟨d,hd,?_⟩
  filter_upwards [hU] with v hv
  intro s hs
  apply hUW (a := (v,s))
  refine ⟨hv,hball ?_⟩
  simpa only [Metric.mem_ball,Real.dist_eq,abs_lt] using
    (show -d < s-t ∧ s-t < d by constructor <;> linarith [hs.1,hs.2])

namespace KAM

structure LocalDiscReturnNeighborhood {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) where
  radius : ℝ
  radius_pos : 0 < radius
  domain : Set Plane
  domain_nhds : domain ∈ 𝓝 m
  domain_ball : domain ⊆ Metric.ball m radius
  section_injective : InjOn (physicalSection c) (Metric.closedBall m radius)
  return_mem : ∀ u ∈ domain, N.returnMap u ∈ Metric.ball m radius
  endpoint : ∀ u ∈ domain,
    torusFlow (N.time u) (physicalSection c u)=physicalSection c (N.returnMap u)
  first_return : ∀ u ∈ domain,
    IsFirstReturn (physicalSection c '' Metric.closedBall m radius)
      (physicalSection c u) (N.time u)

theorem localDiscReturnNeighborhood_exists {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hm : m ∈ fluxBox c) (hT : 0 < T) :
    Nonempty (LocalDiscReturnNeighborhood N) := by
  obtain ⟨V₀,hV₀,V₁,hV₁,hzero,hhit⟩ := N.local_endpoint_hit_targets hm
  obtain ⟨a₀,ha₀,hstart⟩ := eventually_time_interval_of_prod
    (P := fun u s => torusFlow s (physicalSection c u) ∈ physicalSection c '' V₀ → s=0) hzero
  obtain ⟨b₀,hb₀,hend⟩ := eventually_time_interval_of_prod
    (P := fun u s => torusFlow s (physicalSection c u) ∈ physicalSection c '' V₁ → s=N.time u) hhit
  let a := min a₀ (T/3)
  let b := min b₀ (T/3)
  have ha : 0 < a := lt_min ha₀ (by linarith)
  have hb : 0 < b := lt_min hb₀ (by linarith)
  have hbT : b < T := (min_le_right _ _).trans_lt (by linarith)
  have haa : a ≤ a₀ := min_le_left _ _
  have hbb : b ≤ b₀ := min_le_left _ _
  have havoid : ∀ s ∈ Icc a (T-b),
      torusFlow s (physicalSection c m) ≠ physicalSection c m := by
    intro s hs
    apply retained_core_no_intermediate_return hT N.retained_scaled_closing
    exact ⟨ha.trans_le hs.1,by linarith [hs.2]⟩
  obtain ⟨Vmid,hVmid,U,hU,havoidU⟩ := compact_middle_avoidance
    (physicalSection c) (physicalSection_continuous c) m (Icc a (T-b)) isCompact_Icc havoid
  obtain ⟨Vinj,hVinj,hinj⟩ := physicalSection_injective_nhds c m
  let W := V₀ ∩ (V₁ ∩ (Vinj ∩ physicalSection c ⁻¹' U))
  have hW : W ∈ 𝓝 m := inter_mem hV₀ (inter_mem hV₁ (inter_mem hVinj
    ((physicalSection_continuous c).continuousAt.eventually_mem hU)))
  obtain ⟨δ,hδ,hball⟩ := Metric.mem_nhds_iff.mp hW
  let r := δ/2
  have hr : 0 < r := by dsimp [r]; linarith
  have hdisc : Metric.closedBall m r ⊆ W := by
    intro u hu
    apply hball
    simp only [Metric.mem_closedBall] at hu
    simp only [Metric.mem_ball]
    dsimp [r] at hu
    linarith
  have hdisc₀ : Metric.closedBall m r ⊆ V₀ := fun _ hu => (hdisc hu).1
  have hdisc₁ : Metric.closedBall m r ⊆ V₁ := fun _ hu => (hdisc hu).2.1
  have hdiscInj : Metric.closedBall m r ⊆ Vinj := fun _ hu => (hdisc hu).2.2.1
  let S := physicalSection c '' Metric.closedBall m r
  have hSU : S ⊆ U := by
    rintro p ⟨u,hu,rfl⟩
    exact (hdisc hu).2.2.2
  have hPball : ∀ᶠ u in 𝓝 m, N.returnMap u ∈ Metric.ball m r := by
    apply (N.returnMap_analytic_at_core hm).continuousAt.eventually_mem
    rw [N.return_at_core]
    exact Metric.ball_mem_nhds m hr
  have hphys : ∀ᶠ u in 𝓝 m,
      torusFlow (N.time u) (physicalSection c u)=physicalSection c (N.returnMap u) := by
    filter_upwards [N.event_at_core] with u hu
    have hp : coverFlow (N.time u) (Real.pi • chart c u)=
        Real.pi • chart c (N.returnMap u)+deck (winding c) := by
      rw [← pi_smul_scaledFlow,← hu,smul_add,pi_smul_scaledDeck]
    simp only [physicalSection,torusFlow_project,hp,project_deck]
  have hactualHit : ∀ᶠ u in 𝓝 m, torusFlow (N.time u) (physicalSection c u) ∈ S := by
    filter_upwards [hPball,hphys] with u hu he
    rw [he]
    exact ⟨N.returnMap u,Metric.ball_subset_closedBall hu,rfl⟩
  have hzeroS : ∀ᶠ u in 𝓝 m, ∀ s ∈ Ioo (-a) a,
      torusFlow s (physicalSection c u) ∈ S → s=0 := by
    filter_upwards [hstart] with u hu
    intro s hs hh
    apply hu s _ (Set.image_mono hdisc₀ hh)
    constructor <;> linarith [hs.1,hs.2]
  have hhitS : ∀ᶠ u in 𝓝 m, ∀ s ∈ Ioo (T-b) (T+b),
      torusFlow s (physicalSection c u) ∈ S → s=N.time u := by
    filter_upwards [hend] with u hu
    intro s hs hh
    apply hu s _ (Set.image_mono hdisc₁ hh)
    constructor <;> linarith [hs.1,hs.2]
  have hmidS : ∀ᶠ u in 𝓝 m, ∀ s ∈ Icc a (T-b), torusFlow s (physicalSection c u) ∉ S := by
    filter_upwards [hVmid] with u hu
    intro s hs hh
    exact havoidU u hu s hs (hSU hh)
  have hfirst := firstReturn_eventually_of_endpoint_middle (physicalSection c) S m N.time T a b
    ha hb hbT N.time_analytic_at_core.continuousAt N.time_at_core hactualHit hzeroS hhitS hmidS
  let V := Metric.ball m r ∩ {u | N.returnMap u ∈ Metric.ball m r ∧
    torusFlow (N.time u) (physicalSection c u)=physicalSection c (N.returnMap u) ∧
    IsFirstReturn S (physicalSection c u) (N.time u)}
  have hV : V ∈ 𝓝 m := inter_mem (Metric.ball_mem_nhds m hr) (hPball.and (hphys.and hfirst))
  exact ⟨{
    radius := r
    radius_pos := hr
    domain := V
    domain_nhds := hV
    domain_ball := fun _ hu => hu.1
    section_injective := hinj.mono hdiscInj
    return_mem := fun _ hu => hu.2.1
    endpoint := fun _ hu => hu.2.2.1
    first_return := fun _ hu => hu.2.2.2 }⟩

end KAM
end ABCFlow

