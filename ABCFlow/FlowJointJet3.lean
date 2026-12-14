/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FlowJointHessian

/-! Actual joint physical-flow derivatives through order three at time zero.
The second derivative is identified globally before it is differentiated. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
open scoped ContDiff

theorem coverFlow_joint_fderiv_apply (t : ℝ) (x : Space) (a : ℝ) (u : Space) :
    fderiv ℝ (fun p : ℝ × Space => coverFlow p.1 p.2) (t,x) (a,u) =
      a • field (coverFlow t x) + flowDerivative t x u := by
  rw [(coverFlow_hasStrictFDerivAt_joint (t,x)).hasFDerivAt.fderiv]
  rfl

theorem coverFlow_joint_second (t : ℝ) (x : Space) (a b : ℝ) (u v : Space) :
    iteratedFDeriv ℝ 2 (fun p : ℝ × Space => coverFlow p.1 p.2) (t,x) ![(a,u),(b,v)] =
      flowHessian t x u v + a • jacobian (coverFlow t x) (flowDerivative t x v) +
      b • jacobian (coverFlow t x) (flowDerivative t x u) +
      (a*b) • jacobian (coverFlow t x) (field (coverFlow t x)) := by
  let F : ℝ × Space → Space := fun p => coverFlow p.1 p.2
  have hF := (coverFlow_contDiff_joint 1).differentiable (by simp) (t,x)
  have hf := (field_hasFDerivAt (F (t,x))).comp (t,x) hF.hasFDerivAt
  have hJ := ((flowDerivative_apply_contDiff_joint v 1).differentiable (by simp) (t,x)).hasFDerivAt
  have he : (fun p => fderiv ℝ F p (b,v)) =
      (fun p : ℝ × Space => b • field (F p) + flowDerivative p.1 p.2 v) := by
    funext p
    exact coverFlow_joint_fderiv_apply p.1 p.2 b v
  rw [iteratedFDeriv_two_apply]
  change fderiv ℝ (fderiv ℝ F) (t,x) (a,u) (b,v) = _
  rw [← fderiv_eval_const ((coverFlow_contDiff_joint 2).fderiv_right (m := 1)
    (by norm_num) |>.differentiable (by simp) (t,x)), he]
  have hs := (hf.const_smul b).add hJ
  change HasFDerivAt (fun p : ℝ × Space => b • field (F p) + flowDerivative p.1 p.2 v) _ (t,x) at hs
  rw [hs.fderiv]
  simp only [add_apply, smul_apply, ContinuousLinearMap.comp_apply,
    coverFlow_joint_fderiv_apply, flowDerivative_apply_joint_fderiv, map_add, map_smul]
  change b • (a • jacobian (coverFlow t x) (field (coverFlow t x)) +
      jacobian (coverFlow t x) (flowDerivative t x u)) +
      (a • jacobian (coverFlow t x) (flowDerivative t x v) + flowHessian t x u v) = _
  simp only [smul_add, smul_smul, mul_comm b a]
  abel

theorem coverFlow_joint_second_zero (x : Space) (a b : ℝ) (u v : Space) :
    iteratedFDeriv ℝ 2 (fun p : ℝ × Space => coverFlow p.1 p.2) (0,x) ![(a,u),(b,v)] =
      a • jacobian x v + b • jacobian x u + (a*b) • jacobian x (field x) := by
  rw [coverFlow_joint_second]
  simp

theorem jacobian_flow_variation_joint_fderiv_zero (x : Space) (c : ℝ) (w v : Space) :
    fderiv ℝ (fun p : ℝ × Space =>
      jacobian (coverFlow p.1 p.2) (flowDerivative p.1 p.2 v)) (0,x) (c,w) =
      hessian x (c • field x + w) v + jacobian x (c • jacobian x v) := by
  have hF := (coverFlow_contDiff_joint 1).differentiable (by simp) (0,x)
  have hL := ((jacobian_contDiff 1).differentiable (by simp) (coverFlow 0 x)).hasFDerivAt.comp
    (0,x) hF.hasFDerivAt
  have hJ := ((flowDerivative_apply_contDiff_joint v 1).differentiable (by simp) (0,x)).hasFDerivAt
  have hp := hL.clm_apply hJ
  change HasFDerivAt (fun p : ℝ × Space =>
    jacobian (coverFlow p.1 p.2) (flowDerivative p.1 p.2 v)) _ (0,x) at hp
  rw [hp.fderiv]
  simp only [add_apply, ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply,
    coverFlow_joint_fderiv_apply, flowDerivative_apply_joint_fderiv, jacobian_fderiv_apply]
  simpa using add_comm (jacobian x (c • jacobian x v)) (hessian x (c • field x + w) v)

