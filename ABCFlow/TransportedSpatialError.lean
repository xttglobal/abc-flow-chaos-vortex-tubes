/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CubicSpatialError
import ABCFlow.TransportedVariationalTaylor
import ABCFlow.AffineFrameBounds
import ABCFlow.QuadraticEnclosure

/-! Full spatial-offset errors for transported quadratic/cubic source jets.
Every incoming vector is kept fixed while the base point changes. The full
source displacement, including persistent and remainder parts, is required.
The row bound uses the coordinate sup norm, not a Euclidean substitution. -/

set_option autoImplicit false

namespace ABCFlow

theorem flowDerivative_spatial_error_sup (x δ u : Space)
    {t : ℝ} (ht : |t| < 1/2) :
    ‖flowDerivative t (x+δ) u - flowDerivative t x u‖ ≤
      TimeTaylor.secondTail 0 (2*|t|) * (‖δ‖*‖u‖) := by
  have hB := TimeTaylor.secondTail_nonneg 0 (show 0 ≤ 2*|t| by positivity)
    (show 2*|t| < 1 by linarith)
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  have hf : ContDiff ℝ 2 (fun y => coverFlow t y i) :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp (coverFlow_contDiff_spatial t 2)
  have hd : Differentiable ℝ (iteratedFDeriv ℝ 1 (fun y => coverFlow t y i)) :=
    hf.differentiable_iteratedFDeriv (by norm_num)
  have hm := Convex.norm_image_sub_le_of_norm_fderiv_le
    (s := Set.univ) (fun y _ => hd y)
    (fun y _ => by
      rw [norm_fderiv_iteratedFDeriv]
      exact coverFlow_second_coordinate_norm_le y i ht)
    convex_univ (Set.mem_univ x) (Set.mem_univ (x+δ))
  have h := (iteratedFDeriv ℝ 1 (fun y => coverFlow t y i) (x+δ) -
    iteratedFDeriv ℝ 1 (fun y => coverFlow t y i) x).le_opNorm (fun _ : Fin 1 => u)
  have hb := mul_le_mul_of_nonneg_right hm
    (show 0 ≤ ∏ _ : Fin 1, ‖u‖ from Finset.prod_nonneg fun _ _ => norm_nonneg _)
  simpa only [sub_apply, ← coverFlow_first_coordinate, Pi.sub_apply,
    Fin.prod_univ_succ, Matrix.cons_val_zero, Matrix.cons_val_succ,
    Fin.prod_univ_zero, mul_one, add_sub_cancel_left, mul_assoc] using h.trans hb

theorem rationalRow_sup_abs_le (a : RationalVector) (v : Space) :
    |rationalRow a v| ≤ (rowMagnitude a : ℝ) * ‖v‖ := by
  rw [rationalRow_apply]
  calc
    _ ≤ ∑ i, |(a i : ℝ)*v i| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, |(a i : ℝ)| * ‖v‖ := by
      apply Finset.sum_le_sum
      intro i _
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (norm_le_pi_norm v i) (abs_nonneg _)
    _ = _ := by simp [rowMagnitude, Finset.sum_mul]

namespace TimeTaylor

theorem transportedSecondImage_spatial_error (x δ u v z : Space)
    {t : ℝ} (ht : |t| < 1/2) :
    ‖transportedSecondImage t (x+δ) u v z - transportedSecondImage t x u v z‖ ≤
      ‖δ‖ * (thirdSpatialMajorant (2*|t|) * (‖u‖*‖v‖) +
        secondTail 0 (2*|t|) * ‖z‖) := by
  have h2 := flowHessian_spatial_error x δ u v ht
  have h1 := flowDerivative_spatial_error_sup x δ z ht
  have he : transportedSecondImage t (x+δ) u v z - transportedSecondImage t x u v z =
      (flowHessian t (x+δ) u v - flowHessian t x u v) +
        (flowDerivative t (x+δ) z - flowDerivative t x z) := by
    unfold transportedSecondImage
    abel
  rw [he]
  exact ((norm_add_le _ _).trans (add_le_add h2 h1)).trans_eq (by ring)

