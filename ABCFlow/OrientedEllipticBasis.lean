/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EllipticSpectralGaps
import Mathlib.LinearAlgebra.Matrix.Adjugate

/-! Explicit oriented area-normalized real coordinates for an actual elliptic
matrix. The coordinate is a complex-valued REAL-linear left eigen-coordinate.
No signed rotation convention or numerical conditioning bound is asserted. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.OrientedEllipticBasis

abbrev R2 := Fin 2 → ℝ
abbrev Mat2 := Matrix (Fin 2) (Fin 2) ℝ

def sigma (M : Mat2) (z : ℂ) : ℝ := -(M 0 1) * z.im
def scale (M : Mat2) (z : ℂ) : ℝ := Real.sqrt (sigma M z)
def basisMatrix (M : Mat2) (z : ℂ) : Mat2 :=
  !![(z.re-M 1 1)/scale M z, M 0 1/scale M z;
     z.im/scale M z, 0]
def inverseMatrix (M : Mat2) (z : ℂ) : Mat2 :=
  !![0, -(M 0 1/scale M z);
     -(z.im/scale M z), (z.re-M 1 1)/scale M z]
def coordinate (M : Mat2) (z : ℂ) (v : R2) : ℂ :=
  ((z-(M 1 1 : ℂ))*(v 0 : ℂ)+(M 0 1 : ℂ)*(v 1 : ℂ))/(scale M z : ℂ)

theorem off_diagonal_product_neg (M : Mat2) (hd : M.det=1)
    (hl : -2<M.trace) (hu : M.trace<2) : M 0 1*M 1 0<0 := by
  rw [Matrix.det_fin_two] at hd
  rw [Matrix.trace_fin_two] at hl hu
  have ht := mul_pos (show 0 < M 0 0+M 1 1+2 by linarith)
    (show 0 < 2-(M 0 0+M 1 1) by linarith)
  nlinarith [sq_nonneg (M 0 0-M 1 1)]

theorem oriented_eigenvalue_exists (M : Mat2) (hd : M.det=1)
    (hl : -2<M.trace) (hu : M.trace<2) :
    ∃ z : ℂ, Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z ∧
      ‖z‖=1 ∧ 0<sigma M z := by
  obtain ⟨w,hw,hn,_,he⟩ := elliptic_matrix_multipliers M hd hl hu
  have hp := off_diagonal_product_neg M hd hl hu
  have hb : M 0 1 ≠ 0 := by
    intro h
    rw [h,zero_mul] at hp
    exact (lt_irrefl 0) hp
  by_cases hbneg : M 0 1 < 0
  · exact ⟨w,(he w).mpr (Or.inl rfl),hn,mul_pos (neg_pos.mpr hbneg) hw⟩
  · have hbpos : 0<M 0 1 := lt_of_le_of_ne (le_of_not_gt hbneg) (Ne.symm hb)
    refine ⟨star w,(he (star w)).mpr (Or.inr rfl),?_,?_⟩
    · simpa only [norm_star] using hn
    · change 0 < -(M 0 1)*(star w).im
      simp only [Complex.star_def,Complex.conj_im,neg_mul_neg]
      exact mul_pos hbpos hw

theorem basisMatrix_det (M : Mat2) (z : ℂ) (hσ : 0<sigma M z) :
    (basisMatrix M z).det=1 := by
  have hs : scale M z ≠ 0 := (Real.sqrt_pos.mpr hσ).ne'
  have hs2 : (scale M z)^2=sigma M z := Real.sq_sqrt hσ.le
  rw [Matrix.det_fin_two]
  change (z.re-M 1 1)/scale M z*0 - (M 0 1/scale M z)*(z.im/scale M z)=1
  field_simp [hs]
  dsimp only [sigma] at hs2
  nlinarith only [hs2]

theorem inverseMatrix_eq_adjugate (M : Mat2) (z : ℂ) :
    inverseMatrix M z = (basisMatrix M z).adjugate := by
  rw [Matrix.adjugate_fin_two]
  rfl

theorem inverse_identities (M : Mat2) (z : ℂ) (hσ : 0<sigma M z) :
    basisMatrix M z * inverseMatrix M z=1 ∧
    inverseMatrix M z * basisMatrix M z=1 := by
  rw [inverseMatrix_eq_adjugate,Matrix.mul_adjugate,Matrix.adjugate_mul,basisMatrix_det M z hσ]
  simp only [one_smul,and_self]

theorem matrix_coordinate (M : Mat2) (z : ℂ) (v : R2) :
    (basisMatrix M z).mulVec v = ![(coordinate M z v).re,(coordinate M z v).im] := by
  ext i
  fin_cases i <;>
    simp [basisMatrix,coordinate,Matrix.mulVec,dotProduct,Fin.sum_univ_two] <;> ring

theorem coordinate_intertwines (M : Mat2) (hd : M.det=1) (z : ℂ)
    (hz : Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') z) (v : R2) :
    coordinate M z (M.mulVec v)=z*coordinate M z v := by
  have hq := EllipticSpectralGaps.eigenvalue_quadratic M hd z hz
  rw [Matrix.trace_fin_two] at hq
  push_cast at hq
  rw [Matrix.det_fin_two] at hd
  have hc : (M 0 0 : ℂ)*(M 1 1 : ℂ)-(M 0 1 : ℂ)*(M 1 0 : ℂ)=1 := by
    exact_mod_cast hd
  have he : (z-(M 1 1 : ℂ))*((M 0 0 : ℂ)*(v 0 : ℂ)+(M 0 1 : ℂ)*(v 1 : ℂ))+
      (M 0 1 : ℂ)*((M 1 0 : ℂ)*(v 0 : ℂ)+(M 1 1 : ℂ)*(v 1 : ℂ)) =
      z*((z-(M 1 1 : ℂ))*(v 0 : ℂ)+(M 0 1 : ℂ)*(v 1 : ℂ)) := by
    linear_combination -(v 0 : ℂ)*hq - (v 0 : ℂ)*hc
  simp only [coordinate,Matrix.mulVec,dotProduct,Fin.sum_univ_two]
  push_cast
  rw [he]
  ring

end ABCFlow.OrientedEllipticBasis

