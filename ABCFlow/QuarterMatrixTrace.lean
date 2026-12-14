/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMQuarterDerivative
import Mathlib.LinearAlgebra.Matrix.Adjugate

/-! Finite exact matrix algebra reducing spatial monodromy to five entries
of the actual quarter derivative. No interval inverse is used. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
abbrev Mat3 := Matrix (Fin 3) (Fin 3) ℝ

def quarterCubic (A : Mat3) : ℝ := A 1 2 * (A 0 1*A 2 0 - A 0 0*A 2 1)

theorem inverse_entry_of_det_one (A N : Mat3) (hNA : N*A=1) (hdet : A.det=1) :
    N 2 1 = A 0 1*A 2 0 - A 0 0*A 2 1 := by
  have ha : A*A.adjugate=1 := by rw [Matrix.mul_adjugate, hdet, one_smul]
  have hN : N=A.adjugate := by
    calc
      N = N*1 := by simp
      _ = N*(A*A.adjugate) := by rw [ha]
      _ = (N*A)*A.adjugate := by rw [mul_assoc]
      _ = A.adjugate := by rw [hNA, one_mul]
  rw [hN, Matrix.adjugate_fin_three]
  simp
  ring

theorem quarter_square_trace (A N : Mat3) (hAN : A*N=1) (hNA : N*A=1) :
    Matrix.trace ((quarterLinearMatrix false*N*quarterLinearMatrix true*A)^2) =
      (4*(A 1 2*N 2 1)-2)^2 - 1 := by
  let K := quarterLinearMatrix false*N*quarterLinearMatrix true*A
  have he (i j : Fin 3) : K i j = quarterLinearMatrix false i i *
      (-(if i=j then (1 : ℝ) else 0) + 2*(N i 1*A 1 j)) := by
    have h := congrArg (fun M : Mat3 => M i j) hNA
    fin_cases i <;> fin_cases j <;>
      norm_num [K, quarterLinearMatrix, Matrix.diagonal, Matrix.mul_apply, Fin.sum_univ_three,
        Matrix.cons_val_two, Fin.ext_iff] at h ⊢ <;>
      (solve | linear_combination (norm := ring_nf!) h | linear_combination (norm := ring_nf!) -h)
  have hsum : A 1 0*N 0 1 + A 1 1*N 1 1 + A 1 2*N 2 1 = 1 := by
    have h := congrArg (fun M : Mat3 => M 1 1) hAN
    simpa [Matrix.mul_apply, Fin.sum_univ_three] using h
  have htrace : Matrix.trace (K^2) =
      3 - 4*(A 1 0*N 0 1 + A 1 1*N 1 1 + A 1 2*N 2 1) +
      4*(-A 1 0*N 0 1 - A 1 1*N 1 1 + A 1 2*N 2 1)^2 := by
    simp only [pow_two, Matrix.trace, Matrix.diag_apply, Fin.sum_univ_three, Matrix.mul_apply, he]
    norm_num [quarterLinearMatrix, Matrix.diagonal, Matrix.cons_val_two, Fin.ext_iff]
    ring
  have hsigned : -A 1 0*N 0 1 - A 1 1*N 1 1 + A 1 2*N 2 1 = -1+2*(A 1 2*N 2 1) := by
    linarith only [hsum]
  change Matrix.trace (K^2) = _
  rw [htrace, hsum, hsigned]
  ring

theorem quarter_square_trace_cubic (A N : Mat3)
    (hAN : A*N=1) (hNA : N*A=1) (hdet : A.det=1) :
    Matrix.trace ((quarterLinearMatrix false*N*quarterLinearMatrix true*A)^2)-1 =
      (4*quarterCubic A-2)^2 - 2 := by
  rw [quarter_square_trace A N hAN hNA, inverse_entry_of_det_one A N hNA hdet]
  dsimp [quarterCubic]
  ring

theorem core_i_spatial_trace (b t : ℝ)
    (hx : scaledFlow t (chart .i ![0,b]) 0 = 0)
    (hz : scaledFlow t (chart .i ![0,b]) 2 = 1/2) :
    Matrix.trace (scaledSpatialMatrix (4*t) (chart .i ![0,b])) - 1 =
      (4*quarterCubic (scaledSpatialMatrix t (chart .i ![0,b]))-2)^2 - 2 := by
  rw [core_i_spatial_monodromy_square b t hx hz]
  have hi := scaledSpatialMatrix_inverse t (chart .i ![0,b])
  exact quarter_square_trace_cubic _ _ hi.2 hi.1 (scaledSpatialMatrix_det t _)

end ABCFlow.KAM
