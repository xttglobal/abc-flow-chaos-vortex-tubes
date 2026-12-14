/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMStraighteningInverse

/-! Analyticity of the same stored section time and return map, obtained
by undoing their stored straightening charts without choosing another germ. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology

namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
variable {c : Core} {m : Plane} {T : ℝ} (N : AnalyticAreaReturnNeighborhood c m T)

theorem time_analytic_at_source {p : Plane} (hp : p ∈ N.straightening.source)
    (hq : N.straightening p ∈ N.domain) : AnalyticAt ℝ N.time p := by
  have ha := (N.regular _ hq).2.2.1.fun_comp (N.straightening_analytic p)
  apply ha.congr
  filter_upwards [N.straightening.open_source.mem_nhds hp] with u hu
  change N.time (N.straightening.symm (N.straightening u))=N.time u
  rw [N.straightening.left_inv hu]

theorem time_analytic_at_core : AnalyticAt ℝ N.time m := by
  apply N.time_analytic_at_source N.core_in_source
  rw [N.straightening_eq]
  exact N.core_in_domain

theorem returnMap_analytic_at_core (hm : m ∈ fluxBox c) : AnalyticAt ℝ N.returnMap m := by
  have hz : N.straightening m=straighten c (m 0) m := congrFun N.straightening_eq m
  have hFa : AnalyticAt ℝ N.areaReturn (N.straightening m) := by
    rw [hz]
    exact (N.regular _ N.core_in_domain).1
  have hGa : AnalyticAt ℝ N.straightening.symm (N.areaReturn (N.straightening m)) := by
    rw [hz,N.fixed_point]
    exact N.straightening_inverse_analytic hm
  have ha := (hGa.fun_comp hFa).fun_comp (N.straightening_analytic m)
  apply ha.congr
  have hdomain : ∀ᶠ u in 𝓝 m, N.straightening u ∈ N.domain :=
    (N.straightening_analytic m).continuousAt.eventually_mem
      (N.domain_open.mem_nhds (by rw [hz]; exact N.core_in_domain))
  filter_upwards [N.straightening.open_source.mem_nhds N.core_in_source,hdomain] with u hu hd
  have he := N.inverse_chart_return hd
  rw [N.straightening.left_inv hu] at he
  exact he

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

