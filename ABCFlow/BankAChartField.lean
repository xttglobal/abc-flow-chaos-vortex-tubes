/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAChartNormals
import ABCFlow.StableGraphCompactFamilies
import Mathlib.Analysis.Calculus.ContDiff.Comp

/-! Uniform time-local invariance makes the original ABC vector field tangent
to the actual canonical graph. Its normal is continuous at the saddle. -/
set_option autoImplicit false
noncomputable section
open Filter Set
open scoped Topology
namespace ABCFlow.BankAChartField
open BankASaddleTimeMaps BankAInvariantManifolds BankAFlowInvariance BankAChartNormals

theorem graphDerivative_zero (alpha : Bool) : graphDerivative alpha 0 = 0 :=
  (data alpha).tangent.fderiv

theorem graphDerivative_continuousAt_zero (alpha : Bool) :
    ContinuousAt (graphDerivative alpha) 0 :=
  ((data alpha).analytic.contDiffAt : ContDiffAt ℝ 1 (data alpha).graph 0).continuousAt_fderiv
    (by norm_num)

theorem chartNormal_continuousAt_zero (alpha : Bool) :
    ContinuousAt (chartNormal alpha) 0 :=
  (continuousAt_const.sub
    ((graphDerivative_continuousAt_zero alpha).clm_comp continuousAt_const)).clm_comp
      continuousAt_const

theorem uniform_graph_invariant (alpha : Bool) :
    ∀ᶠ u in 𝓝 (0 : Plane), ∀ t ∈ Icc (-1 : ℝ) 1,
      flowMap alpha t (u,(data alpha).graph u) =
        ((flowMap alpha t (u,(data alpha).graph u)).1,
         (data alpha).graph ((flowMap alpha t (u,(data alpha).graph u)).1)) := by
  apply StableGraphCommutants.compact_family_preserves_graph Plane ℝ isCompact_Icc
    (data alpha).capture (data alpha).radius_pos (data alpha).constant_pos
    ((abs_nonneg stableMultiplier).trans decayRate_bounds.1.le) decayRate_bounds.2
    (fun u hu => ((data alpha).decay u hu).1)
  · exact (coordinates_continuous alpha).comp (coverFlow.continuous continuous_snd
      ((physical_continuous alpha).comp continuous_fst))
  · intro t _
    exact flowMap_zero alpha t
  · intro t _
    exact flowMap_commutes alpha t

theorem chartNormal_field (alpha : Bool) :
    ∀ᶠ u in 𝓝 (0 : Plane), chartNormal alpha u (field (chart alpha u)) = 0 := by
  filter_upwards [uniform_graph_invariant alpha,(data alpha).analytic.eventually_analyticAt]
    with u hi hu
  let v := (basis alpha).symm (field (chart alpha u))
  have hz : HasDerivAt (fun t => flowMap alpha t (u,(data alpha).graph u)) v 0 := by
    have h := (basis alpha).symm.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt 0
      ((coverFlow_hasDerivAt (chart alpha u) 0).sub_const (equilibrium alpha))
    convert! h using 1 <;>
      simp only [flowMap,coordinates,chart,Flow.map_zero_apply,Function.comp_def,v] <;> rfl
  have hz0 : flowMap alpha 0 (u,(data alpha).graph u) = (u,(data alpha).graph u) := by
    simp only [flowMap,Flow.map_zero_apply,coordinates_physical]
  have hfst := (ContinuousLinearMap.fst ℝ Plane ℝ).hasFDerivAt.comp_hasDerivAt 0 hz
  have hsnd := (ContinuousLinearMap.snd ℝ Plane ℝ).hasFDerivAt.comp_hasDerivAt 0 hz
  have hp : HasFDerivAt (data alpha).graph (graphDerivative alpha u)
      (flowMap alpha 0 (u,(data alpha).graph u)).1 := by
    rw [hz0]
    exact hu.differentiableAt.hasFDerivAt
  have hg := hp.comp_hasDerivAt 0 hfst
  have he : (fun t => (flowMap alpha t (u,(data alpha).graph u)).2) =ᶠ[𝓝 0]
      (fun t => (data alpha).graph ((flowMap alpha t (u,(data alpha).graph u)).1)) := by
    filter_upwards [Icc_mem_nhds (by norm_num : (-1 : ℝ) < 0) (by norm_num : (0 : ℝ) < 1)]
      with t ht
    exact congrArg Prod.snd (hi t ht)
  have h := hsnd.unique (hg.congr_of_eventuallyEq he)
  change v.2 - graphDerivative alpha u v.1 = 0
  exact sub_eq_zero.mpr h

end ABCFlow.BankAChartField
