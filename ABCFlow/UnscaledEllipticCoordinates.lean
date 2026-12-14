/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EllipticCoordinateMaps
import ABCFlow.LocalJetComposition

/-! Polynomial numerators of both oriented coordinate directions. The inverse
is adjugate(B)/sqrt(sigma), so its numerator also scales by sqrt(sigma). -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.OrientedEllipticBasis
open LocalJet

def unscaledCoordinate (M : Mat2) (z : ℂ) (v : R2) : ℂ :=
  (z-(M 1 1:ℂ))*(v 0:ℂ)+(M 0 1:ℂ)*(v 1:ℂ)

def unscaledInverse (M : Mat2) (z w : ℂ) : R2 :=
  ![-M 0 1*w.im,-z.im*w.re+(z.re-M 1 1)*w.im]

theorem unscaledCoordinate_eq_scale (M : Mat2) (z : ℂ) (hσ : 0<sigma M z) (v : R2) :
    unscaledCoordinate M z v=(scale M z:ℂ)*coordinateCLM M z v := by
  have hs : (scale M z:ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (Real.sqrt_pos.mpr hσ).ne'
  rw [coordinateCLM_apply]
  unfold unscaledCoordinate coordinate
  field_simp [hs]

theorem unscaledInverse_eq_scale (M : Mat2) (z : ℂ) (hσ : 0<sigma M z) (w : ℂ) :
    unscaledInverse M z w=scale M z • inverseCoordinateCLM M z w := by
  have hs : scale M z ≠ 0 := (Real.sqrt_pos.mpr hσ).ne'
  change unscaledInverse M z w=scale M z • matrixCLM (inverseMatrix M z) (realPairCLM w)
  rw [matrixCLM_apply,realPairCLM_apply]
  ext j
  fin_cases j <;>
    simp [unscaledInverse,inverseMatrix,Matrix.mulVec,dotProduct,Fin.sum_univ_two,
      Pi.smul_apply,smul_eq_mul] <;> field_simp [hs] <;> ring

theorem unscaled_second (M : Mat2) (z : ℂ) (hσ : 0<sigma M z)
    (f : R2 → R2) (x : R2) (u v : ℂ) :
    unscaledCoordinate M z (second f x (unscaledInverse M z u) (unscaledInverse M z v))=
      (scale M z:ℂ)^3*coordinateCLM M z
        (second f x (inverseCoordinateCLM M z u) (inverseCoordinateCLM M z v)) := by
  rw [unscaledCoordinate_eq_scale M z hσ,
    unscaledInverse_eq_scale M z hσ,unscaledInverse_eq_scale M z hσ]
  simp only [second,map_smul,ContinuousLinearMap.smul_apply,Complex.real_smul]
  ring

theorem unscaled_third (M : Mat2) (z : ℂ) (hσ : 0<sigma M z)
    (f : R2 → R2) (x : R2) (u v w : ℂ) :
    unscaledCoordinate M z (third f x (unscaledInverse M z u)
      (unscaledInverse M z v) (unscaledInverse M z w))=
      (scale M z:ℂ)^4*coordinateCLM M z
        (third f x (inverseCoordinateCLM M z u) (inverseCoordinateCLM M z v)
          (inverseCoordinateCLM M z w)) := by
  rw [unscaledCoordinate_eq_scale M z hσ,
    unscaledInverse_eq_scale M z hσ,unscaledInverse_eq_scale M z hσ,
    unscaledInverse_eq_scale M z hσ]
  simp only [third,map_smul,ContinuousLinearMap.smul_apply,Complex.real_smul]
  ring

end ABCFlow.OrientedEllipticBasis

