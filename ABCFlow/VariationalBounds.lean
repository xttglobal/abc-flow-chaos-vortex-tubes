/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VariationalODE

/-!
# Euclidean bounds for the actual variational flow

The norm here is explicitly Euclidean, rather than `Space`'s sup norm.
The proved sharp field-Jacobian bound gives the exponent `sqrt 2`.
-/

set_option autoImplicit false

namespace ABCFlow

open Set

/-- A two-sided Grönwall estimate, with absolute physical time. -/
theorem norm_le_exp_abs_of_hasDerivAt
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f f' : ℝ → E} {K δ : ℝ}
    (hf : ∀ t, HasDerivAt f (f' t) t) (h0 : ‖f 0‖ ≤ δ)
    (hb : ∀ t, ‖f' t‖ ≤ K * ‖f t‖) (t : ℝ) :
    ‖f t‖ ≤ δ * Real.exp (K * |t|) := by
  have hpos {g g' : ℝ → E} (hg : ∀ s, HasDerivAt g (g' s) s)
      (hg0 : ‖g 0‖ ≤ δ) (hgb : ∀ s, ‖g' s‖ ≤ K * ‖g s‖)
      {T : ℝ} (hT : 0 ≤ T) : ‖g T‖ ≤ δ * Real.exp (K * T) := by
    have h := norm_le_gronwallBound_of_norm_deriv_right_le
      (a := 0) (b := T) (ε := 0)
      (HasDerivAt.continuousOn (fun s _ => hg s))
      (fun s _ => (hg s).hasDerivWithinAt) hg0 (fun s _ => by simpa using hgb s)
      T ⟨hT, le_rfl⟩
    simpa only [gronwallBound_ε0, sub_zero] using h
  rcases le_total 0 t with ht | ht
  · simpa only [abs_of_nonneg ht] using hpos hf h0 hb ht
  · have hg (s : ℝ) : HasDerivAt (fun r => f (-r)) (-f' (-s)) s := by
      simpa using! (hf (-s)).scomp s (h := fun r : ℝ => -r) (hasDerivAt_id s).neg
    have h := hpos hg (by simpa using h0) (fun s => by simpa using hb (-s)) (neg_nonneg.mpr ht)
    simpa only [neg_neg, abs_of_nonpos ht] using h

/-- The actual first variational solution obeys the sharp Euclidean
growth exponent at every physical time. -/
theorem flowDerivative_euclideanNorm_le (x u : Space) (t : ℝ) :
    euclideanNorm (flowDerivative t x u) ≤
      Real.exp (Real.sqrt 2 * |t|) * euclideanNorm u := by
  let L : Space →L[ℝ] EuclideanSpace ℝ (Fin 3) :=
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 3 => ℝ)).symm
  have hd (s : ℝ) : HasDerivAt (fun r => L (flowDerivative r x u))
      (L (jacobian (coverFlow s x) (flowDerivative s x u))) s :=
    L.hasFDerivAt.comp_hasDerivAt s (flowDerivative_apply_hasDerivAt x u s)
  have h := norm_le_exp_abs_of_hasDerivAt hd (δ := euclideanNorm u)
    (by simp [L, euclideanNorm])
    (fun s => jacobian_euclideanNorm_le (coverFlow s x) (flowDerivative s x u)) t
  simpa only [L, PiLp.continuousLinearEquiv_symm_apply, euclideanNorm, mul_comm] using! h

end ABCFlow
