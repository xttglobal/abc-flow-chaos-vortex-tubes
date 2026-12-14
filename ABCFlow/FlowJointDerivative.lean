/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JointAnalyticFlow
import ABCFlow.FlowThirdDerivative
import ABCFlow.JointFlow

/-! Joint smoothness and the actual derivative of the first variation.
Time and space here are physical. The identities hold for all real times;
they use the existing flow and variational ODE, without new integration. -/

set_option autoImplicit false
noncomputable section
namespace ABCFlow
open Filter
open scoped Topology ContDiff

theorem coverFlow_contDiff_joint (r : ℕ∞) :
    ContDiff ℝ r (fun p : ℝ × Space => coverFlow p.1 p.2) := by
  rw [contDiff_iff_contDiffAt]
  intro p
  exact (coverFlow_analyticAt_joint p.1 p.2).contDiffAt

theorem flowDerivative_contDiff_joint (r : ℕ∞) :
    ContDiff ℝ r (fun p : ℝ × Space => flowDerivative p.1 p.2) := by
  have hc : ContDiff ℝ (r+1) (Function.uncurry (fun p : ℝ × Space => coverFlow p.1)) :=
    (coverFlow_contDiff_joint (r+1)).comp ((contDiff_fst.fst).prodMk contDiff_snd)
  exact hc.fderiv (n := r) contDiff_snd (by simp)

theorem flowHessianBundle_contDiff_joint (r : ℕ∞) :
    ContDiff ℝ r (fun p : ℝ × Space => fderiv ℝ (flowDerivative p.1) p.2) := by
  have hc : ContDiff ℝ (r+1) (Function.uncurry (fun p : ℝ × Space => flowDerivative p.1)) :=
    (flowDerivative_contDiff_joint (r+1)).comp ((contDiff_fst.fst).prodMk contDiff_snd)
  exact hc.fderiv (n := r) contDiff_snd (by simp)

theorem flowDerivative_hasStrictFDerivAt_joint (p : ℝ × Space) :
    HasStrictFDerivAt (fun q : ℝ × Space => flowDerivative q.1 q.2)
      ((ContinuousLinearMap.toSpanSingleton ℝ
        ((jacobian (coverFlow p.1 p.2)).comp (flowDerivative p.1 p.2))).coprod
        (fderiv ℝ (flowDerivative p.1) p.2)) p := by
  apply hasStrictFDerivAt_uncurry_coprod
    (f := fun t x => flowDerivative t x)
    (f₁ := fun t x => ContinuousLinearMap.toSpanSingleton ℝ
      ((jacobian (coverFlow t x)).comp (flowDerivative t x)))
    (f₂ := fun t x => fderiv ℝ (flowDerivative t) x)
    (Eventually.of_forall fun q => (flowDerivative_hasDerivAt q.2 q.1).hasFDerivAt)
    (Eventually.of_forall fun q =>
      ((flowDerivative_contDiff_spatial q.1 1).differentiable (by simp) q.2).hasFDerivAt)
    ?_ (flowHessianBundle_contDiff_joint 0).continuous.continuousAt
  have hj : Continuous (fun q : ℝ × Space =>
      (jacobian (coverFlow q.1 q.2)).comp (flowDerivative q.1 q.2)) :=
    ((jacobian_contDiff 0).continuous.comp (coverFlow_contDiff_joint 0).continuous).clm_comp
      (flowDerivative_contDiff_joint 0).continuous
  exact ((ContinuousLinearMap.toSpanSingletonCLE :
    (Space →L[ℝ] Space) ≃L[ℝ] (ℝ →L[ℝ] (Space →L[ℝ] Space))).continuous.comp hj).continuousAt

theorem flowDerivative_joint_fderiv_apply (t : ℝ) (x : Space) (a : ℝ) (u v : Space) :
    fderiv ℝ (fun p : ℝ × Space => flowDerivative p.1 p.2) (t,x) (a,u) v =
      a • jacobian (coverFlow t x) (flowDerivative t x v) + flowHessian t x u v := by
  rw [(flowDerivative_hasStrictFDerivAt_joint (t,x)).hasFDerivAt.fderiv]
  simp only [ContinuousLinearMap.coprod_apply, ContinuousLinearMap.toSpanSingleton_apply,
    ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.comp_apply, flowHessian]

theorem flowDerivative_apply_joint_fderiv (t : ℝ) (x : Space) (a : ℝ) (u v : Space) :
    fderiv ℝ (fun p : ℝ × Space => flowDerivative p.1 p.2 v) (t,x) (a,u) =
      a • jacobian (coverFlow t x) (flowDerivative t x v) + flowHessian t x u v := by
  have h := ((flowDerivative_hasStrictFDerivAt_joint (t,x)).hasFDerivAt.clm_apply
    (hasFDerivAt_const v (t,x)))
  rw [h.fderiv]
  simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.flip_apply, ContinuousLinearMap.coprod_apply,
    ContinuousLinearMap.toSpanSingleton_apply, ContinuousLinearMap.smul_apply,
    zero_apply, map_zero, zero_add, flowHessian]

end ABCFlow

