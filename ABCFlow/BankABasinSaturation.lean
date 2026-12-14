/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAFlowInvariance

/-! The actual saddle basin is precisely the integer-time saturation of the
small canonical analytic chart. The same witness supplies both inclusions. -/
set_option autoImplicit false
noncomputable section
open Filter
open scoped Topology
namespace ABCFlow.BankABasinSaturation
open BankASaddleTimeMaps BankAInvariantManifolds BankAFlowInvariance

theorem basin_flow_invariant (alpha : Bool) {x : Space}
    (hx : Tendsto (fun t => coverFlow t x) (basinFilter alpha)
      (𝓝 (equilibrium alpha))) (s : ℝ) :
    Tendsto (fun t => coverFlow t (coverFlow s x)) (basinFilter alpha)
      (𝓝 (equilibrium alpha)) := by
  have h := (coverFlow.continuous_toFun s).continuousAt.tendsto.comp hx
  rw [flow_fixed (equilibrium_field alpha)] at h
  have he : (fun t => coverFlow s (coverFlow t x)) =
      (fun t => coverFlow t (coverFlow s x)) := by
    funext t
    rw [← coverFlow.map_add,← coverFlow.map_add,add_comm s t]
  simpa only [Function.comp_def,he] using h

theorem basin_iff_saturation (alpha : Bool) (x : Space) :
    Tendsto (fun t => coverFlow t x) (basinFilter alpha) (𝓝 (equilibrium alpha)) ↔
      ∃ (n : ℕ) (u : Plane), ‖u‖ < (data alpha).radius ∧
        x = coverFlow (-((n : ℝ)*time alpha)) (chart alpha u) := by
  constructor
  · intro hx
    have hn : Tendsto (fun n : ℕ => (coverFlow (time alpha))^[n] x)
        atTop (𝓝 (equilibrium alpha)) := by
      have hfix := flow_fixed (equilibrium_field alpha)
      cases alpha
      · exact (FlowDiscreteConvergence.tendsto_backward_iff_iterate coverFlow hfix).mp hx
      · exact (FlowDiscreteConvergence.tendsto_flow_iff_iterate coverFlow hfix).mp hx
    have hc : Tendsto (fun n : ℕ => coordinates alpha (coverFlow ((n : ℝ)*time alpha) x))
        atTop (𝓝 0) := by
      have h := (coordinates_continuous alpha).continuousAt.tendsto.comp hn
      have hz : coordinates alpha (equilibrium alpha) = 0 := by simp [coordinates]
      rw [hz] at h
      simpa only [Function.comp_def,flow_iterates] using h
    have hs : ∀ᶠ n : ℕ in atTop,
        ‖(coordinates alpha (coverFlow ((n : ℝ)*time alpha) x)).1‖ < (data alpha).radius := by
      have h : ∀ᶠ n : ℕ in atTop,
          (coordinates alpha (coverFlow ((n : ℝ)*time alpha) x)).1 ∈
            Metric.ball (0 : Plane) (data alpha).radius :=
        (continuous_fst.continuousAt.tendsto.comp hc)
          (Metric.ball_mem_nhds (0 : Plane) (data alpha).radius_pos)
      simpa only [Metric.mem_ball,dist_zero_right,Prod.fst_zero] using h
    obtain ⟨n,hnchart,hnsmall⟩ := ((basin_eventually_in_chart alpha hx).and hs).exists
    refine ⟨n,(coordinates alpha (coverFlow ((n : ℝ)*time alpha) x)).1,hnsmall,?_⟩
    rw [← hnchart,← coverFlow.map_add,neg_add_cancel,coverFlow.map_zero]
    rfl
  · rintro ⟨n,u,hu,rfl⟩
    exact basin_flow_invariant alpha (chart_flow_converges alpha hu) _

end ABCFlow.BankABasinSaturation
