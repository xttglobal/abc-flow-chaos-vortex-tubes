/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnTrace
import Mathlib.LinearAlgebra.Eigenspace.Charpoly
import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.Analysis.Complex.Norm

/-! Exact spectral content of the real two-dimensional elliptic trace criterion. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
open Polynomial

theorem elliptic_matrix_multipliers (M : Matrix (Fin 2) (Fin 2) ℝ)
    (hd : M.det = 1) (hl : -2 < M.trace) (hu : M.trace < 2) :
    ∃ z : ℂ, 0 < z.im ∧ ‖z‖ = 1 ∧ z ≠ star z ∧
      ∀ w : ℂ, Module.End.HasEigenvalue ((M.map Complex.ofReal).toLin') w ↔ w=z ∨ w=star z := by
  let a := M.trace / 2
  have hr : 0 < 1-a^2 := by
    dsimp [a]
    nlinarith [mul_pos (show 0 < M.trace+2 by linarith) (show 0 < 2-M.trace by linarith)]
  let b := Real.sqrt (1-a^2)
  have hb : 0 < b := Real.sqrt_pos.mpr hr
  have hb2 : b^2 = 1-a^2 := Real.sq_sqrt hr.le
  let z : ℂ := ⟨a,b⟩
  have hzsum : z + star z = (M.trace : ℂ) := by
    apply Complex.ext <;> simp [z, a] <;> ring
  have hzprod : z * star z = 1 := by
    apply Complex.ext <;> simp [z, Complex.mul_re, Complex.mul_im] <;> nlinarith only [hb2]
  have hnorm : ‖z‖=1 := by
    have hh : Complex.normSq z = 1 := by
      simp only [Complex.normSq_apply]
      change a*a+b*b=1
      nlinarith only [hb2]
    rw [Complex.norm_def, hh, Real.sqrt_one]
  have hne : z ≠ star z := by
    intro h
    have hh := congrArg Complex.im h
    change b = -b at hh
    linarith
  have hdet : (M.map Complex.ofReal).det = 1 := by
    change (Complex.ofRealHom.mapMatrix M).det = 1
    rw [← Complex.ofRealHom.map_det, hd]
    rfl
  have htrace : (M.map Complex.ofReal).trace = (M.trace : ℂ) :=
    (AddMonoidHom.map_trace Complex.ofRealHom M).symm
  have hpoly : (M.map Complex.ofReal).charpoly = (X-C z)*(X-C (star z)) := by
    rw [Matrix.charpoly_fin_two, hdet, htrace]
    calc
      X^2-C (M.trace : ℂ)*X+C 1 = X^2-C (z+star z)*X+C (z*star z) := by rw [hzsum,hzprod]
      _ = _ := by simp only [map_add, map_mul]; ring
  refine ⟨z, hb, hnorm, hne, ?_⟩
  intro w
  rw [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin', hpoly]
  simp only [Polynomial.IsRoot, Polynomial.eval_mul, Polynomial.eval_sub,
    Polynomial.eval_X, Polynomial.eval_C, mul_eq_zero, sub_eq_zero]

end ABCFlow
