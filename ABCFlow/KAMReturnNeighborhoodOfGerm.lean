/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnNeighborhood

/-! An analytic area-return neighborhood preserving a supplied return germ.

The construction reuses the neighborhood argument of `KAMReturnNeighborhood`,
but takes the already identified time and return map as inputs. Its output
keeps these functions exactly, so subsequent
derivative or jet bounds need no separate event-germ identification theorem.
No orbit existence, invariant neighborhood, twist or KAM conclusion is asserted.
-/

set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Filter Set MeasureTheory
open scoped Topology

theorem exists_analytic_area_return_neighborhood_of_germ
    (c : Core) (m : Plane) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (hm : m ∈ fluxBox c) (hT : 0 < T)
    (hτm : τ m = T) (hPm : P m = m)
    (hτ : AnalyticAt ℝ τ m) (hP : AnalyticAt ℝ P m)
    (he : ReturnEquation c τ P m) :
    ∃ N : AnalyticAreaReturnNeighborhood c m T, N.time = τ ∧ N.returnMap = P := by
  obtain ⟨g, hg, hgm, hi⟩ := straighten_localInverse c (m 0) m (density_pos_on_fluxBox c hm)
  let z₀ := straighten c (m 0) m
  have hg₀ : g m = z₀ := congrFun hg m
  have hz₀ : z₀ ∈ g.target := hg₀ ▸ g.map_source hgm
  have hgi : g.symm z₀ = m := by rw [← hg₀]; exact g.left_inv hgm
  have hcont : Tendsto g.symm (𝓝 z₀) (𝓝 m) := by
    simpa only [hg₀] using g.tendsto_symm hgm
  let F := conjugatedReturn c (m 0) P g
  have hFa : AnalyticAt ℝ F z₀ :=
    conjugatedReturn_analyticAt c (m 0) P g z₀ (hgi.symm ▸ hP) hi
  have hFfix : F z₀ = z₀ := by simp only [F, conjugatedReturn, hgi, hPm, z₀]
  have hFd : (fderiv ℝ F z₀).toLinearMap.det = 1 :=
    conjugatedReturn_det c (m 0) τ P g hg z₀ hz₀
      (hgi.symm ▸ hτ.differentiableAt) (hgi.symm ▸ hP.differentiableAt)
      hi.differentiableAt (hgi.symm ▸ he)
  obtain ⟨h, hh, hhz, hhi⟩ := TriangularStraightening.exists_analytic_localInverse
    hFa (hFd.trans_ne one_ne_zero)
  have hhfix : h z₀ = z₀ := (congrFun hh z₀).trans hFfix
  have hhiz : AnalyticAt ℝ h.symm z₀ := hFfix ▸ hhi
  have hhzt : z₀ ∈ h.target := hhfix ▸ h.map_source hhz
  have hpos : ∀ᶠ u in 𝓝 m, 0 < τ u :=
    hτ.continuousAt (Ioi_mem_nhds (show 0 < τ m by rw [hτm]; exact hT))
  have heN : ∀ᶠ u in 𝓝 m, ReturnEquation c τ P u := he.eventually_nhds
  have hnear : ∀ᶠ z in 𝓝 z₀,
      z ∈ g.target ∧ z ∈ h.source ∧ z ∈ h.target ∧
      AnalyticAt ℝ h z ∧ AnalyticAt ℝ h.symm z ∧
      AnalyticAt ℝ (τ ∘ g.symm) z ∧ 0 < τ (g.symm z) ∧
      ReturnEquation c τ P (g.symm z) ∧ (fderiv ℝ h z).toLinearMap.det = 1 := by
    filter_upwards [g.open_target.mem_nhds hz₀, h.open_source.mem_nhds hhz,
      h.open_target.mem_nhds hhzt, hi.eventually_analyticAt, hhiz.eventually_analyticAt,
      hcont.eventually hτ.eventually_analyticAt, hcont.eventually hP.eventually_analyticAt,
      hcont.eventually hpos, hcont.eventually heN] with z hgz hsz htz hiz hhz hτz hPz hpz hez
    have haz := conjugatedReturn_analyticAt c (m 0) P g z hPz hiz
    have hdz := conjugatedReturn_det c (m 0) τ P g hg z hgz
      hτz.differentiableAt hPz.differentiableAt hiz.differentiableAt hez
    refine ⟨hgz, hsz, htz, ?_, hhz, hτz.comp hiz, hpz, hez, ?_⟩
    · simpa only [hh] using haz
    · simpa only [hh] using hdz
  have hchart : ∀ᶠ z in 𝓝 z₀, P (g.symm z) ∈ g.source := by
    have hpSource : ∀ᶠ u in 𝓝 m, P u ∈ g.source :=
      hP.continuousAt (g.open_source.mem_nhds (hPm.symm ▸ hgm))
    exact hcont.eventually hpSource
  obtain ⟨V, hVall, hVo, hzV⟩ := eventually_nhds_iff.mp (hnear.and hchart)
  have hV := fun z hz => (hVall z hz).1
  refine ⟨{
    time := τ
    returnMap := P
    straightening := g
    areaReturn := h
    domain := V
    time_at_core := hτm
    return_at_core := hPm
    event_at_core := he
    straightening_eq := hg
    core_in_source := hgm
    areaReturn_eq := hh
    fixed_point := hhfix
    domain_open := hVo
    core_in_domain := hzV
    domain_straightening := fun z hz => (hV z hz).1
    domain_source := fun z hz => (hV z hz).2.1
    domain_target := fun z hz => (hV z hz).2.2.1
    return_in_chart := fun z hz => (hVall z hz).2
    regular := fun z hz => (hV z hz).2.2.2
    area_measure := ?_ }, rfl, rfl⟩
  intro S hS hSV
  exact map_volume_of_det_one hS
    (fun z hz => (hV z (hSV hz)).2.2.2.1.differentiableAt)
    (fun z hz => (hV z (hSV hz)).2.2.2.2.2.2.2.2)
    (h.injOn.mono fun z hz => (hV z (hSV hz)).2.1)

end ABCFlow.KAM

