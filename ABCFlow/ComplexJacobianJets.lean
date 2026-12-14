/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ComplexRealTaylor
import Mathlib.LinearAlgebra.Complex.Determinant

/-! Actual derivatives of the real Jacobian written as its two complex
columns. Only local C2/C3 regularity is used, with both product-rule terms. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.ComplexJacobian
open LocalJet Filter
open scoped Topology

def omega (u v : ℂ) : ℝ := u.re*v.im-u.im*v.re
def jacobian (f : ℂ → ℂ) (x : ℂ) : ℝ := omega (fderiv ℝ f x 1) (fderiv ℝ f x Complex.I)

theorem det_eq_omega (L : ℂ →L[ℝ] ℂ) :
    L.toLinearMap.det=omega (L 1) (L Complex.I) := by
  rw [← LinearMap.det_toMatrix Complex.basisOneI,Matrix.det_fin_two]
  simp [LinearMap.toMatrix_apply,Complex.coe_basisOneI_repr,Complex.coe_basisOneI,omega,mul_comm]

theorem jacobian_eq_det (f : ℂ → ℂ) (x : ℂ) :
    jacobian f x=(fderiv ℝ f x).toLinearMap.det := (det_eq_omega _).symm

private theorem omega_differentiable {a b : ℂ → ℂ} {x : ℂ}
    (ha : DifferentiableAt ℝ a x) (hb : DifferentiableAt ℝ b x) :
    DifferentiableAt ℝ (fun y => omega (a y) (b y)) x := by
  unfold omega
  fun_prop

theorem omega_first {a b : ℂ → ℂ} {x : ℂ}
    (ha : DifferentiableAt ℝ a x) (hb : DifferentiableAt ℝ b x) (w : ℂ) :
    fderiv ℝ (fun y => omega (a y) (b y)) x w =
      omega (fderiv ℝ a x w) (b x)+omega (a x) (fderiv ℝ b x w) := by
  have har := Complex.reCLM.hasFDerivAt.comp x ha.hasFDerivAt
  have hai := Complex.imCLM.hasFDerivAt.comp x ha.hasFDerivAt
  have hbr := Complex.reCLM.hasFDerivAt.comp x hb.hasFDerivAt
  have hbi := Complex.imCLM.hasFDerivAt.comp x hb.hasFDerivAt
  have hp := (har.mul hbi).sub (hai.mul hbr)
  change HasFDerivAt (fun y => omega (a y) (b y)) _ x at hp
  rw [hp.fderiv]
  simp only [omega,sub_apply,add_apply,smul_apply,ContinuousLinearMap.comp_apply,
    Complex.reCLM_apply,Complex.imCLM_apply,smul_eq_mul,Function.comp_apply]
  ring

private theorem column_differentiable {f : ℂ → ℂ} {x : ℂ}
    (hf : ContDiffAt ℝ 2 f x) (v : ℂ) :
    DifferentiableAt ℝ (fun y => fderiv ℝ f y v) x :=
  ((hf.fderiv_right (m := 1) (by norm_num)).differentiableAt (by simp)).clm_apply (differentiableAt_const v)

theorem jacobian_first {f : ℂ → ℂ} {x : ℂ} (hf : ContDiffAt ℝ 2 f x) (w : ℂ) :
    fderiv ℝ (jacobian f) x w =
      omega (second f x w 1) (fderiv ℝ f x Complex.I)+
        omega (fderiv ℝ f x 1) (second f x w Complex.I) := by
  unfold jacobian
  rw [omega_first (column_differentiable hf 1) (column_differentiable hf Complex.I),
    first_fderiv hf,first_fderiv hf]

theorem jacobian_contDiffAt_two {f : ℂ → ℂ} {x : ℂ} (hf : ContDiffAt ℝ 3 f x) :
    ContDiffAt ℝ 2 (jacobian f) x := by
  have hD := hf.fderiv_right (m := 2) (by norm_num)
  have h1 : ContDiffAt ℝ 2 (fun y => fderiv ℝ f y 1) x := hD.clm_apply contDiffAt_const
  have hI : ContDiffAt ℝ 2 (fun y => fderiv ℝ f y Complex.I) x := hD.clm_apply contDiffAt_const
  have hr : ContDiff ℝ 2 Complex.re := Complex.reCLM.contDiff
  have hi : ContDiff ℝ 2 Complex.im := Complex.imCLM.contDiff
  unfold jacobian omega
  fun_prop

theorem jacobian_second_diagonal {f : ℂ → ℂ} {x : ℂ} (hf : ContDiffAt ℝ 3 f x) (w : ℂ) :
    second (jacobian f) x w w =
      omega (third f x w w 1) (fderiv ℝ f x Complex.I)+
        2*omega (second f x w 1) (second f x w Complex.I)+
        omega (fderiv ℝ f x 1) (third f x w w Complex.I) := by
  have hf2 : ContDiffAt ℝ 2 f x := hf.of_le (by norm_num)
  have hD := ((hf.fderiv_right (m := 2) (by norm_num)).fderiv_right (m := 1)
    (by norm_num)).differentiableAt (by simp)
  have hS (u v : ℂ) : DifferentiableAt ℝ (fun y => second f y u v) x :=
    (hD.clm_apply (differentiableAt_const u)).clm_apply (differentiableAt_const v)
  have he : (fun y => fderiv ℝ (jacobian f) y w) =ᶠ[𝓝 x]
      (fun y => omega (second f y w 1) (fderiv ℝ f y Complex.I)+
        omega (fderiv ℝ f y 1) (second f y w Complex.I)) := by
    filter_upwards [hf2.eventually (by simp)] with y hy
    exact jacobian_first hy w
  rw [← first_fderiv (jacobian_contDiffAt_two hf),he.fderiv_eq,
    fderiv_fun_add (omega_differentiable (hS w 1) (column_differentiable hf2 Complex.I))
      (omega_differentiable (column_differentiable hf2 1) (hS w Complex.I))]
  simp only [add_apply]
  rw [omega_first (hS w 1) (column_differentiable hf2 Complex.I),
    omega_first (column_differentiable hf2 1) (hS w Complex.I),
    first_fderiv hf2,first_fderiv hf2,second_fderiv hf,second_fderiv hf]
  ring

end ABCFlow.ComplexJacobian

