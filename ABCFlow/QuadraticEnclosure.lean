/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ThirdSpatialBounds
import Mathlib.Analysis.Calculus.Taylor

/-! # Quadratic spatial approximation of the actual flow

The remainder is cubic in the source displacement. All norms in this file
are the coordinate sup norm on `Space`.
-/

set_option autoImplicit false

namespace ABCFlow

theorem iteratedDeriv_affine_path {f : Space → ℝ} (n : ℕ)
    (hf : ContDiff ℝ n f) (x δ : Space) (s : ℝ) :
    iteratedDeriv n (fun r : ℝ => f (x + r • δ)) s =
      iteratedFDeriv ℝ n f (x + s • δ) (fun _ : Fin n => δ) := by
  let L : ℝ →L[ℝ] Space := ContinuousLinearMap.toSpanSingleton ℝ δ
  have hg : ContDiff ℝ n (fun y : Space => f (x + y)) :=
    hf.comp (contDiff_const.add contDiff_id)
  have he := L.iteratedFDeriv_comp_right hg s (i := n) le_rfl
  have ha := congrArg (fun M => M (fun _ : Fin n => (1 : ℝ))) he
  rw [iteratedFDeriv_comp_add_left] at ha
  simpa only [iteratedDeriv_eq_iteratedFDeriv, Function.comp_def,
    ContinuousMultilinearMap.compContinuousLinearMap_apply, L,
    ContinuousLinearMap.toSpanSingleton_apply, one_smul] using! ha

theorem scalar_quadratic_remainder {g : ℝ → ℝ}
    (hg : ∀ n : ℕ, ContDiff ℝ n g) {B : ℝ}
    (hb : ∀ s ∈ Set.uIoo (0 : ℝ) 1, |iteratedDeriv 3 g s| ≤ B) :
    |g 1 - g 0 - iteratedDeriv 1 g 0 - (1 / 2 : ℝ) * iteratedDeriv 2 g 0| ≤ B / 6 := by
  have h01 : (0 : ℝ) ≠ 1 := by norm_num
  obtain ⟨s, hs, he⟩ := taylor_mean_remainder_lagrange_iteratedDeriv
    (f := g) (n := 2) h01 (hg 3).contDiffOn
  have hw (k : ℕ) : iteratedDerivWithin k g (Set.uIcc 0 1) 0 = iteratedDeriv k g 0 :=
    iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_uIcc h01) (hg k).contDiffAt
      Set.left_mem_uIcc
  rw [taylor_within_apply] at he
  simp only [hw] at he
  norm_num [Finset.sum_range_succ, iteratedDeriv_zero] at he
  have hab : |iteratedDeriv 3 g s / 6| ≤ B / 6 := by
    rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 6)]
    exact div_le_div_of_nonneg_right (hb s hs) (by norm_num)
  convert! hab using 1
  congr 1
  simp only [iteratedDeriv_one]
  linarith

theorem coverFlow_first_coordinate (t : ℝ) (x δ : Space) (i : Fin 3) :
    iteratedFDeriv ℝ 1 (fun y => coverFlow t y i) x (fun _ : Fin 1 => δ) =
      flowDerivative t x δ i := by
  rw [iteratedFDeriv_one_apply]
  have he := (hasFDerivAt_apply i (coverFlow t x)).comp x
    (coverFlow_differentiable t x).hasFDerivAt
  change HasFDerivAt (fun y => coverFlow t y i) _ x at he
  change fderiv ℝ (fun y => coverFlow t y i) x δ = _
  rw [he.fderiv]
  rfl

