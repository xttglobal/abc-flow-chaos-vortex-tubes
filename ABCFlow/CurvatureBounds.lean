/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.SecondVariationalODE
import ABCFlow.VariationalBounds

/-!
# Euclidean curvature of the actual physical-time flow
-/

set_option autoImplicit false

namespace ABCFlow

open Filter Set
open scoped Topology

noncomputable def curvatureMajorant (K t : ℝ) : ℝ :=
  (Real.exp (2 * K * t) - Real.exp (K * t)) / K

@[simp] theorem curvatureMajorant_zero (K : ℝ) : curvatureMajorant K 0 = 0 := by
  simp [curvatureMajorant]

theorem curvatureMajorant_hasDerivAt {K : ℝ} (hK : K ≠ 0) (t : ℝ) :
    HasDerivAt (curvatureMajorant K)
      (K * curvatureMajorant K t + Real.exp (2 * K * t)) t := by
  have h₁ := (((hasDerivAt_id t).const_mul (2 * K)).exp).sub
    (((hasDerivAt_id t).const_mul K).exp)
  convert! h₁.div_const K using 1
  simp only [curvatureMajorant, id_eq, mul_one]
  field_simp
  ring

/-- Grönwall comparison for the exponential forcing in the second
variational equation. -/
theorem norm_le_curvatureMajorant_of_hasDerivAt
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f f' : ℝ → E} {K C T : ℝ} (hK : K ≠ 0) (hT : 0 ≤ T)
    (hf : ∀ t, HasDerivAt f (f' t) t) (h0 : f 0 = 0)
    (hb : ∀ t ∈ Ico 0 T, ‖f' t‖ ≤ K * ‖f t‖ + C * Real.exp (2 * K * t)) :
    ‖f T‖ ≤ C * curvatureMajorant K T := by
  let B : ℝ → ℝ → ℝ := fun ε t =>
    (C + ε) * curvatureMajorant K t + ε * Real.exp (K * t)
  have hd (ε t : ℝ) : HasDerivAt (B ε)
      (K * B ε t + (C + ε) * Real.exp (2 * K * t)) t := by
    have h := ((curvatureMajorant_hasDerivAt hK t).const_mul (C + ε)).add
      ((((hasDerivAt_id t).const_mul K).exp).const_mul ε)
    convert! h using 1
    simp only [B, id_eq, mul_one]
    ring
  have hε (ε : ℝ) (hε : 0 < ε) : ‖f T‖ ≤ B ε T := by
    apply image_norm_le_of_norm_deriv_right_lt_deriv_boundary
      (HasDerivAt.continuousOn (fun t _ => hf t))
      (fun t _ => (hf t).hasDerivWithinAt)
      (a := 0) (b := T) (B := B ε)
      (by simpa only [h0, norm_zero, B, curvatureMajorant_zero, mul_zero, zero_add,
        Real.exp_zero, mul_one] using hε.le) (hd ε) ?_ ⟨hT, le_rfl⟩
    intro s hs he
    have h := hb s hs
    rw [he] at h
    have hp := mul_pos hε (Real.exp_pos (2 * K * s))
    nlinarith
  have hlim : Tendsto (fun ε => B ε T) (𝓝[>] 0) (𝓝 (C * curvatureMajorant K T)) := by
    have hc : Continuous (fun ε => B ε T) := by unfold B; fun_prop
    simpa only [B, add_zero, zero_mul, add_zero] using
      (hc.continuousAt (x := 0)).tendsto.mono_left nhdsWithin_le_nhds
  exact ge_of_tendsto hlim (by
    filter_upwards [self_mem_nhdsWithin] with ε hεpos
    exact hε ε hεpos)

theorem norm_le_curvatureMajorant_abs_of_hasDerivAt
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f f' : ℝ → E} {K C : ℝ} (hK : K ≠ 0)
    (hf : ∀ t, HasDerivAt f (f' t) t) (h0 : f 0 = 0)
    (hb : ∀ t, ‖f' t‖ ≤ K * ‖f t‖ + C * Real.exp (2 * K * |t|)) (t : ℝ) :
    ‖f t‖ ≤ C * curvatureMajorant K |t| := by
  rcases le_total 0 t with ht | ht
  · rw [abs_of_nonneg ht]
    apply norm_le_curvatureMajorant_of_hasDerivAt hK ht hf h0
    intro s hs
    simpa only [abs_of_nonneg hs.1] using hb s
  · have hg (s : ℝ) : HasDerivAt (fun r => f (-r)) (-f' (-s)) s := by
      simpa using! (hf (-s)).scomp s (h := fun r : ℝ => -r) (hasDerivAt_id s).neg
    have h := norm_le_curvatureMajorant_of_hasDerivAt hK (neg_nonneg.mpr ht) hg
      (by simpa using h0) (fun s hs => by
        simpa only [norm_neg, abs_neg, abs_of_nonneg hs.1] using hb (-s))
    simpa only [neg_neg, abs_of_nonpos ht] using h

/-- The sharp field bounds yield the curvature expression used in affine
transport, for the actual second spatial derivative. -/
theorem flowHessian_euclideanNorm_le (x u v : Space) (t : ℝ) :
    euclideanNorm (flowHessian t x u v) ≤
      curvatureMajorant (Real.sqrt 2) |t| * (euclideanNorm u * euclideanNorm v) := by
  let L : Space →L[ℝ] EuclideanSpace ℝ (Fin 3) :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hd (s : ℝ) : HasDerivAt (fun r => L (flowHessian r x u v))
      (L (jacobian (coverFlow s x) (flowHessian s x u v) +
        hessian (coverFlow s x) (flowDerivative s x u) (flowDerivative s x v))) s :=
    L.hasFDerivAt.comp_hasDerivAt s (flowHessian_hasDerivAt x u v s)
  have h := norm_le_curvatureMajorant_abs_of_hasDerivAt (K := Real.sqrt 2)
    (C := euclideanNorm u * euclideanNorm v) (by positivity) hd
    (by simp) ?_ t
  · simpa only [L, PiLp.continuousLinearEquiv_symm_apply, euclideanNorm, mul_comm] using! h
  · intro s
    rw [map_add]
    apply (norm_add_le _ _).trans
    have hM := mul_le_mul (flowDerivative_euclideanNorm_le x u s)
      (flowDerivative_euclideanNorm_le x v s) (euclideanNorm_nonneg _)
      (mul_nonneg (Real.exp_pos _).le (euclideanNorm_nonneg _))
    have hH := (hessian_euclideanNorm_le (coverFlow s x)
      (flowDerivative s x u) (flowDerivative s x v)).trans hM
    have he : (Real.exp (Real.sqrt 2 * |s|) * euclideanNorm u) *
        (Real.exp (Real.sqrt 2 * |s|) * euclideanNorm v) =
          (euclideanNorm u * euclideanNorm v) * Real.exp (2 * Real.sqrt 2 * |s|) := by
      rw [show 2 * Real.sqrt 2 * |s| = Real.sqrt 2 * |s| + Real.sqrt 2 * |s| by ring, Real.exp_add]
      ring
    rw [he] at hH
    exact add_le_add (jacobian_euclideanNorm_le (coverFlow s x) (flowHessian s x u v)) hH

end ABCFlow
