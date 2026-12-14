/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VectorField
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Calculus.FDeriv.Prod
import Mathlib.Tactic

/-!
# Exact first and second derivatives of the ABC field

The field uses coordinate space with the sup norm. `sqNorm` explicitly
records the Euclidean squared norm, so the sharp Euclidean bounds below do
not silently use the sup norm. These are the spatial derivative bounds
needed by the validated flowpipe's curvature estimate.
-/

namespace ABCFlow

open ContinuousLinearMap

noncomputable def jacobian (x : Space) : Space →L[ℝ] Space :=
  ContinuousLinearMap.pi ![
    Real.cos (x 2) • proj 2 + (-Real.sin (x 1)) • proj 1,
    Real.cos (x 0) • proj 0 + (-Real.sin (x 2)) • proj 2,
    Real.cos (x 1) • proj 1 + (-Real.sin (x 0)) • proj 0]

@[simp] theorem jacobian_apply (x v : Space) : jacobian x v =
    ![Real.cos (x 2) * v 2 - Real.sin (x 1) * v 1,
      Real.cos (x 0) * v 0 - Real.sin (x 2) * v 2,
      Real.cos (x 1) * v 1 - Real.sin (x 0) * v 0] := by
  ext i
  fin_cases i <;> simp [jacobian, sub_eq_add_neg]

theorem field_hasFDerivAt (x : Space) : HasFDerivAt field (jacobian x) x := by
  apply hasFDerivAt_pi.mpr
  intro i
  fin_cases i
  · exact (hasFDerivAt_apply 2 x).sin.add (hasFDerivAt_apply 1 x).cos
  · exact (hasFDerivAt_apply 0 x).sin.add (hasFDerivAt_apply 2 x).cos
  · exact (hasFDerivAt_apply 1 x).sin.add (hasFDerivAt_apply 0 x).cos

theorem field_fderiv (x : Space) : fderiv ℝ field x = jacobian x :=
  (field_hasFDerivAt x).fderiv

/-- The derivative in the base point of `x ↦ Df(x) u`. -/
noncomputable def hessian (x u : Space) : Space →L[ℝ] Space :=
  ContinuousLinearMap.pi ![
    (-Real.sin (x 2) * u 2) • proj 2 + (-Real.cos (x 1) * u 1) • proj 1,
    (-Real.sin (x 0) * u 0) • proj 0 + (-Real.cos (x 2) * u 2) • proj 2,
    (-Real.sin (x 1) * u 1) • proj 1 + (-Real.cos (x 0) * u 0) • proj 0]

@[simp] theorem hessian_apply (x u v : Space) : hessian x u v =
    ![-Real.sin (x 2) * u 2 * v 2 - Real.cos (x 1) * u 1 * v 1,
      -Real.sin (x 0) * u 0 * v 0 - Real.cos (x 2) * u 2 * v 2,
      -Real.sin (x 1) * u 1 * v 1 - Real.cos (x 0) * u 0 * v 0] := by
  ext i
  fin_cases i <;> simp [hessian, sub_eq_add_neg]

theorem jacobian_apply_hasFDerivAt (x u : Space) :
    HasFDerivAt (fun y => jacobian y u) (hessian x u) x := by
  simp only [jacobian_apply]
  apply hasFDerivAt_pi.mpr
  intro i
  have h (j k : Fin 3) : HasFDerivAt
      (fun y : Space => Real.cos (y j) * u j - Real.sin (y k) * u k)
      ((-Real.sin (x j) * u j) • (proj j : Space →L[ℝ] ℝ) +
        (-Real.cos (x k) * u k) • (proj k : Space →L[ℝ] ℝ)) x := by
    convert! ((hasFDerivAt_apply j x).cos.mul_const (u j)).sub
      ((hasFDerivAt_apply k x).sin.mul_const (u k)) using 1
    ext v
    simp [sub_eq_add_neg]
    ring
  fin_cases i
  · exact h 2 1
  · exact h 0 2
  · exact h 1 0

theorem hessian_symmetric (x u v : Space) : hessian x u v = hessian x v u := by
  simp only [hessian_apply]
  ext i
  fin_cases i <;> simp <;> ring

noncomputable def sqNorm (v : Space) : ℝ := v 0 ^ 2 + v 1 ^ 2 + v 2 ^ 2

theorem sqNorm_nonneg (v : Space) : 0 ≤ sqNorm v := by unfold sqNorm; positivity

theorem jacobian_sqNorm_le (x v : Space) : sqNorm (jacobian x v) ≤ 2 * sqNorm v := by
  have h0 := congrArg (fun a : ℝ => a * v 0 ^ 2) (Real.sin_sq_add_cos_sq (x 0))
  have h1 := congrArg (fun a : ℝ => a * v 1 ^ 2) (Real.sin_sq_add_cos_sq (x 1))
  have h2 := congrArg (fun a : ℝ => a * v 2 ^ 2) (Real.sin_sq_add_cos_sq (x 2))
  simp only [jacobian_apply, sqNorm, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val] at *
  nlinarith [sq_nonneg (Real.cos (x 2) * v 2 + Real.sin (x 1) * v 1),
    sq_nonneg (Real.cos (x 0) * v 0 + Real.sin (x 2) * v 2),
    sq_nonneg (Real.cos (x 1) * v 1 + Real.sin (x 0) * v 0)]

