/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FlowHessian

/-! The actual third spatial derivative and its full composition law.
The three mixed Hessian contributions are retained with ordered directions. -/

set_option autoImplicit false
noncomputable section

namespace ABCFlow

def flowThirdDerivative (t : ℝ) (x u v : Space) : Space →L[ℝ] Space :=
  fderiv ℝ (fun y => fderiv ℝ (flowDerivative t) y) x u v

theorem flowHessianBundle_contDiff (t : ℝ) (r : ℕ∞) :
    ContDiff ℝ r (fun x => fderiv ℝ (flowDerivative t) x) := by
  exact (flowDerivative_contDiff_spatial t (r+1)).fderiv_right (by simp)

@[simp] theorem flowThirdDerivative_zero (x u v : Space) : flowThirdDerivative 0 x u v = 0 := by
  have he : flowDerivative 0 = fun _ : Space => ContinuousLinearMap.id ℝ Space :=
    funext flowDerivative_zero
  simp [flowThirdDerivative, he]

theorem flowThirdDerivative_eq_iteratedFDeriv (t : ℝ) (x u v w : Space) :
    flowThirdDerivative t x u v w = iteratedFDeriv ℝ 3 (coverFlow t) x ![u,v,w] := by
  rw [iteratedFDeriv_succ_apply_right, iteratedFDeriv_two_apply]
  rfl

theorem flowThirdDerivative_coordinate (t : ℝ) (x u v w : Space) (i : Fin 3) :
    flowThirdDerivative t x u v w i =
      iteratedFDeriv ℝ 3 (fun y => coverFlow t y i) x ![u,v,w] := by
  rw [flowThirdDerivative_eq_iteratedFDeriv]
  have he := (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).iteratedFDeriv_comp_left
    (coverFlow_contDiff_spatial t 3).contDiffAt (x := x) (i := 3) le_rfl
  simpa only [Function.comp_apply, ContinuousLinearMap.proj_apply] using!
    (congrArg (fun M => M ![u,v,w]) he).symm

theorem flowHessian_fderiv_apply (t : ℝ) (x u v w : Space) :
    fderiv ℝ (fun y => flowHessian t y v w) x u = flowThirdDerivative t x u v w := by
  have hd := ((((flowHessianBundle_contDiff t 1).differentiable (by simp) x).hasFDerivAt.clm_apply
    (hasFDerivAt_const v x)).clm_apply (hasFDerivAt_const w x))
  change fderiv ℝ (fun y => fderiv ℝ (flowDerivative t) y v w) x u = _
  rw [hd.fderiv]
  simp [flowThirdDerivative]

/-- The cubic chain rule for the actual flow, at arbitrary physical times.
This identity transports all lower derivative contributions; it is not a
recurrence for a homogeneous cubic term alone. -/
theorem flowThirdDerivative_add (s t : ℝ) (x u v w : Space) :
    flowThirdDerivative (s+t) x u v w =
      flowThirdDerivative s (coverFlow t x)
        (flowDerivative t x u) (flowDerivative t x v) (flowDerivative t x w) +
      flowHessian s (coverFlow t x) (flowHessian t x u v) (flowDerivative t x w) +
      flowHessian s (coverFlow t x) (flowDerivative t x v) (flowHessian t x u w) +
      flowHessian s (coverFlow t x) (flowDerivative t x u) (flowHessian t x v w) +
      flowDerivative s (coverFlow t x) (flowThirdDerivative t x u v w) := by
  have hflow := (coverFlow_differentiable t x).hasFDerivAt
  have hJs := ((flowDerivative_contDiff_spatial s 1).differentiable (by simp)
    (coverFlow t x)).hasFDerivAt.comp x hflow
  have hJt := ((flowDerivative_contDiff_spatial t 1).differentiable (by simp) x).hasFDerivAt
  have hHs := ((flowHessianBundle_contDiff s 1).differentiable (by simp)
    (coverFlow t x)).hasFDerivAt.comp x hflow
  have hHt := ((flowHessianBundle_contDiff t 1).differentiable (by simp) x).hasFDerivAt
  have hJv := hJt.clm_apply (hasFDerivAt_const v x)
  have hJw := hJt.clm_apply (hasFDerivAt_const w x)
  have hHvw := (hHt.clm_apply (hasFDerivAt_const v x)).clm_apply (hasFDerivAt_const w x)
  have hfirst := (hHs.clm_apply hJv).clm_apply hJw
  have hsecond := hJs.clm_apply hHvw
  have he : (fun y => flowHessian (s+t) y v w) =
      fun y => flowHessian s (coverFlow t y) (flowDerivative t y v) (flowDerivative t y w) +
        flowDerivative s (coverFlow t y) (flowHessian t y v w) :=
    funext fun y => flowHessian_add s t y v w
  have hsum := hfirst.add hsecond
  change HasFDerivAt
    (fun y => flowHessian s (coverFlow t y) (flowDerivative t y v) (flowDerivative t y w) +
      flowDerivative s (coverFlow t y) (flowHessian t y v w)) _ x at hsum
  rw [← flowHessian_fderiv_apply, he, hsum.fderiv]
  simp only [flowThirdDerivative, flowHessian, Function.comp_apply, flowDerivative,
    add_apply, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.flip_apply, zero_apply, map_zero, zero_add]
  abel

end ABCFlow