private theorem norm_five_le (a b c d e : Space) :
    ‖a+b+c+d+e‖ ≤ ‖a‖+‖b‖+‖c‖+‖d‖+‖e‖ := by
  have h2 := norm_add_le a b
  have h3 := (norm_add_le (a+b) c).trans (add_le_add h2 le_rfl)
  have h4 := (norm_add_le (a+b+c) d).trans (add_le_add h3 le_rfl)
  exact (norm_add_le (a+b+c+d) e).trans (add_le_add h4 le_rfl)

theorem transportedThirdImage_spatial_error (x δ u v w huv huw hvw q : Space)
    {t : ℝ} (ht : |t| < 1/2) :
    ‖transportedThirdImage t (x+δ) u v w huv huw hvw q -
      transportedThirdImage t x u v w huv huw hvw q‖ ≤
      ‖δ‖ * (fourthSpatialMajorant (2*|t|) * (‖u‖*(‖v‖*‖w‖)) +
        thirdSpatialMajorant (2*|t|) * (‖huv‖*‖w‖ + ‖v‖*‖huw‖ + ‖u‖*‖hvw‖) +
        secondTail 0 (2*|t|) * ‖q‖) := by
  have h3 := flowThirdDerivative_spatial_error x δ u v w ht
  have h21 := flowHessian_spatial_error x δ huv w ht
  have h22 := flowHessian_spatial_error x δ v huw ht
  have h23 := flowHessian_spatial_error x δ u hvw ht
  have h1 := flowDerivative_spatial_error_sup x δ q ht
  have he : transportedThirdImage t (x+δ) u v w huv huw hvw q -
      transportedThirdImage t x u v w huv huw hvw q =
      (flowThirdDerivative t (x+δ) u v w - flowThirdDerivative t x u v w) +
      (flowHessian t (x+δ) huv w - flowHessian t x huv w) +
      (flowHessian t (x+δ) v huw - flowHessian t x v huw) +
      (flowHessian t (x+δ) u hvw - flowHessian t x u hvw) +
      (flowDerivative t (x+δ) q - flowDerivative t x q) := by
    unfold transportedThirdImage
    abel
  rw [he]
  exact ((norm_five_le _ _ _ _ _).trans
    (add_le_add (add_le_add (add_le_add (add_le_add h3 h21) h22) h23) h1)).trans_eq (by ring)

/-- Project the same actual vector difference before interval boxing. -/
theorem transportedSecondImage_projected_spatial_error (a : RationalVector) (x δ u v z : Space)
    {t : ℝ} (ht : |t| < 1/2) :
    |rationalRow a (transportedSecondImage t (x+δ) u v z) -
      rationalRow a (transportedSecondImage t x u v z)| ≤
      (rowMagnitude a : ℝ) * (‖δ‖ * (thirdSpatialMajorant (2*|t|) * (‖u‖*‖v‖) +
        secondTail 0 (2*|t|) * ‖z‖)) := by
  rw [← map_sub]
  exact (rationalRow_sup_abs_le a _).trans
    (mul_le_mul_of_nonneg_left (transportedSecondImage_spatial_error x δ u v z ht)
      (by exact_mod_cast rowMagnitude_nonneg a))

theorem transportedThirdImage_projected_spatial_error (a : RationalVector)
    (x δ u v w huv huw hvw q : Space) {t : ℝ} (ht : |t| < 1/2) :
    |rationalRow a (transportedThirdImage t (x+δ) u v w huv huw hvw q) -
      rationalRow a (transportedThirdImage t x u v w huv huw hvw q)| ≤
      (rowMagnitude a : ℝ) * (‖δ‖ * (fourthSpatialMajorant (2*|t|) * (‖u‖*(‖v‖*‖w‖)) +
        thirdSpatialMajorant (2*|t|) * (‖huv‖*‖w‖ + ‖v‖*‖huw‖ + ‖u‖*‖hvw‖) +
        secondTail 0 (2*|t|) * ‖q‖)) := by
  rw [← map_sub]
  exact (rationalRow_sup_abs_le a _).trans
    (mul_le_mul_of_nonneg_left (transportedThirdImage_spatial_error x δ u v w huv huw hvw q ht)
      (by exact_mod_cast rowMagnitude_nonneg a))

end TimeTaylor
end ABCFlow