/-- The quadratic approximation uses the actual first and second spatial
derivatives at the base point, with a uniform cubic error. -/
theorem coverFlow_quadratic_error (x δ : Space) {t : ℝ} (ht : |t| < 1 / 2) :
    ‖coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ -
        (1 / 2 : ℝ) • flowHessian t x δ δ‖ ≤
      thirdSpatialMajorant (2 * |t|) / 6 * ‖δ‖ ^ 3 := by
  have hr0 : 0 ≤ 2 * |t| := by positivity
  have hr : 2 * |t| < 1 := by linarith
  have hB := thirdSpatialMajorant_nonneg hr0 hr
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  let f : Space → ℝ := fun y => coverFlow t y i
  let g : ℝ → ℝ := fun s => f (x + s • δ)
  have hf (n : ℕ) : ContDiff ℝ n f :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t n)
  have hg (n : ℕ) : ContDiff ℝ n g :=
    (hf n).comp (contDiff_const.add (contDiff_id.smul contDiff_const))
  have hd (n : ℕ) (s : ℝ) := iteratedDeriv_affine_path n (hf n) x δ s
  have hb (s : ℝ) (_hs : s ∈ Set.uIoo (0 : ℝ) 1) :
      |iteratedDeriv 3 g s| ≤ thirdSpatialMajorant (2 * |t|) * ‖δ‖ ^ 3 := by
    change |iteratedDeriv 3 (fun r => f (x + r • δ)) s| ≤ _
    rw [hd]
    have h := (iteratedFDeriv ℝ 3 f (x + s • δ)).le_opNorm (fun _ : Fin 3 => δ)
    have h' := mul_le_mul_of_nonneg_right (coverFlow_third_coordinate_norm_le (x + s • δ) i ht)
      (show 0 ≤ ∏ _ : Fin 3, ‖δ‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
    simpa only [Real.norm_eq_abs, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
      using h.trans h'
  have h := scalar_quadratic_remainder hg hb
  have h1 : iteratedDeriv 1 g 0 = flowDerivative t x δ i := by
    change iteratedDeriv 1 (fun r => f (x + r • δ)) 0 = _
    rw [hd]
    simpa only [zero_smul, add_zero] using coverFlow_first_coordinate t x δ i
  have h2 : iteratedDeriv 2 g 0 = flowHessian t x δ δ i := by
    change iteratedDeriv 2 (fun r => f (x + r • δ)) 0 = _
    rw [hd]
    have hv : (fun _ : Fin 2 => δ) = ![δ, δ] := by ext j; fin_cases j <;> rfl
    rw [hv, zero_smul, add_zero]
    exact (flowHessian_coordinate t x δ δ i).symm
  rw [h1, h2] at h
  change |coverFlow t (x + δ) i - coverFlow t x i - flowDerivative t x δ i -
    (1 / 2 : ℝ) * flowHessian t x δ δ i| ≤ _
  simpa only [g, f, one_smul, zero_smul, add_zero, mul_div_right_comm] using! h

/-- Retaining curvature of the linear source part is sufficient for a
quadratic parameter model. Curvature involving the old quadratic part or
the remainder is bounded explicitly, in addition to the cubic tail. -/
theorem coverFlow_quadratic_linear_error (x l w : Space) {t : ℝ} (ht : |t| < 1 / 2) :
    ‖coverFlow t (x + (l + w)) - coverFlow t x - flowDerivative t x (l + w) -
        (1 / 2 : ℝ) • flowHessian t x l l‖ ≤
      thirdSpatialMajorant (2 * |t|) / 6 * ‖l + w‖ ^ 3 +
        TimeTaylor.secondTail 0 (2 * |t|) * (‖l‖ * ‖w‖ + ‖w‖ ^ 2 / 2) := by
  have he : flowHessian t x (l + w) (l + w) =
      flowHessian t x l l + flowHessian t x l w +
        flowHessian t x l w + flowHessian t x w w := by
    simp only [flowHessian, map_add, add_apply]
    change flowHessian t x l l + flowHessian t x w l +
      (flowHessian t x l w + flowHessian t x w w) = _
    rw [flowHessian_symmetric t x w l]
    abel
  have hid : coverFlow t (x + (l + w)) - coverFlow t x - flowDerivative t x (l + w) -
      (1 / 2 : ℝ) • flowHessian t x l l =
        (coverFlow t (x + (l + w)) - coverFlow t x - flowDerivative t x (l + w) -
          (1 / 2 : ℝ) • flowHessian t x (l + w) (l + w)) +
          flowHessian t x l w + (1 / 2 : ℝ) • flowHessian t x w w := by
    rw [he]
    module
  rw [hid]
  calc
    _ ≤ (‖coverFlow t (x + (l + w)) - coverFlow t x - flowDerivative t x (l + w) -
          (1 / 2 : ℝ) • flowHessian t x (l + w) (l + w)‖ +
          ‖flowHessian t x l w‖) + ‖(1 / 2 : ℝ) • flowHessian t x w w‖ :=
      (norm_add_le _ _).trans (add_le_add (norm_add_le _ _) le_rfl)
    _ ≤ (thirdSpatialMajorant (2 * |t|) / 6 * ‖l + w‖ ^ 3 +
          TimeTaylor.secondTail 0 (2 * |t|) * (‖l‖ * ‖w‖)) +
          (1 / 2 : ℝ) * (TimeTaylor.secondTail 0 (2 * |t|) * (‖w‖ * ‖w‖)) := by
      rw [norm_smul]
      norm_num only [Real.norm_eq_abs]
      exact add_le_add (add_le_add (coverFlow_quadratic_error x (l + w) ht)
        (flowHessian_supNorm_le x l w ht))
        (mul_le_mul_of_nonneg_left (flowHessian_supNorm_le x w w ht) (by norm_num))
    _ = _ := by ring

end ABCFlow
