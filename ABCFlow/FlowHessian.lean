/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SmoothSpatialFlow
import ABCFlow.VariationalODE
import Mathlib.Analysis.Calculus.FDeriv.Symmetric

/-!
# The actual second spatial derivative and its composition law
-/

set_option autoImplicit false

namespace ABCFlow

open scoped ContDiff

theorem flowDerivative_contDiff_spatial (t : ℝ) (r : ℕ∞) :
    ContDiff ℝ r (flowDerivative t) := by
  exact (coverFlow_contDiff_spatial t (r + 1)).fderiv_right (by simp)

noncomputable def flowHessian (t : ℝ) (x u : Space) : Space →L[ℝ] Space :=
  fderiv ℝ (flowDerivative t) x u

@[simp] theorem flowHessian_zero (x u : Space) : flowHessian 0 x u = 0 := by
  have he : flowDerivative 0 = fun _ : Space => ContinuousLinearMap.id ℝ Space :=
    funext flowDerivative_zero
  simp [flowHessian, he]

theorem flowHessian_symmetric (t : ℝ) (x u v : Space) :
    flowHessian t x u v = flowHessian t x v u :=
  ((coverFlow_contDiff_spatial t 2).contDiffAt.isSymmSndFDerivAt (by simp)).eq u v

theorem flowHessian_eq_iteratedFDeriv (t : ℝ) (x u v : Space) :
    flowHessian t x u v = iteratedFDeriv ℝ 2 (coverFlow t) x ![u, v] := by
  rw [iteratedFDeriv_two_apply]
  rfl

theorem flowHessian_coordinate (t : ℝ) (x u v : Space) (i : Fin 3) :
    flowHessian t x u v i = iteratedFDeriv ℝ 2 (fun y => coverFlow t y i) x ![u, v] := by
  rw [flowHessian_eq_iteratedFDeriv]
  have he := (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).iteratedFDeriv_comp_left
    (coverFlow_contDiff_spatial t 2).contDiffAt (x := x) (i := 2) le_rfl
  simpa only [Function.comp_apply, ContinuousLinearMap.proj_apply] using!
    (congrArg (fun M => M ![u, v]) he).symm

theorem jacobian_contDiff (r : ℕ∞) : ContDiff ℝ r jacobian := by
  have he : fderiv ℝ field = jacobian := funext field_fderiv
  rw [← he]
  exact (field_contDiff (r + 1)).fderiv_right (m := r) le_rfl

theorem jacobian_fderiv_apply (x u v : Space) :
    fderiv ℝ jacobian x u v = hessian x u v := by
  have hj := ((jacobian_contDiff 1).differentiable (by simp) x).hasFDerivAt.clm_apply
    (hasFDerivAt_const v x)
  have he := congrArg (fun M => M u) (hj.unique (jacobian_apply_hasFDerivAt x v))
  simpa only [ContinuousLinearMap.comp_zero, zero_add, ContinuousLinearMap.flip_apply,
    hessian_symmetric x v u] using he

/-- The second derivative composition law keeps both the transported
old curvature and the new local curvature term. -/
theorem flowHessian_add (s t : ℝ) (x u v : Space) :
    flowHessian (s + t) x u v =
      flowHessian s (coverFlow t x) (flowDerivative t x u) (flowDerivative t x v) +
        flowDerivative s (coverFlow t x) (flowHessian t x u v) := by
  have hs := (flowDerivative_contDiff_spatial s 1).differentiable (by simp)
  have ht := (flowDerivative_contDiff_spatial t 1).differentiable (by simp)
  have hd := ((hs (coverFlow t x)).hasFDerivAt.comp x (coverFlow_differentiable t x).hasFDerivAt).clm_comp
    (ht x).hasFDerivAt
  have he : flowDerivative (s + t) =
      fun y => (flowDerivative s (coverFlow t y)).comp (flowDerivative t y) :=
    funext fun y => flowDerivative_add s t y
  unfold flowHessian
  rw [he]
  change (fderiv ℝ (fun y => (flowDerivative s ∘ coverFlow t) y |>.comp (flowDerivative t y)) x) u v = _
  rw [hd.fderiv]
  simp [flowDerivative, add_comm]

end ABCFlow
