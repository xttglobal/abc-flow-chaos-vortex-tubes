/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnalyticSectionMap

/-! Persistence of actual first returns on source-section neighborhoods.
The middle-time argument uses exclusion from the closed full section plane;
local event uniqueness handles both time endpoints. -/

set_option autoImplicit false

namespace ABCFlow

open Set Filter
open scoped Topology

theorem sectionPlane_isClosed : IsClosed sectionPlane :=
  isClosed_eq (continuous_apply 2) continuous_const

/-- Near one lifted section point, no other periodic section level occurs. -/
theorem eventually_section_hit_iff (x : Space) (t : ℝ)
    (hx : project (coverFlow t x) ∈ sectionPlane) :
    ∀ᶠ p : Space × ℝ in 𝓝 (x, t),
      torusFlow p.2 (project p.1) ∈ sectionPlane ↔
        coverFlow p.2 p.1 2 = coverFlow t x 2 := by
  let z := coverFlow t x 2
  have hc : Continuous (fun p : Space × ℝ => coverFlow p.2 p.1 2) :=
    (continuous_apply 2).comp
      (coverFlow.cont'.comp (continuous_snd.prodMk continuous_fst))
  have hn : Ioo (z - Real.pi) (z + Real.pi) ∈ 𝓝 z :=
    Ioo_mem_nhds (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  filter_upwards [hc.continuousAt.eventually hn] with p hp
  have hp' : coverFlow p.2 p.1 2 ∈ Ico (z - Real.pi)
      (z - Real.pi + 2 * Real.pi) := ⟨hp.1.le, by linarith [hp.2]⟩
  have hz : z ∈ Ico (z - Real.pi) (z - Real.pi + 2 * Real.pi) := by
    constructor <;> linarith [Real.pi_pos]
  change ((coverFlow t x 2 : ℝ) : AddCircle (2 * Real.pi)) = _ at hx
  simp only [torusFlow_project, sectionPlane, mem_setOf_eq, project]
  constructor
  · intro h
    exact (AddCircle.coe_eq_coe_iff_of_mem_Ico hp' hz).mp (h.trans hx.symm)
  · intro h
    rw [h]
    exact hx

/-- A neighborhood statement in a product gives one time interval valid
for every sufficiently close section coordinate. -/
theorem eventually_time_interval {u : Plane} {t : ℝ} {P : Plane → ℝ → Prop}
    (h : ∀ᶠ p : Plane × ℝ in 𝓝 (u, t), P p.1 p.2) :
    ∃ d > 0, ∀ᶠ v in 𝓝 u, ∀ s ∈ Ioo (t - d) (t + d), P v s := by
  rw [nhds_prod_eq] at h
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_prod_iff.mp h
  obtain ⟨d, hd, hball⟩ := Metric.mem_nhds_iff.mp hV
  refine ⟨d, hd, ?_⟩
  filter_upwards [hU] with v hv
  intro s hs
  apply hUV (a := (v, s)) ⟨hv, hball ?_⟩
  simpa only [Metric.mem_ball, Real.dist_eq, abs_lt] using
    (show -d < s - t ∧ s - t < d by constructor <;> linarith [hs.1, hs.2])

set_option maxHeartbeats 800000 in
/-- Two transverse endpoint germs and compact middle-time avoidance
preserve the genuine first-return property. -/
theorem firstReturn_eventually_of_local_hits
    (N : HSet) (u : Plane) (t : ℝ) (τ : Plane → ℝ)
    (ht : IsFirstReturn sectionPlane (project (N.chart u)) t)
    (hτ : ContinuousAt τ u) (hτ0 : τ u = t)
    (hzero : ∀ᶠ p : Plane × ℝ in 𝓝 (u, 0),
      torusFlow p.2 (project (N.chart p.1)) ∈ sectionPlane ↔ p.2 = 0)
    (hhit : ∀ᶠ p : Plane × ℝ in 𝓝 (u, t),
      torusFlow p.2 (project (N.chart p.1)) ∈ sectionPlane ↔ τ p.1 = p.2) :
    ∀ᶠ v in 𝓝 u, IsFirstReturn sectionPlane (project (N.chart v)) (τ v) := by
  obtain ⟨a, ha, hstart⟩ := eventually_time_interval
    (P := fun v s => torusFlow s (project (N.chart v)) ∈ sectionPlane ↔ s = 0) hzero
  obtain ⟨b, hb, hend⟩ := eventually_time_interval
    (P := fun v s => torusFlow s (project (N.chart v)) ∈ sectionPlane ↔ τ v = s) hhit
  let A := min a (t / 3)
  let B := min b (t / 3)
  have hA : 0 < A := lt_min ha (by linarith [ht.1])
  have hB : 0 < B := lt_min hb (by linarith [ht.1])
  have hAt : A < t := (min_le_right _ _).trans_lt (by linarith [ht.1])
  have hBt : B < t := (min_le_right _ _).trans_lt (by linarith [ht.1])
  have hmid : ∀ᶠ v in 𝓝 u, ∀ s ∈ Icc A (t - B),
      torusFlow s (project (N.chart v)) ∉ sectionPlane := by
    apply isCompact_Icc.eventually_forall_of_forall_eventually
      (P := fun v s => torusFlow s (project (N.chart v)) ∉ sectionPlane)
    intro s hs
    have hnot := ht.2.2 s ⟨hA.trans_le hs.1, by linarith [hs.2]⟩
    have hc : Continuous (fun p : Plane × ℝ =>
        torusFlow p.2 (project (N.chart p.1))) :=
      torusFlow.cont'.comp (continuous_snd.prodMk
        (project_continuous.comp (N.chart_continuous.comp continuous_fst)))
    have hn : sectionPlaneᶜ ∈ 𝓝 (torusFlow s (project (N.chart u))) :=
      sectionPlane_isClosed.isOpen_compl.mem_nhds hnot
    exact (hc.continuousAt (x := (u, s))).eventually hn
  have hnear : ∀ᶠ v in 𝓝 u, τ v ∈ Ioo (t - B) (t + B) := by
    apply hτ.eventually
    rw [hτ0]
    exact Ioo_mem_nhds (by linarith) (by linarith)
  filter_upwards [hstart, hend, hmid, hnear] with v hv0 hvT hvm hvτ
  have hτb : τ v ∈ Ioo (t - b) (t + b) := by
    have hBb : B ≤ b := min_le_left _ _
    constructor <;> linarith [hvτ.1, hvτ.2]
  refine ⟨by linarith [hvτ.1], (hvT _ hτb).mpr rfl, ?_⟩
  intro s hs hh
  by_cases hsa : s < A
  · have hsa' : s ∈ Ioo (0 - a) (0 + a) := by
      have hAa : A ≤ a := min_le_left _ _
      constructor <;> linarith [hs.1]
    exact hs.1.ne' ((hv0 s hsa').mp hh)
  · by_cases hsb : s ≤ t - B
    · exact hvm s ⟨le_of_not_gt hsa, hsb⟩ hh
    · have hsb' : s ∈ Ioo (t - b) (t + b) := by
        have hBb : B ≤ b := min_le_left _ _
        constructor <;> linarith [hs.2, hvτ.2]
      exact hs.2.ne ((hvT s hsb').mp hh).symm

/-- Actual transverse return times have analytic germs which remain first
returns for all sufficiently nearby starts in the source section. -/
theorem exists_analytic_firstReturn_germ (N : HSet) (u : Plane) (t : ℝ)
    (ht : IsFirstReturn sectionPlane (project (N.chart u)) t)
    (hsource : field (N.chart u) 2 ≠ 0)
    (harrival : field (coverFlow t (N.chart u)) 2 ≠ 0) :
    ∃ τ : Plane → ℝ, τ u = t ∧ AnalyticAt ℝ τ u ∧
      (∀ᶠ v in 𝓝 u, IsFirstReturn sectionPlane (project (N.chart v)) (τ v)) ∧
      (∀ᶠ v in 𝓝 u, coverFlow (τ v) (N.chart v) 2 =
        coverFlow t (N.chart u) 2) := by
  obtain ⟨T, hT, hTa, _, hTe, hTu⟩ := exists_analytic_event
    (ContinuousLinearMap.proj 2) (N.chart u) t harrival
  let τ : Plane → ℝ := T ∘ N.chart
  have ha : AnalyticAt ℝ τ u := hTa.comp (N.chart_analyticAt u)
  have hτ0 : τ u = t := hT
  have hc : Continuous (fun p : Plane × ℝ => (N.chart p.1, p.2)) :=
    (N.chart_continuous.comp continuous_fst).prodMk continuous_snd
  have hhit : ∀ᶠ p : Plane × ℝ in 𝓝 (u, t),
      torusFlow p.2 (project (N.chart p.1)) ∈ sectionPlane ↔ τ p.1 = p.2 := by
    have hp := eventually_section_hit_iff (N.chart u) t
      (by simpa only [torusFlow_project] using ht.2.1)
    filter_upwards [hc.continuousAt.eventually hp, hc.continuousAt.eventually hTu]
      with p hp hu
    exact hp.trans hu
  have hsource' : field (coverFlow 0 (N.chart u)) 2 ≠ 0 := by simpa using hsource
  obtain ⟨T0, _, _, _, _, hT0⟩ := exists_analytic_event
    (ContinuousLinearMap.proj 2) (N.chart u) 0 hsource'
  have hbase : project (coverFlow 0 (N.chart u)) ∈ sectionPlane := by
    simp [sectionPlane, project, HSet.chart_z]
  have hz : ∀ᶠ p : Plane × ℝ in 𝓝 (u, 0),
      torusFlow p.2 (project (N.chart p.1)) ∈ sectionPlane ↔ p.2 = 0 := by
    have hp := eventually_section_hit_iff (N.chart u) 0 hbase
    have he0 : ∀ᶠ v in 𝓝 u, T0 (N.chart v) = 0 := by
      have hd : Continuous (fun v : Plane => (N.chart v, (0 : ℝ))) :=
        N.chart_continuous.prodMk continuous_const
      filter_upwards [hd.continuousAt.eventually hT0] with v hv
      apply hv.mp
      simp [HSet.chart_z]
    filter_upwards [hc.continuousAt.eventually hp, hc.continuousAt.eventually hT0,
      (continuous_fst.continuousAt.eventually he0)] with p hp he he0
    change (coverFlow p.2 (N.chart p.1) 2 = coverFlow 0 (N.chart u) 2 ↔
      T0 (N.chart p.1) = p.2) at he
    rw [hp, he, he0, eq_comm]
  refine ⟨τ, hτ0, ha,
    firstReturn_eventually_of_local_hits N u t τ ht ha.continuousAt hτ0 hz hhit, ?_⟩
  exact N.chart_continuous.continuousAt.eventually hTe

end ABCFlow

