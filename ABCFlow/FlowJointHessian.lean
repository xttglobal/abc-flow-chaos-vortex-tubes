/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FlowJointDerivative

/-! The actual mixed derivative of the flow Hessian, from symmetry of the
second derivative of the first variation. All times and coordinates are physical. -/

set_option autoImplicit false
noncomputable section
namespace ABCFlow
open scoped ContDiff

section Calculus
variable {E V : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup V] [NormedSpace ℝ V]

theorem fderiv_eval_const {f : E → V} {x : E}
    (hf : DifferentiableAt ℝ (fderiv ℝ f) x) (u v : E) :
    fderiv ℝ (fun y => fderiv ℝ f y v) x u = fderiv ℝ (fderiv ℝ f) x u v := by
  rw [(hf.hasFDerivAt.clm_apply (hasFDerivAt_const v x)).fderiv]
  simp

theorem fderiv_eval_const_symmetric {f : E → V} (hf : ContDiff ℝ 2 f)
    (x u v : E) :
    fderiv ℝ (fun y => fderiv ℝ f y v) x u =
      fderiv ℝ (fun y => fderiv ℝ f y u) x v := by
  have hd := (hf.fderiv_right (m := 1) (by norm_num)).differentiable (by simp) x
  rw [fderiv_eval_const hd, fderiv_eval_const hd]
  exact (hf.contDiffAt.isSymmSndFDerivAt (by simp)).eq u v

theorem fderiv_prod_space {G : ℝ × E → V} {t : ℝ} {x : E}
    (hG : DifferentiableAt ℝ G (t,x)) (u : E) :
    fderiv ℝ G (t,x) (0,u) = fderiv ℝ (fun y => G (t,y)) x u := by
  have hd := hG.hasFDerivAt.comp x (hasFDerivAt_prodMk_right t x)
  change HasFDerivAt (fun y => G (t,y)) _ x at hd
  rw [hd.fderiv]
  rfl

theorem fderiv_prod_split {G : ℝ × E → V} (t : ℝ) (x : E) (a : ℝ) (u : E) :
    fderiv ℝ G (t,x) (a,u) =
      a • fderiv ℝ G (t,x) (1,0) + fderiv ℝ G (t,x) (0,u) := by
  have he : (a,u) = a • (1,0) + (0,u) := by ext <;> simp
  rw [he, map_add, map_smul]

end Calculus

theorem flowDerivative_apply_contDiff_joint (v : Space) (r : ℕ∞) :
    ContDiff ℝ r (fun p : ℝ × Space => flowDerivative p.1 p.2 v) :=
  (flowDerivative_contDiff_joint r).clm_apply contDiff_const

theorem flowHessian_apply_contDiff_joint (v w : Space) (r : ℕ∞) :
    ContDiff ℝ r (fun p : ℝ × Space => flowHessian p.1 p.2 v w) :=
  ((flowHessianBundle_contDiff_joint r).clm_apply contDiff_const).clm_apply contDiff_const

/-- Time differentiation of H follows by exchanging two derivatives of Jw;
the right side is evaluated at the evolved point and includes both terms. -/
theorem flowHessian_joint_time_fderiv (t : ℝ) (x v w : Space) :
    fderiv ℝ (fun p : ℝ × Space => flowHessian p.1 p.2 v w) (t,x) (1,0) =
      hessian (coverFlow t x) (flowDerivative t x v) (flowDerivative t x w) +
      jacobian (coverFlow t x) (flowHessian t x v w) := by
  let G : ℝ × Space → Space := fun p => flowDerivative p.1 p.2 w
  have hspace : (fun p : ℝ × Space => fderiv ℝ G p (0,v)) =
      (fun p : ℝ × Space => flowHessian p.1 p.2 v w) := by
    funext p
    simpa [G] using flowDerivative_apply_joint_fderiv p.1 p.2 0 v w
  have htime : (fun p : ℝ × Space => fderiv ℝ G p (1,0)) =
      (fun p : ℝ × Space => jacobian (coverFlow p.1 p.2) (flowDerivative p.1 p.2 w)) := by
    funext p
    simpa [G, flowHessian] using flowDerivative_apply_joint_fderiv p.1 p.2 1 0 w
  rw [← hspace, fderiv_eval_const_symmetric (flowDerivative_apply_contDiff_joint w 2), htime]
  have hd : DifferentiableAt ℝ
      (fun p : ℝ × Space => jacobian (coverFlow p.1 p.2) (flowDerivative p.1 p.2 w)) (t,x) :=
    (((jacobian_contDiff 1).comp (coverFlow_contDiff_joint 1)).clm_apply
      (flowDerivative_apply_contDiff_joint w 1)).differentiable (by simp) (t,x)
  rw [fderiv_prod_space hd]
  have hJ := ((jacobian_contDiff 1).differentiable (by simp) (coverFlow t x)).hasFDerivAt.comp x
    (coverFlow_differentiable t x).hasFDerivAt
  have hV := ((flowDerivative_contDiff_spatial t 1).differentiable (by simp) x).hasFDerivAt.clm_apply
    (hasFDerivAt_const w x)
  have hP := hJ.clm_apply hV
  change HasFDerivAt (fun y => jacobian (coverFlow t y) (flowDerivative t y w)) _ x at hP
  rw [hP.fderiv]
  simp only [add_apply, ContinuousLinearMap.comp_apply, ContinuousLinearMap.flip_apply,
    zero_apply, map_zero, zero_add, jacobian_fderiv_apply]
  change jacobian (coverFlow t x) (flowHessian t x v w) +
    hessian (coverFlow t x) (flowDerivative t x v) (flowDerivative t x w) = _
  exact add_comm _ _

theorem flowHessian_apply_joint_fderiv (t : ℝ) (x : Space) (a : ℝ) (u v w : Space) :
    fderiv ℝ (fun p : ℝ × Space => flowHessian p.1 p.2 v w) (t,x) (a,u) =
      a • (hessian (coverFlow t x) (flowDerivative t x v) (flowDerivative t x w) +
        jacobian (coverFlow t x) (flowHessian t x v w)) + flowThirdDerivative t x u v w := by
  rw [fderiv_prod_split, flowHessian_joint_time_fderiv,
    fderiv_prod_space ((flowHessian_apply_contDiff_joint v w 1).differentiable (by simp) (t,x)),
    flowHessian_fderiv_apply]

theorem flowHessian_apply_joint_fderiv_zero (x : Space) (a : ℝ) (u v w : Space) :
    fderiv ℝ (fun p : ℝ × Space => flowHessian p.1 p.2 v w) (0,x) (a,u) =
      a • hessian x v w := by
  rw [flowHessian_apply_joint_fderiv]
  simp

end ABCFlow

