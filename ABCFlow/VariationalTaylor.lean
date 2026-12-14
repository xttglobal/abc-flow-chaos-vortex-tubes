/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SpatialFlow

/-!
# Taylor approximation of the actual spatial flow derivative

The differentiated finite polynomial approximates the derivative of the
actual flow with a uniform geometric tail bound. These are operator-norm
estimates on the coordinate linear functionals, in the sup norm on Space.
-/

set_option autoImplicit false

namespace ABCFlow.TimeTaylor

/-- A geometric majorant bounds the tail in operator norm. -/
private theorem norm_tsum_sub_sum_le_geometric
    {E : Type*} [NormedAddCommGroup E] [CompleteSpace E]
    {f : ℕ → E} {r : ℝ} (hr0 : 0 ≤ r) (hr1 : r < 1)
    (hf : ∀ n, ‖f n‖ ≤ r ^ n) (N : ℕ) :
    ‖(∑' n, f n) - ∑ n ∈ Finset.range N, f n‖ ≤ r ^ N / (1 - r) := by
  have hg := summable_geometric_of_lt_one hr0 hr1
  have hn : Summable (fun n => ‖f n‖) :=
    Summable.of_nonneg_of_le (fun n => norm_nonneg _) hf hg
  rw [← hn.of_norm.sum_add_tsum_nat_add N, add_sub_cancel_left]
  have hgn : Summable (fun n => r ^ (n + N)) := by
    simpa only [pow_add] using hg.mul_right (r ^ N)
  have hfn : Summable (fun n => ‖f (n + N)‖) :=
    Summable.of_nonneg_of_le (fun n => norm_nonneg _) (fun n => hf (n + N)) hgn
  calc
    _ ≤ ∑' n, ‖f (n + N)‖ := norm_tsum_le_tsum_norm hfn
    _ ≤ ∑' n, r ^ (n + N) := hfn.tsum_le_tsum (fun n => hf (n + N)) hgn
    _ = r ^ N / (1 - r) := by
      simp only [pow_add, tsum_mul_right, (hasSum_geometric_of_lt_one hr0 hr1).tsum_eq]
      ring

theorem polynomial_fderiv (n : ℕ) (x : Space) (t : ℝ) (i : Fin 3) :
    fderiv ℝ (fun y => polynomial n y t i) x =
      ∑ k ∈ Finset.range (n + 1), t ^ k • fderiv ℝ (fun y => coefficient k y i) x := by
  unfold polynomial
  rw [fderiv_fun_sum (A := fun k y => coefficient k y i * t ^ k)
    (fun k _ => (position_coefficient_differentiable k i x).mul_const _)]
  exact Finset.sum_congr rfl fun k _ =>
    fderiv_mul_const (position_coefficient_differentiable k i x) _

/-- Uniform spatial-derivative error bound for every initial state. -/
theorem coverFlow_fderiv_error (n : ℕ) (x : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    ‖fderiv ℝ (fun y => coverFlow t y i) x -
      fderiv ℝ (fun y => polynomial n y t i) x‖ ≤
        (2 * |t|) ^ (n + 1) / (1 - 2 * |t|) := by
  rw [(coverFlow_coordinate_hasFDerivAt_small ht x i).fderiv, polynomial_fderiv]
  apply norm_tsum_sub_sum_le_geometric (by positivity) (by linarith)
  intro k
  simpa only [fderiv_mul_const (position_coefficient_differentiable k i x)] using
    coefficient_term_fderiv_norm_le k x i t

theorem coverFlow_fderiv_apply_error (n : ℕ) (x u : Space) (i : Fin 3)
    {t : ℝ} (ht : |t| < 1 / 2) :
    |(fderiv ℝ (coverFlow t) x) u i -
      ∑ k ∈ Finset.range (n + 1), t ^ k * (fderiv ℝ (fun y => coefficient k y i) x) u| ≤
        (2 * |t|) ^ (n + 1) / (1 - 2 * |t|) * ‖u‖ := by
  have hc : fderiv ℝ (fun y => coverFlow t y i) x =
      (ContinuousLinearMap.proj i).comp (fderiv ℝ (coverFlow t) x) := by
    simpa only [Function.comp_apply] using!
      ((hasFDerivAt_apply i (coverFlow t x)).comp x
        (coverFlow_differentiable t x).hasFDerivAt).fderiv
  have h := (fderiv ℝ (fun y => coverFlow t y i) x -
    fderiv ℝ (fun y => polynomial n y t i) x).le_opNorm u
  rw [polynomial_fderiv, hc] at h
  simp only [sub_apply, ContinuousLinearMap.comp_apply,
    ContinuousLinearMap.proj_apply, sum_apply,
    smul_apply, smul_eq_mul, Real.norm_eq_abs] at h
  apply h.trans
  apply mul_le_mul_of_nonneg_right _ (norm_nonneg u)
  rw [← hc, ← polynomial_fderiv]
  exact coverFlow_fderiv_error n x i ht

end ABCFlow.TimeTaylor
