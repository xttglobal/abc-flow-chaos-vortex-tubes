/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ComplexJacobianJets
import ABCFlow.ComplexTaylorCoefficients

/-! Exact constraints on the actual Taylor coefficients of a locally analytic
real area-preserving complex germ. The neighborhood determinant identity is
essential; no interval enclosure substitutes for these equalities. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.ComplexJacobian
open LocalJet ComplexRealTaylor Filter
open scoped Topology

private theorem gradient_one_algebra (z a b c : ℂ) :
    omega a (z*Complex.I)+omega z b =
      2*(2*star z*((a-2*Complex.I*b-c)/8)+z*star ((a+c)/4)).re := by
  norm_num [omega,Complex.mul_re,Complex.mul_im,Complex.div_re,Complex.div_im,
    Complex.normSq_apply,Complex.star_def]
  ring

private theorem gradient_I_algebra (z a b c : ℂ) :
    omega b (z*Complex.I)+omega z c =
      -2*(2*star z*((a-2*Complex.I*b-c)/8)+z*star ((a+c)/4)).im := by
  norm_num [omega,Complex.mul_re,Complex.mul_im,Complex.div_re,Complex.div_im,
    Complex.normSq_apply,Complex.star_def]
  ring

private theorem laplacian_algebra (z a b c d e k l : ℂ) :
    (omega d (z*Complex.I)+2*omega a b+omega z e)+
      (omega k (z*Complex.I)+2*omega b c+omega z l) =
      16*((star z*((d-Complex.I*e+k-Complex.I*l)/16)).re+
        Complex.normSq ((a-2*Complex.I*b-c)/8)-Complex.normSq ((a+2*Complex.I*b-c)/8)) := by
  norm_num [omega,Complex.mul_re,Complex.mul_im,Complex.div_re,Complex.div_im,
    Complex.normSq_apply,Complex.star_def]
  ring

theorem jacobian_gradient_one {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ w, fderiv ℝ f 0 w=z*w) :
    fderiv ℝ (jacobian f) 0 1 =
      2*(2*star z*quadraticCoefficients f 0 0+z*star (quadraticCoefficients f 0 1)).re := by
  rw [jacobian_first ha.contDiffAt,hf,hf,mul_one]
  exact gradient_one_algebra z (second f 0 1 1) (second f 0 1 Complex.I)
    (second f 0 Complex.I Complex.I)

theorem jacobian_gradient_I {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ w, fderiv ℝ f 0 w=z*w) :
    fderiv ℝ (jacobian f) 0 Complex.I =
      -2*(2*star z*quadraticCoefficients f 0 0+z*star (quadraticCoefficients f 0 1)).im := by
  rw [jacobian_first ha.contDiffAt,hf,hf,mul_one,second_symm ha Complex.I 1]
  exact gradient_I_algebra z (second f 0 1 1) (second f 0 1 Complex.I)
    (second f 0 Complex.I Complex.I)

theorem jacobian_laplacian {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ w, fderiv ℝ f 0 w=z*w) :
    second (jacobian f) 0 1 1+second (jacobian f) 0 Complex.I Complex.I =
      16*((star z*cubicCoefficients f 0 1).re+
        Complex.normSq (quadraticCoefficients f 0 0)-
        Complex.normSq (quadraticCoefficients f 0 2)) := by
  have ht : third f 0 Complex.I Complex.I 1=third f 0 1 Complex.I Complex.I :=
    (third_swap_last ha Complex.I Complex.I 1).trans (third_swap_first ha Complex.I 1 Complex.I)
  simp only [jacobian_second_diagonal ha.contDiffAt,hf,mul_one,ht,second_symm ha Complex.I 1]
  exact laplacian_algebra z (second f 0 1 1) (second f 0 1 Complex.I)
    (second f 0 Complex.I Complex.I) (third f 0 1 1 1) (third f 0 1 1 Complex.I)
    (third f 0 1 Complex.I Complex.I) (third f 0 Complex.I Complex.I Complex.I)

theorem area_coefficient_constraints {f : ℂ → ℂ} {z : ℂ}
    (ha : AnalyticAt ℝ f 0) (hf : ∀ w, fderiv ℝ f 0 w=z*w)
    (hdet : ∀ᶠ w in 𝓝 (0 : ℂ), (fderiv ℝ f w).toLinearMap.det=1) :
    2*star z*quadraticCoefficients f 0 0+z*star (quadraticCoefficients f 0 1)=0 ∧
      (star z*cubicCoefficients f 0 1).re =
        Complex.normSq (quadraticCoefficients f 0 2)-Complex.normSq (quadraticCoefficients f 0 0) := by
  have he : jacobian f =ᶠ[𝓝 (0 : ℂ)] (fun _ => (1 : ℝ)) := by
    filter_upwards [hdet] with w hw
    exact (jacobian_eq_det f w).trans hw
  have h1 (w : ℂ) : fderiv ℝ (jacobian f) 0 w=0 := by
    rw [he.fderiv_eq,(hasFDerivAt_const (1 : ℝ) (0 : ℂ)).fderiv]
    rfl
  have h2 (w : ℂ) : second (jacobian f) 0 w w=0 := by
    rw [second_eq_iterated,(he.iteratedFDeriv ℝ 2).self_of_nhds,
      iteratedFDeriv_const_of_ne (by decide : (2 : ℕ) ≠ 0)]
    rfl
  have hr := jacobian_gradient_one ha hf
  have hi := jacobian_gradient_I ha hf
  have hl := jacobian_laplacian ha hf
  rw [h1] at hr hi
  rw [h2,h2] at hl
  constructor
  · apply Complex.ext
    · change _=0
      linarith
    · change _=0
      linarith
  · linarith

end ABCFlow.ComplexJacobian

