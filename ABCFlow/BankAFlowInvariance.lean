/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAInvariantManifolds
import ABCFlow.StableGraphCommutants

/-! Continuous-time invariance and basin capture for the same physical saddle
charts constructed in BankAInvariantManifolds. -/
set_option autoImplicit false
noncomputable section
open Filter
open scoped Topology
namespace ABCFlow.BankAFlowInvariance
open BankASaddleTimeMaps BankAInvariantManifolds

def coordinates (alpha : Bool) (x : Space) : Plane × ℝ :=
  (basis alpha).symm (x - equilibrium alpha)

@[simp] theorem coordinates_physical (alpha : Bool) (z : Plane × ℝ) :
    coordinates alpha (physical alpha z) = z := by
  simp only [coordinates,physical,add_sub_cancel_left,ContinuousLinearEquiv.symm_apply_apply]

@[simp] theorem physical_coordinates (alpha : Bool) (x : Space) :
    physical alpha (coordinates alpha x) = x := by
  simp only [physical,coordinates,ContinuousLinearEquiv.apply_symm_apply]
  abel

theorem physical_injective (alpha : Bool) : Function.Injective (physical alpha) := by
  intro x y h
  simpa only [coordinates_physical] using congrArg (coordinates alpha) h

theorem coordinates_continuous (alpha : Bool) : Continuous (coordinates alpha) :=
  (basis alpha).symm.continuous.comp (continuous_id.sub continuous_const)

def flowMap (alpha : Bool) (t : ℝ) (z : Plane × ℝ) : Plane × ℝ :=
  coordinates alpha (coverFlow t (physical alpha z))

theorem physical_flowMap (alpha : Bool) (t : ℝ) (z : Plane × ℝ) :
    physical alpha (flowMap alpha t z) = coverFlow t (physical alpha z) :=
  physical_coordinates alpha _

theorem flowMap_continuous (alpha : Bool) (t : ℝ) : Continuous (flowMap alpha t) :=
  (coordinates_continuous alpha).comp
    ((coverFlow.continuous_toFun t).comp (physical_continuous alpha))

theorem flowMap_zero (alpha : Bool) (t : ℝ) : flowMap alpha t 0 = 0 := by
  apply physical_injective alpha
  rw [physical_flowMap,physical_zero,flow_fixed (equilibrium_field alpha)]

theorem flowMap_commutes (alpha : Bool) (t : ℝ) :
    Function.Commute (saddleMap alpha) (flowMap alpha t) := by
  intro z
  apply physical_injective alpha
  rw [physical_saddleMap,physical_flowMap,physical_flowMap,physical_saddleMap,
    ← coverFlow.map_add,← coverFlow.map_add,add_comm (time alpha) t]

theorem same_graph_invariant (alpha : Bool) (t : ℝ) :
    ∀ᶠ u in 𝓝 (0 : Plane),
      flowMap alpha t (u,(data alpha).graph u) =
        ((flowMap alpha t (u,(data alpha).graph u)).1,
         (data alpha).graph ((flowMap alpha t (u,(data alpha).graph u)).1)) :=
  StableGraphCommutants.commuting_map_preserves_graph Plane ℝ
    (data alpha).capture (data alpha).radius_pos (data alpha).constant_pos
    ((abs_nonneg stableMultiplier).trans decayRate_bounds.1.le) decayRate_bounds.2
    (fun u hu => ((data alpha).decay u hu).1)
    (flowMap_continuous alpha t).continuousAt (flowMap_zero alpha t)
    (flowMap_commutes alpha t)

theorem chart_flow_invariant (alpha : Bool) (t : ℝ) :
    ∀ᶠ u in 𝓝 (0 : Plane),
      coverFlow t (chart alpha u) =
        chart alpha ((flowMap alpha t (u,(data alpha).graph u)).1) := by
  filter_upwards [same_graph_invariant alpha t] with u hu
  change coverFlow t (physical alpha (u,(data alpha).graph u)) = _
  rw [← physical_flowMap,hu]
  rfl

theorem coordinates_iterates (alpha : Bool) (x : Space) (n : ℕ) :
    (saddleMap alpha)^[n] (coordinates alpha x) =
      coordinates alpha ((coverFlow (time alpha))^[n] x) := by
  apply physical_injective alpha
  rw [physical_iterates,physical_coordinates,physical_coordinates]

theorem basin_eventually_in_chart (alpha : Bool) {x : Space}
    (hx : Tendsto (fun t => coverFlow t x) (basinFilter alpha)
      (𝓝 (equilibrium alpha))) :
    ∀ᶠ n : ℕ in atTop,
      coverFlow ((n : ℝ)*time alpha) x =
        chart alpha (coordinates alpha (coverFlow ((n : ℝ)*time alpha) x)).1 := by
  have hn : Tendsto (fun n : ℕ => (coverFlow (time alpha))^[n] x)
      atTop (𝓝 (equilibrium alpha)) := by
    have hfix := flow_fixed (equilibrium_field alpha)
    cases alpha
    · exact (FlowDiscreteConvergence.tendsto_backward_iff_iterate coverFlow hfix).mp hx
    · exact (FlowDiscreteConvergence.tendsto_flow_iff_iterate coverFlow hfix).mp hx
  have hc : Tendsto (fun n : ℕ => (saddleMap alpha)^[n] (coordinates alpha x))
      atTop (𝓝 0) := by
    have h := (coordinates_continuous alpha).continuousAt.tendsto.comp hn
    have hzero : coordinates alpha (equilibrium alpha) = 0 := by simp [coordinates]
    rw [hzero] at h
    simpa only [Function.comp_def,coordinates_iterates] using h
  have hg := StableGraphCommutants.convergent_orbit_eventually_in_graph
    Plane ℝ (data alpha).capture hc
  filter_upwards [hg] with n h
  rw [coordinates_iterates,flow_iterates] at h
  have he : coordinates alpha (coverFlow ((n : ℝ)*time alpha) x) =
      ((coordinates alpha (coverFlow ((n : ℝ)*time alpha) x)).1,
       (data alpha).graph (coordinates alpha (coverFlow ((n : ℝ)*time alpha) x)).1) :=
    Prod.ext rfl h
  change _ = physical alpha _
  rw [← he,physical_coordinates]

end ABCFlow.BankAFlowInvariance
