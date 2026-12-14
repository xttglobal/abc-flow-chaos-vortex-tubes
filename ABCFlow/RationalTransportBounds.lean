/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AffineEnclosure
import ABCFlow.VariationalChecker

/-!
# Computable rational curvature and affine remainder pads

For `0 ≤ t < 1/3`, the Euclidean curvature majorant is at most
`t/(1-3*t)`. Exact rational time and offset intervals therefore give
checked whole-offset pads without evaluating a floating-point exponential.
-/

set_option autoImplicit false

namespace ABCFlow

theorem curvatureMajorant_le_mul_exp {K : ℝ} (hK : 0 < K) (t : ℝ) :
    curvatureMajorant K t ≤ t * Real.exp (2 * K * t) := by
  have h := mul_le_mul_of_nonneg_left (Real.add_one_le_exp (-(K * t)))
    (Real.exp_pos (2 * K * t)).le
  have he : Real.exp (2 * K * t) * Real.exp (-(K * t)) = Real.exp (K * t) := by
    rw [← Real.exp_add]
    congr 1
    ring
  rw [he] at h
  unfold curvatureMajorant
  apply (div_le_iff₀ hK).mpr
  nlinarith

theorem curvatureMajorant_le_rational {t : ℝ} (ht0 : 0 ≤ t) (ht : t < 1 / 3) :
    curvatureMajorant (Real.sqrt 2) t ≤ t / (1 - 3 * t) := by
  have hK : Real.sqrt 2 ≤ 3 / 2 := by
    nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2), Real.sqrt_nonneg (2 : ℝ)]
  calc
    _ ≤ t * Real.exp (2 * Real.sqrt 2 * t) := curvatureMajorant_le_mul_exp (by positivity) t
    _ ≤ t * Real.exp (3 * t) := mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (by nlinarith)) ht0
    _ ≤ t * (1 / (1 - 3 * t)) := mul_le_mul_of_nonneg_left
      (Real.exp_bound_div_one_sub_of_interval (by positivity) (by linarith)) ht0
    _ = _ := by ring

namespace RationalTransportBounds

open JetChecker

def curvatureRadius (T : Interval) : ℚ :=
  TrigInterval.magnitude T / (1 - 3 * TrigInterval.magnitude T)

theorem curvatureRadius_nonneg {T : Interval} (hT : TrigInterval.magnitude T < 1 / 3) :
    0 ≤ curvatureRadius T :=
  div_nonneg (VariationalChecker.magnitude_nonneg T) (by linarith)

