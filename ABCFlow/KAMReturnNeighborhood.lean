/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnGerm
import Mathlib.Analysis.Analytic.ChangeOrigin

/-! An actual analytic area-return neighborhood, conditional only on a
positive-time deck-closing orbit in the specified flux box. This constructs
the local domains and inverse; it does not assert that the orbit exists or
that the neighborhood is invariant, and it does not assume a KAM theorem. -/

set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Filter Set MeasureTheory
open scoped Topology

structure AnalyticAreaReturnNeighborhood (c : Core) (m : Plane) (T : ℝ) where
  time : Plane → ℝ
  returnMap : Plane → Plane
  straightening : OpenPartialHomeomorph Plane Plane
  areaReturn : OpenPartialHomeomorph Plane Plane
  domain : Set Plane
  time_at_core : time m = T
  return_at_core : returnMap m = m
  event_at_core : ReturnEquation c time returnMap m
  straightening_eq : (straightening : Plane → Plane) = straighten c (m 0)
  core_in_source : m ∈ straightening.source
  areaReturn_eq : (areaReturn : Plane → Plane) =
    conjugatedReturn c (m 0) returnMap straightening
  fixed_point : areaReturn (straighten c (m 0) m) = straighten c (m 0) m
  domain_open : IsOpen domain
  core_in_domain : straighten c (m 0) m ∈ domain
  domain_straightening : domain ⊆ straightening.target
  domain_source : domain ⊆ areaReturn.source
  domain_target : domain ⊆ areaReturn.target
  return_in_chart : ∀ z ∈ domain, returnMap (straightening.symm z) ∈ straightening.source
  regular : ∀ z ∈ domain,
    AnalyticAt ℝ areaReturn z ∧ AnalyticAt ℝ areaReturn.symm z ∧
    AnalyticAt ℝ (time ∘ straightening.symm) z ∧
    0 < time (straightening.symm z) ∧
    ReturnEquation c time returnMap (straightening.symm z) ∧
    (fderiv ℝ areaReturn z).toLinearMap.det = 1
  area_measure : ∀ S : Set Plane, MeasurableSet S → S ⊆ domain →
    Measure.map areaReturn (volume.restrict S) = volume.restrict (areaReturn '' S)

theorem exists_analytic_area_return_neighborhood (c : Core) (m : Plane) (T : ℝ)
    (hm : m ∈ fluxBox c) (hT : 0 < T)
    (hclose : scaledFlow T (chart c m) = chart c m + scaledDeck (winding c)) :
    Nonempty (AnalyticAreaReturnNeighborhood c m T) := by
  obtain ⟨τ, P, hτm, hPm, hτ, hP, he, _⟩ := exists_analytic_return_germ c m T hm hclose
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
    area_measure := ?_ }⟩
  intro S hS hSV
  exact map_volume_of_det_one hS
    (fun z hz => (hV z (hSV hz)).2.2.2.1.differentiableAt)
    (fun z hz => (hV z (hSV hz)).2.2.2.2.2.2.2.2)
    (h.injOn.mono fun z hz => (hV z (hSV hz)).2.1)

theorem AnalyticAreaReturnNeighborhood.inverse_chart_return
    {c : Core} {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood c m T)
    {z : Plane} (hz : z ∈ N.domain) :
    N.straightening.symm (N.areaReturn z) = N.returnMap (N.straightening.symm z) := by
  rw [show N.areaReturn z = N.straightening (N.returnMap (N.straightening.symm z)) by
    rw [N.areaReturn_eq, conjugatedReturn, N.straightening_eq]]
  exact N.straightening.left_inv (N.return_in_chart z hz)

end ABCFlow.KAM