theorem hessian_sqNorm_le (x u v : Space) :
    sqNorm (hessian x u v) ≤ sqNorm u * sqNorm v := by
  have h (a b : ℝ) (j k l : Fin 3)
      (hn : sqNorm v = v j ^ 2 + v k ^ 2 + v l ^ 2) :
      (a * v j + b * v k) ^ 2 ≤ (a ^ 2 + b ^ 2) * sqNorm v := by
    rw [hn]
    nlinarith [sq_nonneg (a * v k - b * v j),
      mul_nonneg (sq_nonneg a) (sq_nonneg (v l)),
      mul_nonneg (sq_nonneg b) (sq_nonneg (v l))]
  have ha := h (-Real.sin (x 2) * u 2) (-Real.cos (x 1) * u 1) 2 1 0
    (by unfold sqNorm; ring)
  have hb := h (-Real.sin (x 0) * u 0) (-Real.cos (x 2) * u 2) 0 2 1
    (by unfold sqNorm; ring)
  have hc := h (-Real.sin (x 1) * u 1) (-Real.cos (x 0) * u 0) 1 0 2
    (by unfold sqNorm; ring)
  have h0 := congrArg (fun a : ℝ => a * u 0 ^ 2 * sqNorm v) (Real.sin_sq_add_cos_sq (x 0))
  have h1 := congrArg (fun a : ℝ => a * u 1 ^ 2 * sqNorm v) (Real.sin_sq_add_cos_sq (x 1))
  have h2 := congrArg (fun a : ℝ => a * u 2 ^ 2 * sqNorm v) (Real.sin_sq_add_cos_sq (x 2))
  simp only [hessian_apply, sqNorm, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val] at *
  nlinarith

/-- The Euclidean norm of coordinate vectors, distinct from `Space`'s sup norm. -/
noncomputable def euclideanNorm (v : Space) : ℝ := ‖WithLp.toLp 2 v‖

theorem euclideanNorm_nonneg (v : Space) : 0 ≤ euclideanNorm v := norm_nonneg _

theorem euclideanNorm_sq (v : Space) : euclideanNorm v ^ 2 = sqNorm v := by
  simpa [euclideanNorm, sqNorm, Fin.sum_univ_succ, add_assoc] using
    EuclideanSpace.real_norm_sq_eq (WithLp.toLp 2 v)

theorem jacobian_euclideanNorm_le (x v : Space) :
    euclideanNorm (jacobian x v) ≤ Real.sqrt 2 * euclideanNorm v := by
  have hs := jacobian_sqNorm_le x v
  rw [← euclideanNorm_sq, ← euclideanNorm_sq] at hs
  have hr : (Real.sqrt 2 * euclideanNorm v) ^ 2 = 2 * euclideanNorm v ^ 2 := by
    rw [mul_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
  exact (sq_le_sq₀ (euclideanNorm_nonneg _)
    (mul_nonneg (Real.sqrt_nonneg _) (euclideanNorm_nonneg _))).mp (hs.trans_eq hr.symm)

theorem hessian_euclideanNorm_le (x u v : Space) :
    euclideanNorm (hessian x u v) ≤ euclideanNorm u * euclideanNorm v := by
  have hs := hessian_sqNorm_le x u v
  rw [← euclideanNorm_sq, ← euclideanNorm_sq, ← euclideanNorm_sq, ← mul_pow] at hs
  exact (sq_le_sq₀ (euclideanNorm_nonneg _)
    (mul_nonneg (euclideanNorm_nonneg _) (euclideanNorm_nonneg _))).mp hs

/-- A nonzero vector attaining the squared first-derivative bound. -/
theorem jacobian_sqNorm_sharp : ∃ x v : Space,
    sqNorm v = 2 ∧ sqNorm (jacobian x v) = 4 := by
  refine ⟨![0, Real.pi / 2, Real.pi], ![0, 1, 1], ?_⟩
  norm_num [sqNorm, jacobian_apply, Matrix.cons_val_two]

/-- The second-derivative bound is attained at every base point by the
first coordinate unit vector in both argument slots. -/
theorem hessian_sqNorm_sharp (x : Space) :
    sqNorm (![1, 0, 0] : Space) = 1 ∧
      sqNorm (hessian x ![1, 0, 0] ![1, 0, 0]) = 1 := by
  simp [sqNorm, hessian_apply, Matrix.cons_val, Real.sin_sq_add_cos_sq]

end ABCFlow
