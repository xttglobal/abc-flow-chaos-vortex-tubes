/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.QuadraticEnclosure
import ABCFlow.SecondVariationalJets
import ABCFlow.RationalQuadraticBounds

/-! # Quadratic error after retaining the linear spatial variation of the derivative

The subject is the actual derivative at an offset point. This supplies a
needed C1 bound independently of existential position-remainder coordinates.
-/

set_option autoImplicit false

namespace ABCFlow

theorem scalar_affine_remainder {g : ℝ → ℝ}
    (hg : ∀ n : ℕ, ContDiff ℝ n g) {B : ℝ}
    (hb : ∀ s ∈ Set.uIoo (0 : ℝ) 1, |iteratedDeriv 2 g s| ≤ B) :
    |g 1 - g 0 - iteratedDeriv 1 g 0| ≤ B / 2 := by
  have h01 : (0 : ℝ) ≠ 1 := by norm_num
  obtain ⟨s, hs, he⟩ := taylor_mean_remainder_lagrange_iteratedDeriv
    (f := g) (n := 1) h01 (hg 2).contDiffOn
  have hw (k : ℕ) : iteratedDerivWithin k g (Set.uIcc 0 1) 0 = iteratedDeriv k g 0 :=
    iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_uIcc h01) (hg k).contDiffAt Set.left_mem_uIcc
  rw [taylor_within_apply] at he
  simp only [hw] at he
  norm_num [Finset.sum_range_succ, iteratedDeriv_zero] at he
  have hab : |iteratedDeriv 2 g s / 2| ≤ B / 2 := by
    rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    exact div_le_div_of_nonneg_right (hb s hs) (by norm_num)
  convert! hab using 1
  congr 1
  simp only [iteratedDeriv_one]
  linarith

theorem second_fderiv_apply_eq_third {f : Space → ℝ} (hf : ContDiff ℝ 3 f)
    (x δ u : Space) :
    iteratedFDeriv ℝ 2 (fun y => fderiv ℝ f y u) x ![δ, δ] =
      iteratedFDeriv ℝ 3 f x ![δ, δ, u] := by
  let L : (Space →L[ℝ] ℝ) →L[ℝ] ℝ := ContinuousLinearMap.apply ℝ ℝ u
  have hg : ContDiff ℝ 2 (fderiv ℝ f) := hf.fderiv_right (m := 2) (by norm_num)
  have he := L.iteratedFDeriv_comp_left hg.contDiffAt (x := x) (i := 2) le_rfl
  have ha := congrArg (fun M => M ![δ, δ]) he
  rw [iteratedFDeriv_succ_apply_right (n := 2) (f := f)]
  have hi : Fin.init ![δ, δ, u] = ![δ, δ] := by ext j; fin_cases j <;> rfl
  rw [hi]
  simpa only [L, Function.comp_def, ContinuousLinearMap.apply_apply] using! ha