theorem jacobian_flow_field_joint_fderiv_zero (x : Space) (c : ℝ) (w : Space) :
    fderiv ℝ (fun p : ℝ × Space =>
      jacobian (coverFlow p.1 p.2) (field (coverFlow p.1 p.2))) (0,x) (c,w) =
      hessian x (c • field x + w) (field x) +
      jacobian x (jacobian x (c • field x + w)) := by
  have hF := (coverFlow_contDiff_joint 1).differentiable (by simp) (0,x)
  have hL := ((jacobian_contDiff 1).differentiable (by simp) (coverFlow 0 x)).hasFDerivAt.comp
    (0,x) hF.hasFDerivAt
  have hf := (field_hasFDerivAt (coverFlow 0 x)).comp (0,x) hF.hasFDerivAt
  have hp := hL.clm_apply hf
  change HasFDerivAt (fun p : ℝ × Space =>
    jacobian (coverFlow p.1 p.2) (field (coverFlow p.1 p.2))) _ (0,x) at hp
  rw [hp.fderiv]
  simp only [add_apply, ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply,
    coverFlow_joint_fderiv_apply, jacobian_fderiv_apply]
  simpa using add_comm (jacobian x (jacobian x (c • field x + w)))
    (hessian x (c • field x + w) (field x))

/-- Compact form preserving the exact ordered derivative directions. -/
theorem coverFlow_joint_third_zero (x : Space) (a b c : ℝ) (u v w : Space) :
    iteratedFDeriv ℝ 3 (fun p : ℝ × Space => coverFlow p.1 p.2) (0,x)
      ![(c,w),(a,u),(b,v)] =
      c • hessian x u v +
      a • (hessian x (c • field x + w) v + jacobian x (c • jacobian x v)) +
      b • (hessian x (c • field x + w) u + jacobian x (c • jacobian x u)) +
      (a*b) • (hessian x (c • field x + w) (field x) +
        jacobian x (jacobian x (c • field x + w))) := by
  have hd := (coverFlow_contDiff_joint 3).differentiable_iteratedFDeriv (m := 2) (by norm_num) (0,x)
  rw [hd.iteratedFDeriv_succ_apply_left']
  change fderiv ℝ (fun p : ℝ × Space =>
    iteratedFDeriv ℝ 2 (fun q : ℝ × Space => coverFlow q.1 q.2) p ![(a,u),(b,v)]) (0,x) (c,w) = _
  have he : (fun p : ℝ × Space =>
      iteratedFDeriv ℝ 2 (fun q : ℝ × Space => coverFlow q.1 q.2) p ![(a,u),(b,v)]) =
      (fun p : ℝ × Space => flowHessian p.1 p.2 u v +
        a • jacobian (coverFlow p.1 p.2) (flowDerivative p.1 p.2 v) +
        b • jacobian (coverFlow p.1 p.2) (flowDerivative p.1 p.2 u) +
        (a*b) • jacobian (coverFlow p.1 p.2) (field (coverFlow p.1 p.2))) := by
    funext p
    exact coverFlow_joint_second p.1 p.2 a b u v
  rw [he]
  have hL := (jacobian_contDiff 1).comp (coverFlow_contDiff_joint 1)
  have hV := (hL.clm_apply (flowDerivative_apply_contDiff_joint v 1)).differentiable (by simp) (0,x)
  have hU := (hL.clm_apply (flowDerivative_apply_contDiff_joint u 1)).differentiable (by simp) (0,x)
  have hf := (hL.clm_apply ((field_contDiff 1).comp
    (coverFlow_contDiff_joint 1))).differentiable (by simp) (0,x)
  have hH := (flowHessian_apply_contDiff_joint u v 1).differentiable (by simp) (0,x)
  have hs := ((hH.hasFDerivAt.add (hV.hasFDerivAt.const_smul a)).add
    (hU.hasFDerivAt.const_smul b)).add (hf.hasFDerivAt.const_smul (a*b))
  change HasFDerivAt (fun p : ℝ × Space => flowHessian p.1 p.2 u v +
    a • jacobian (coverFlow p.1 p.2) (flowDerivative p.1 p.2 v) +
    b • jacobian (coverFlow p.1 p.2) (flowDerivative p.1 p.2 u) +
    (a*b) • jacobian (coverFlow p.1 p.2) (field (coverFlow p.1 p.2))) _ (0,x) at hs
  rw [hs.fderiv]
  simp only [Function.comp_apply, add_apply, smul_apply, flowHessian_apply_joint_fderiv_zero,
    jacobian_flow_variation_joint_fderiv_zero, jacobian_flow_field_joint_fderiv_zero]

end ABCFlow

