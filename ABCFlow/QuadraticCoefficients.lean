/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticDoubleton
import ABCFlow.QuadraticEnclosure

/-! # The exact curvature coefficients in a two-parameter quadratic step -/

set_option autoImplicit false

namespace ABCFlow.QuadraticDoubleton

/-- The mixed coefficient has no factor `1/2`: the two symmetric Hessian
terms contribute to the same source monomial. -/
noncomputable def hessianColumns (t : ℝ) (x : Space) (A : Fin 2 → RationalVector) : Fin 3 → Space :=
  ![(1 / 2 : ℝ) • flowHessian t x (rationalVector (A 0)) (rationalVector (A 0)),
    flowHessian t x (rationalVector (A 0)) (rationalVector (A 1)),
    (1 / 2 : ℝ) • flowHessian t x (rationalVector (A 1)) (rationalVector (A 1))]

theorem hessian_source_expansion (t : ℝ) (x : Space) (A : Fin 2 → RationalVector)
    (ξ : Fin 2 → ℝ) :
    (1 / 2 : ℝ) • flowHessian t x (affineCombination A ξ) (affineCombination A ξ) =
      ∑ j, monomials ξ j • hessianColumns t x A j := by
  have hs := flowHessian_symmetric t x (rationalVector (A 1)) (rationalVector (A 0))
  ext i
  have hs' := congrFun hs i
  simp only [flowHessian] at hs'
  simp only [affineCombination, Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero,
    flowHessian, map_add, map_smul, add_apply, smul_apply, Pi.smul_apply,
    smul_eq_mul, monomials, hessianColumns, Matrix.cons_val_zero, Matrix.cons_val_succ,
    Finset.sum_apply, Pi.add_apply, Fin.succ_zero_eq_one]
  rw [hs']
  ring

noncomputable def transportedQuadraticColumns (t : ℝ) (x : Space)
    (A : Fin 2 → RationalVector) (Q : Fin 3 → RationalVector) : Fin 3 → Space :=
  fun j => flowDerivative t x (rationalVector (Q j)) + hessianColumns t x A j

theorem transported_quadratic_expansion (t : ℝ) (x : Space)
    (A : Fin 2 → RationalVector) (Q : Fin 3 → RationalVector) (ξ : Fin 2 → ℝ) :
    flowDerivative t x (affineCombination Q (monomials ξ)) +
        (1 / 2 : ℝ) • flowHessian t x (affineCombination A ξ) (affineCombination A ξ) =
      ∑ j, monomials ξ j • transportedQuadraticColumns t x A Q j := by
  rw [hessian_source_expansion]
  simp only [affineCombination, map_sum, map_smul, transportedQuadraticColumns,
    smul_add, Finset.sum_add_distrib]

end ABCFlow.QuadraticDoubleton