/-- Retaining the Hessian term leaves an error quadratic in the source
displacement, uniformly over all base points and input directions. -/
theorem flowDerivative_quadratic_error (x δ u : Space) {t : ℝ} (ht : |t| < 1 / 2) :
    ‖flowDerivative t (x + δ) u - flowDerivative t x u - flowHessian t x δ u‖ ≤
      thirdSpatialMajorant (2 * |t|) / 2 * (‖δ‖ ^ 2 * ‖u‖) := by
  have hB := thirdSpatialMajorant_nonneg (show 0 ≤ 2 * |t| by positivity)
    (show 2 * |t| < 1 by linarith)
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  let f : Space → ℝ := fun y => coverFlow t y i
  let q : Space → ℝ := fun y => fderiv ℝ f y u
  let g : ℝ → ℝ := fun s => q (x + s • δ)
  have hf (n : ℕ) : ContDiff ℝ n f :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t n)
  have hq (n : ℕ) : ContDiff ℝ n q := by
    exact ((hf (n + 1)).fderiv_right (m := n) (by simp)).clm_apply contDiff_const
  have hg (n : ℕ) : ContDiff ℝ n g :=
    (hq n).comp (contDiff_const.add (contDiff_id.smul contDiff_const))
  have hd (n : ℕ) (s : ℝ) := iteratedDeriv_affine_path n (hq n) x δ s
  have hv : (fun _ : Fin 2 => δ) = ![δ, δ] := by ext j; fin_cases j <;> rfl
  have hb (s : ℝ) (_hs : s ∈ Set.uIoo (0 : ℝ) 1) :
      |iteratedDeriv 2 g s| ≤ thirdSpatialMajorant (2 * |t|) * (‖δ‖ ^ 2 * ‖u‖) := by
    change |iteratedDeriv 2 (fun r => q (x + r • δ)) s| ≤ _
    rw [hd, hv, second_fderiv_apply_eq_third (hf 3)]
    have h := (iteratedFDeriv ℝ 3 f (x + s • δ)).le_opNorm ![δ, δ, u]
    have h' := mul_le_mul_of_nonneg_right (coverFlow_third_coordinate_norm_le (x + s • δ) i ht)
      (show 0 ≤ ∏ j : Fin 3, ‖(![δ, δ, u] j)‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
    convert! h.trans h' using 1
    simp only [Fin.prod_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ, Fin.prod_univ_zero,
      mul_one, pow_two]
    ring
  have h := scalar_affine_remainder hg hb
  have h1 : iteratedDeriv 1 g 0 = flowHessian t x δ u i := by
    change iteratedDeriv 1 (fun r => q (x + r • δ)) 0 = _
    rw [hd, iteratedFDeriv_one_apply]
    simp only [zero_smul, add_zero]
    rw [fderiv_fderiv_apply_eq_second (hf 2)]
    exact (flowHessian_coordinate t x δ u i).symm
  have hm (y : Space) : q y = flowDerivative t y u i := by
    have hh := coverFlow_first_coordinate t y u i
    simpa only [iteratedFDeriv_one_apply] using! hh
  rw [h1] at h
  change |flowDerivative t (x + δ) u i - flowDerivative t x u i - flowHessian t x δ u i| ≤ _
  simpa only [g, one_smul, zero_smul, add_zero, hm, mul_div_right_comm] using! h

/-- The derivative predictor retains the Hessian coupling between the
linear source displacement and the selected linear source direction.
All couplings involving their residual parts remain in the bound. -/
theorem flowDerivative_quadratic_source_error (x l w a b : Space) {t : ℝ} (ht : |t| < 1 / 2) :
    ‖flowDerivative t (x + (l + w)) (a + b) - flowDerivative t x (a + b) - flowHessian t x l a‖ ≤
      thirdSpatialMajorant (2 * |t|) / 2 * (‖l + w‖ ^ 2 * ‖a + b‖) +
        TimeTaylor.secondTail 0 (2 * |t|) * (‖w‖ * ‖a‖ + ‖l + w‖ * ‖b‖) := by
  have he : flowHessian t x (l + w) (a + b) =
      flowHessian t x l a + flowHessian t x w a + flowHessian t x (l + w) b := by
    simp only [flowHessian, map_add, add_apply]
  have hid : flowDerivative t (x + (l + w)) (a + b) - flowDerivative t x (a + b) - flowHessian t x l a =
      (flowDerivative t (x + (l + w)) (a + b) - flowDerivative t x (a + b) -
        flowHessian t x (l + w) (a + b)) + flowHessian t x w a + flowHessian t x (l + w) b := by
    rw [he]
    abel
  rw [hid]
  calc
    _ ≤ (‖flowDerivative t (x + (l + w)) (a + b) - flowDerivative t x (a + b) -
        flowHessian t x (l + w) (a + b)‖ + ‖flowHessian t x w a‖) + ‖flowHessian t x (l + w) b‖ :=
      (norm_add_le _ _).trans (add_le_add (norm_add_le _ _) le_rfl)
    _ ≤ (thirdSpatialMajorant (2 * |t|) / 2 * (‖l + w‖ ^ 2 * ‖a + b‖) +
          TimeTaylor.secondTail 0 (2 * |t|) * (‖w‖ * ‖a‖)) +
          TimeTaylor.secondTail 0 (2 * |t|) * (‖l + w‖ * ‖b‖) :=
      add_le_add (add_le_add (flowDerivative_quadratic_error x (l + w) (a + b) ht)
        (flowHessian_supNorm_le x w a ht)) (flowHessian_supNorm_le x (l + w) b ht)
    _ = _ := by ring

namespace RationalQuadraticBounds

def derivativeQuadraticPad (T : RationalInterval) (D U : JetChecker.Box) : ℚ :=
  thirdRadius T / 2 * (VariationalChecker.boxMagnitude D ^ 2 * VariationalChecker.boxMagnitude U)

theorem derivative_quadratic_error_le {T : RationalInterval}
    (hT : TrigInterval.magnitude T < 1 / 2) {t : ℝ} (ht : t ∈ T) (x : Space)
    {D U : JetChecker.Box} {δ u : Space} (hδ : ∀ i, δ i ∈ D i) (hu : ∀ i, u i ∈ U i) :
    ‖flowDerivative t (x + δ) u - flowDerivative t x u - flowHessian t x δ u‖ ≤
      (derivativeQuadraticPad T D U : ℝ) := by
  apply (flowDerivative_quadratic_error x δ u
    ((TrigInterval.abs_le_magnitude ht).trans_lt (magnitude_cast_lt hT))).trans
  unfold derivativeQuadraticPad
  push_cast
  have hc : (0 : ℝ) ≤ thirdRadius T := Rat.cast_nonneg.mpr (thirdRadius_nonneg hT)
  exact mul_le_mul (div_le_div_of_nonneg_right (third_le hT ht) (by norm_num))
    (mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) (VariationalChecker.norm_le_boxMagnitude hδ) 2)
      (VariationalChecker.norm_le_boxMagnitude hu) (norm_nonneg _) (by positivity))
    (by positivity) (by positivity)