theorem curvature_le {T : Interval} (hT : TrigInterval.magnitude T < 1 / 3)
    {t : ℝ} (ht : t ∈ T) :
    curvatureMajorant (Real.sqrt 2) |t| ≤ (curvatureRadius T : ℝ) := by
  have hT' : (TrigInterval.magnitude T : ℝ) < 1 / 3 := by
    have hh : (TrigInterval.magnitude T : ℝ) < ((1 / 3 : ℚ) : ℝ) := Rat.cast_lt.mpr hT
    norm_num at hh ⊢
    exact hh
  have hb := TrigInterval.abs_le_magnitude ht
  apply (curvatureMajorant_le_rational (abs_nonneg t) (hb.trans_lt hT')).trans
  unfold curvatureRadius
  push_cast
  exact div_le_div₀ (by exact_mod_cast VariationalChecker.magnitude_nonneg T)
    hb (by linarith) (by linarith)

def boxSquaredMagnitude (D : Box) : ℚ :=
  TrigInterval.magnitude (D 0) ^ 2 + TrigInterval.magnitude (D 1) ^ 2 + TrigInterval.magnitude (D 2) ^ 2

theorem boxSquaredMagnitude_nonneg (D : Box) : 0 ≤ boxSquaredMagnitude D := by
  unfold boxSquaredMagnitude
  positivity

theorem euclideanNorm_sq_le {D : Box} {δ : Space} (hδ : ∀ i, δ i ∈ D i) :
    euclideanNorm δ ^ 2 ≤ (boxSquaredMagnitude D : ℝ) := by
  rw [euclideanNorm_sq]
  unfold sqNorm boxSquaredMagnitude
  push_cast
  have h (i : Fin 3) : δ i ^ 2 ≤ (TrigInterval.magnitude (D i) : ℝ) ^ 2 := by
    simpa only [sq_abs] using pow_le_pow_left₀ (abs_nonneg (δ i))
      (TrigInterval.abs_le_magnitude (hδ i)) 2
  exact add_le_add (add_le_add (h 0) (h 1)) (h 2)

theorem euclideanNorm_le {D : Box} {δ : Space} (hδ : ∀ i, δ i ∈ D i)
    {r : ℚ} (hr0 : 0 ≤ r) (hr : boxSquaredMagnitude D ≤ r ^ 2) : euclideanNorm δ ≤ (r : ℝ) := by
  have hr0' : (0 : ℝ) ≤ r := by exact_mod_cast hr0
  have hr' : (boxSquaredMagnitude D : ℝ) ≤ (r : ℝ) ^ 2 := by exact_mod_cast hr
  exact (sq_le_sq₀ (euclideanNorm_nonneg _) hr0').mp ((euclideanNorm_sq_le hδ).trans hr')

def affinePad (T : Interval) (D : Box) : ℚ := curvatureRadius T / 2 * boxSquaredMagnitude D

theorem affine_error_le {T : Interval} (hT : TrigInterval.magnitude T < 1 / 3)
    {t : ℝ} (ht : t ∈ T) (x : Space) {D : Box} {δ : Space} (hδ : ∀ i, δ i ∈ D i) :
    euclideanNorm (coverFlow t (x + δ) - coverFlow t x - flowDerivative t x δ) ≤
      (affinePad T D : ℝ) := by
  apply (coverFlow_affine_error t x δ).trans
  unfold affinePad
  push_cast
  have hc : (0 : ℝ) ≤ curvatureRadius T := by exact_mod_cast curvatureRadius_nonneg hT
  exact mul_le_mul (div_le_div_of_nonneg_right (curvature_le hT ht) (by norm_num))
    (euclideanNorm_sq_le hδ) (sq_nonneg _) (by positivity)

def derivativePad (T : Interval) (offsetRadius inputRadius : ℚ) : ℚ :=
  curvatureRadius T * (offsetRadius * inputRadius)

theorem derivative_error_le {T : Interval} (hT : TrigInterval.magnitude T < 1 / 3)
    {t : ℝ} (ht : t ∈ T) (x : Space) {D U : Box} {δ u : Space}
    (hδ : ∀ i, δ i ∈ D i) (hu : ∀ i, u i ∈ U i)
    {r s : ℚ} (hr0 : 0 ≤ r) (hr : boxSquaredMagnitude D ≤ r ^ 2)
    (hs0 : 0 ≤ s) (hs : boxSquaredMagnitude U ≤ s ^ 2) :
    euclideanNorm (flowDerivative t (x + δ) u - flowDerivative t x u) ≤
      (derivativePad T r s : ℝ) := by
  apply (flowDerivative_offset_euclideanNorm_le t x δ u).trans
  unfold derivativePad
  push_cast
  have hc : (0 : ℝ) ≤ curvatureRadius T := by exact_mod_cast curvatureRadius_nonneg hT
  have hr0' : (0 : ℝ) ≤ r := by exact_mod_cast hr0
  exact mul_le_mul (curvature_le hT ht)
    (mul_le_mul (euclideanNorm_le hδ hr0 hr) (euclideanNorm_le hu hs0 hs)
      (euclideanNorm_nonneg _) hr0')
    (mul_nonneg (euclideanNorm_nonneg _) (euclideanNorm_nonneg _)) hc

end RationalTransportBounds
end ABCFlow
