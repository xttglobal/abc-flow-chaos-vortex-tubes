/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankASymmetryTransfer

/-! All twelve literal short heteroclinic arcs, with actual analytic saddle
manifold charts, their actual derivative ranges and Euclidean sine bound. -/
set_option autoImplicit false
noncomputable section
open Set Filter
open scoped Topology
namespace ABCFlow.BankAAllShortTransversality
open BankA BankASaddleTimeMaps BankAInvariantManifolds BankAChartNormals
open BankASymmetryTransfer BankATransportedCones

theorem transportedChart_basin (j : Fin 12) (alpha : Bool) (t : ℝ) {u : Plane}
    (hu : ‖u‖ < (data alpha).radius) :
    Tendsto (fun s => coverFlow s (transportedChart j alpha t u)) (basinFilter alpha)
      (𝓝 (lift j (equilibrium alpha))) :=
  (lift_basin_iff j alpha _).mpr
    (BankABasinSaturation.basin_flow_invariant alpha (chart_flow_converges alpha hu) t)

theorem all_short_actual_transverse_charts (j : Fin 12) (b : ℝ) :
    ∃ a c : ℝ, ∃ u v : Plane,
      a ≤ b ∧ b ≤ c ∧ ‖u‖ < (data false).radius ∧ ‖v‖ < (data true).radius ∧
      AnalyticAt ℝ (transportedChart j false (b-a)) u ∧
      AnalyticAt ℝ (transportedChart j true (b-c)) v ∧
      transportedChart j false (b-a) u = line j (parameter (-1) b) ∧
      transportedChart j true (b-c) v = line j (parameter (-1) b) ∧
      LinearMap.range (fderiv ℝ (transportedChart j false (b-a)) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (transportedChart j true (b-c)) v).toLinearMap = ⊤ := by
  obtain ⟨a,c,u,v,hab,hbc,hu,hv,hau,hav,heu,hev,hsup⟩ :=
    BankAShortTransversality.short_actual_transverse_charts b
  refine ⟨a,c,u,v,hab,hbc,hu,hv,
    transportedChart_analyticAt j false (b-a) hau,
    transportedChart_analyticAt j true (b-c) hav,?_,?_,?_⟩
  · dsimp only [transportedChart]
    rw [heu]
    exact lift_arc j _
  · dsimp only [transportedChart]
    rw [hev]
    exact lift_arc j _
  · rw [transportedChart_derivative j false (b-a) hau.differentiableAt,
      transportedChart_derivative j true (b-c) hav.differentiableAt]
    change LinearMap.range ((linearWord (words j)).toLinearMap.comp
        (fderiv ℝ (flowedChart false (b-a)) u).toLinearMap) ⊔
      LinearMap.range ((linearWord (words j)).toLinearMap.comp
        (fderiv ℝ (flowedChart true (b-c)) v).toLinearMap) = ⊤
    rw [LinearMap.range_comp,LinearMap.range_comp,← Submodule.map_sup,hsup,Submodule.map_top]
    exact LinearMap.range_eq_top.mpr (linearWord_surjective _)

def transportedNormal (j : Fin 12) (p : ℝ) : Space :=
  linearWord (words j) (polarNormal p)

theorem transported_angle (j : Fin 12) (p q : ℝ) :
    InnerProductGeometry.angle (WithLp.toLp 2 (transportedNormal j p))
      (WithLp.toLp 2 (transportedNormal j q)) =
    InnerProductGeometry.angle (BankAEuclideanAngle.euclideanNormal p)
      (BankAEuclideanAngle.euclideanNormal q) :=
  (euclideanIsometry (words j)).angle_map
    (BankAEuclideanAngle.euclideanNormal p) (BankAEuclideanAngle.euclideanNormal q)

theorem all_short_actual_angle_charts (j : Fin 12) (b : ℝ) :
    ∃ a c : ℝ, ∃ u v : Plane, ∃ p q : ℝ,
      ‖u‖ < (data false).radius ∧ ‖v‖ < (data true).radius ∧
      AnalyticAt ℝ (transportedChart j false (b-a)) u ∧
      AnalyticAt ℝ (transportedChart j true (b-c)) v ∧
      transportedChart j false (b-a) u = line j (parameter (-1) b) ∧
      transportedChart j true (b-c) v = line j (parameter (-1) b) ∧
      LinearMap.range (fderiv ℝ (transportedChart j false (b-a)) u).toLinearMap =
        normalPlane (transportedNormal j p) ∧
      LinearMap.range (fderiv ℝ (transportedChart j true (b-c)) v).toLinearMap =
        normalPlane (transportedNormal j q) ∧
      Real.sqrt 2/4 ≤ Real.sin (InnerProductGeometry.angle
        (WithLp.toLp 2 (transportedNormal j p)) (WithLp.toLp 2 (transportedNormal j q))) := by
  obtain ⟨a,c,u,v,p,q,hu,hv,hau,hav,heu,hev,hpu,hpv,hangle⟩ :=
    BankAEuclideanAngle.short_actual_angle_charts b
  refine ⟨a,c,u,v,p,q,hu,hv,
    transportedChart_analyticAt j false (b-a) hau,
    transportedChart_analyticAt j true (b-c) hav,?_,?_,?_,?_,?_⟩
  · dsimp only [transportedChart]
    rw [heu]
    exact lift_arc j _
  · dsimp only [transportedChart]
    rw [hev]
    exact lift_arc j _
  · rw [transportedChart_derivative j false (b-a) hau.differentiableAt]
    change LinearMap.range ((linearWord (words j)).toLinearMap.comp
      (fderiv ℝ (flowedChart false (b-a)) u).toLinearMap) = _
    rw [LinearMap.range_comp,hpu,map_normalPlane]
    rfl
  · rw [transportedChart_derivative j true (b-c) hav.differentiableAt]
    change LinearMap.range ((linearWord (words j)).toLinearMap.comp
      (fderiv ℝ (flowedChart true (b-c)) v).toLinearMap) = _
    rw [LinearMap.range_comp,hpv,map_normalPlane]
    rfl
  · rwa [transported_angle]

end ABCFlow.BankAAllShortTransversality