def derivativeSourcePad (T : RationalInterval) (D U W A B : JetChecker.Box) : ℚ :=
  thirdRadius T / 2 * (VariationalChecker.boxMagnitude D ^ 2 * VariationalChecker.boxMagnitude U) +
    secondRadius T * (VariationalChecker.boxMagnitude W * VariationalChecker.boxMagnitude A +
      VariationalChecker.boxMagnitude D * VariationalChecker.boxMagnitude B)

theorem derivative_source_error_le {T : RationalInterval}
    (hT : TrigInterval.magnitude T < 1 / 2) {t : ℝ} (ht : t ∈ T) (x l w a b : Space)
    {D U W A B : JetChecker.Box} (hD : ∀ i, (l + w) i ∈ D i) (hU : ∀ i, (a + b) i ∈ U i)
    (hW : ∀ i, w i ∈ W i) (hA : ∀ i, a i ∈ A i) (hB : ∀ i, b i ∈ B i) :
    ‖flowDerivative t (x + (l + w)) (a + b) - flowDerivative t x (a + b) - flowHessian t x l a‖ ≤
      (derivativeSourcePad T D U W A B : ℝ) := by
  apply (flowDerivative_quadratic_source_error x l w a b
    ((TrigInterval.abs_le_magnitude ht).trans_lt (magnitude_cast_lt hT))).trans
  have hd := VariationalChecker.norm_le_boxMagnitude hD
  have hu := VariationalChecker.norm_le_boxMagnitude hU
  have hw := VariationalChecker.norm_le_boxMagnitude hW
  have ha := VariationalChecker.norm_le_boxMagnitude hA
  have hb := VariationalChecker.norm_le_boxMagnitude hB
  have hc : (0 : ℝ) ≤ thirdRadius T := Rat.cast_nonneg.mpr (thirdRadius_nonneg hT)
  have hs : (0 : ℝ) ≤ secondRadius T := Rat.cast_nonneg.mpr (secondRadius_nonneg T)
  have hd0 : (0 : ℝ) ≤ VariationalChecker.boxMagnitude D :=
    Rat.cast_nonneg.mpr (VariationalChecker.boxMagnitude_nonneg D)
  have hw0 : (0 : ℝ) ≤ VariationalChecker.boxMagnitude W :=
    Rat.cast_nonneg.mpr (VariationalChecker.boxMagnitude_nonneg W)
  unfold derivativeSourcePad
  push_cast
  apply add_le_add
  · exact mul_le_mul (div_le_div_of_nonneg_right (third_le hT ht) (by norm_num))
      (mul_le_mul (pow_le_pow_left₀ (norm_nonneg _) hd 2) hu (norm_nonneg _) (by positivity))
      (by positivity) (by positivity)
  · exact mul_le_mul (second_le hT ht)
      (add_le_add (mul_le_mul hw ha (norm_nonneg _) hw0) (mul_le_mul hd hb (norm_nonneg _) hd0))
      (by positivity) hs

end RationalQuadraticBounds
end ABCFlow
