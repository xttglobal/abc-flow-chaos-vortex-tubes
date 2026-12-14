/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAFlowInvariance
import ABCFlow.GraphTangentTransport
import ABCFlow.AdjointFlowNormals

/-! Tangents and adjoint normals of the actual canonical physical charts and
their images under the original ABC flow. -/
set_option autoImplicit false
noncomputable section
open Filter
open scoped Topology
namespace ABCFlow.BankAChartNormals
open BankASaddleTimeMaps BankAInvariantManifolds

def graphDerivative (alpha : Bool) (u : Plane) : Plane →L[ℝ] ℝ :=
  fderiv ℝ (data alpha).graph u

def chartTangent (alpha : Bool) (u : Plane) : Plane →L[ℝ] Space :=
  (basis alpha).toContinuousLinearMap.comp
    (GraphTangentTransport.tangent (graphDerivative alpha u))

def chartNormal (alpha : Bool) (u : Plane) : Space →L[ℝ] ℝ :=
  (GraphTangentTransport.normal (graphDerivative alpha u)).comp
    (basis alpha).symm.toContinuousLinearMap

theorem chart_hasFDerivAt (alpha : Bool) {u : Plane}
    (hu : DifferentiableAt ℝ (data alpha).graph u) :
    HasFDerivAt (chart alpha) (chartTangent alpha u) u :=
  ((basis alpha).toContinuousLinearMap.hasFDerivAt.comp u
    (GraphTangentTransport.hasFDerivAt_graph hu.hasFDerivAt)).const_add (equilibrium alpha)

theorem chartTangent_injective (alpha : Bool) (u : Plane) :
    Function.Injective (chartTangent alpha u) :=
  (basis alpha).injective.comp (GraphTangentTransport.tangent_injective _)

theorem chartNormal_ne_zero (alpha : Bool) (u : Plane) : chartNormal alpha u ≠ 0 := by
  intro h
  have hv := congrArg (fun L : Space →L[ℝ] ℝ => L (basis alpha (0,1))) h
  change GraphTangentTransport.normal (graphDerivative alpha u)
    ((basis alpha).symm (basis alpha (0,1))) = 0 at hv
  rw [ContinuousLinearEquiv.symm_apply_apply] at hv
  norm_num only [GraphTangentTransport.normal_apply,map_zero,sub_zero] at hv

theorem chart_range_eq_kernel (alpha : Bool) (u : Plane) :
    LinearMap.range (chartTangent alpha u).toLinearMap =
      LinearMap.ker (chartNormal alpha u).toLinearMap := by
  ext v
  constructor
  · rintro ⟨w,rfl⟩
    change GraphTangentTransport.normal (graphDerivative alpha u)
      ((basis alpha).symm (basis alpha
        (GraphTangentTransport.tangent (graphDerivative alpha u) w))) = 0
    rw [ContinuousLinearEquiv.symm_apply_apply]
    exact sub_self _
  · intro hv
    change ((basis alpha).symm v).2 - graphDerivative alpha u ((basis alpha).symm v).1 = 0 at hv
    refine ⟨((basis alpha).symm v).1,?_⟩
    have he : GraphTangentTransport.tangent (graphDerivative alpha u)
        ((basis alpha).symm v).1 = (basis alpha).symm v :=
      Prod.ext rfl (sub_eq_zero.mp hv).symm
    change basis alpha (GraphTangentTransport.tangent (graphDerivative alpha u)
      ((basis alpha).symm v).1) = v
    rw [he,ContinuousLinearEquiv.apply_symm_apply]

def flowedChart (alpha : Bool) (t : ℝ) (u : Plane) : Space := coverFlow t (chart alpha u)

def flowedTangent (alpha : Bool) (t : ℝ) (u : Plane) : Plane →L[ℝ] Space :=
  (flowDerivative t (chart alpha u)).comp (chartTangent alpha u)

def flowedNormal (alpha : Bool) (t : ℝ) (u : Plane) : Space →L[ℝ] ℝ :=
  AdjointFlowNormals.transport t (chart alpha u) (chartNormal alpha u)

theorem flowedChart_hasFDerivAt (alpha : Bool) (t : ℝ) {u : Plane}
    (hu : DifferentiableAt ℝ (data alpha).graph u) :
    HasFDerivAt (flowedChart alpha t) (flowedTangent alpha t u) u :=
  (coverFlow_differentiable t (chart alpha u)).hasFDerivAt.comp u
    (chart_hasFDerivAt alpha hu)

theorem flowed_range_eq_kernel (alpha : Bool) (t : ℝ) (u : Plane) :
    LinearMap.range (flowedTangent alpha t u).toLinearMap =
      LinearMap.ker (flowedNormal alpha t u).toLinearMap := by
  rw [flowedNormal,AdjointFlowNormals.transported_kernel,← chart_range_eq_kernel]
  exact LinearMap.range_comp _ _

theorem flowedNormal_ne_zero (alpha : Bool) (t : ℝ) (u : Plane) :
    flowedNormal alpha t u ≠ 0 :=
  AdjointFlowNormals.transport_ne_zero t (chart alpha u) (chartNormal_ne_zero alpha u)

theorem flowedNormal_ode (alpha : Bool) (u : Plane) (t : ℝ) :
    HasDerivAt (fun s => AdjointFlowNormals.row (flowedNormal alpha s u))
      (BankA.normalField (flowedChart alpha t u)
        (AdjointFlowNormals.row (flowedNormal alpha t u))) t :=
  AdjointFlowNormals.actual_normal_ode (chart alpha u) (chartNormal alpha u) t

theorem flowedNormal_plane (alpha : Bool) (t : ℝ) (u : Plane) :
    LinearMap.range (flowedTangent alpha t u).toLinearMap =
      BankA.normalPlane (AdjointFlowNormals.row (flowedNormal alpha t u)) := by
  rw [flowed_range_eq_kernel]
  ext v
  change flowedNormal alpha t u v = 0 ↔
    BankA.normalPair (AdjointFlowNormals.row (flowedNormal alpha t u)) v = 0
  rw [AdjointFlowNormals.row_pairing]

end ABCFlow.BankAChartNormals
