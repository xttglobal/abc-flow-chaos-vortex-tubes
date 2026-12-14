/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CurvatureBounds

/-!
# Sound affine transport and derivative variation bounds

The affine image uses the derivative at its centre and a proved quadratic
pad for the whole finite offset. The set derivative also includes the
variation away from that centre.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

private theorem norm_curve_affine_error
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {g g' g'' : ℝ → E} {C : ℝ}
    (hg : ∀ s, HasDerivAt g (g' s) s) (hg' : ∀ s, HasDerivAt g' (g'' s) s)
    (hb : ∀ s ∈ Ico (0 : ℝ) 1, ‖g'' s‖ ≤ C) :
    ‖g 1 - g 0 - g' 0‖ ≤ C / 2 := by
  have hvar : ∀ s ∈ Icc (0 : ℝ) 1, ‖g' s - g' 0‖ ≤ C * s := by
    simpa only [sub_zero] using norm_image_sub_le_of_norm_deriv_right_le_segment
      (HasDerivAt.continuousOn (fun s _ => hg' s))
      (fun s _ => (hg' s).hasDerivWithinAt) hb
  have hR (s : ℝ) : HasDerivAt (fun r => g r - g 0 - r • g' 0) (g' s - g' 0) s := by
    simpa only [Pi.sub_apply, id_eq, one_smul] using!
      ((hg s).sub_const (g 0)).sub ((hasDerivAt_id s).smul_const (g' 0))
  have hB (s : ℝ) : HasDerivAt (fun r => C / 2 * r ^ 2) (C * s) s := by
    convert! (((hasDerivAt_id s).pow 2).const_mul (C / 2)) using 1
    simp only [id_eq]
    ring
  have h := image_norm_le_of_norm_deriv_right_le_deriv_boundary
    (HasDerivAt.continuousOn (fun s _ => hR s))
    (fun s _ => (hR s).hasDerivWithinAt) (a := 0) (b := 1)
    (by simp : ‖g 0 - g 0 - (0 : ℝ) • g' 0‖ ≤ C / 2 * 0 ^ 2)
    hB (fun s hs => hvar s (Ico_subset_Icc_self hs)) (x := 1) ⟨by norm_num, le_rfl⟩
  simpa only [one_smul, one_pow, mul_one] using h

private theorem affine_path_hasDerivAt (x δ : Space) (s : ℝ) :
    HasDerivAt (fun r : ℝ => x + r • δ) δ s := by
  simpa only [Pi.add_apply, id_eq, zero_add, one_smul] using!
    (hasDerivAt_const s x).add ((hasDerivAt_id s).smul_const δ)

private theorem flowDerivative_path_hasDerivAt (t : ℝ) (x δ u : Space) (s : ℝ) :
    HasDerivAt (fun r : ℝ => flowDerivative t (x + r • δ) u)
      (flowHessian t (x + s • δ) δ u) s := by
  have h := ((flowDerivative_contDiff_spatial t 1).differentiable (by simp)
    (x + s • δ)).hasFDerivAt.clm_apply (hasFDerivAt_const u (x + s • δ))
  have h' := h.comp_hasDerivAt s (affine_path_hasDerivAt x δ s)
  simpa only [ContinuousLinearMap.comp_zero, zero_add, ContinuousLinearMap.flip_apply,
    flowHessian] using! h'

/-- A finite offset is transported by the centre derivative plus the
Euclidean quadratic curvature pad. -/
theorem coverFlow_affine_error (t : ℝ) (x δ : Space) :
    euclideanNorm (coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ) ≤
      curvatureMajorant (Real.sqrt 2) |t| / 2 * euclideanNorm δ ^ 2 := by
  let L : Space →L[ℝ] EuclideanSpace ℝ (Fin 3) :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hg (s : ℝ) : HasDerivAt (fun r => L (coverFlow t (x + r • δ)))
      (L (flowDerivative t (x + s • δ) δ)) s :=
    L.hasFDerivAt.comp_hasDerivAt s
      ((coverFlow_differentiable t (x + s • δ)).hasFDerivAt.comp_hasDerivAt s
        (affine_path_hasDerivAt x δ s))
  have hg' (s : ℝ) : HasDerivAt (fun r => L (flowDerivative t (x + r • δ) δ))
      (L (flowHessian t (x + s • δ) δ δ)) s :=
    L.hasFDerivAt.comp_hasDerivAt s (flowDerivative_path_hasDerivAt t x δ δ s)
  have h := norm_curve_affine_error hg hg'
    (fun s _ => flowHessian_euclideanNorm_le (x + s • δ) δ δ t)
  simp only [one_smul, zero_smul, add_zero, ← map_sub] at h
  change euclideanNorm (coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ) ≤
    curvatureMajorant (Real.sqrt 2) |t| * (euclideanNorm δ * euclideanNorm δ) / 2 at h
  convert h using 1
  ring

/-- Whole-set derivative transport must include the change in the local
derivative across the finite offset. -/
theorem flowDerivative_offset_euclideanNorm_le (t : ℝ) (x δ u : Space) :
    euclideanNorm (flowDerivative t (x + δ) u - flowDerivative t x u) ≤
      curvatureMajorant (Real.sqrt 2) |t| * (euclideanNorm δ * euclideanNorm u) := by
  let L : Space →L[ℝ] EuclideanSpace ℝ (Fin 3) :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hd (s : ℝ) : HasDerivAt (fun r => L (flowDerivative t (x + r • δ) u))
      (L (flowHessian t (x + s • δ) δ u)) s :=
    L.hasFDerivAt.comp_hasDerivAt s (flowDerivative_path_hasDerivAt t x δ u s)
  have h := norm_image_sub_le_of_norm_deriv_right_le_segment
    (HasDerivAt.continuousOn (fun s _ => hd s))
    (fun s _ => (hd s).hasDerivWithinAt)
    (a := 0) (b := 1) (fun s _ => flowHessian_euclideanNorm_le (x + s • δ) δ u t)
    1 ⟨by norm_num, le_rfl⟩
  simpa only [one_smul, zero_smul, add_zero, sub_zero, mul_one, ← map_sub,
    L, PiLp.continuousLinearEquiv_symm_apply, euclideanNorm] using! h

end ABCFlow
