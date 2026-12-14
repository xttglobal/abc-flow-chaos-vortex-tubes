/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JointFlow
import ABCFlow.VariationalTaylor
import ABCFlow.Differential

/-!
# The first variational equation for the actual spatial derivative

The differentiated Taylor remainder proves the time derivative at zero.
The differentiated flow composition law transports it to arbitrary times.
Thus the variational unknown is the derivative of the actual flow, rather
than an independently defined matrix solution.
-/

set_option autoImplicit false

namespace ABCFlow

open Filter
open scoped Topology

noncomputable def flowDerivative (t : ℝ) (x : Space) : Space →L[ℝ] Space :=
  fderiv ℝ (coverFlow t) x

@[simp] theorem flowDerivative_zero (x : Space) :
    flowDerivative 0 x = ContinuousLinearMap.id ℝ Space := by
  simp [flowDerivative]

theorem flowDerivative_add (s t : ℝ) (x : Space) :
    flowDerivative (s + t) x =
      (flowDerivative s (coverFlow t x)).comp (flowDerivative t x) := by
  unfold flowDerivative
  have he : coverFlow (s + t) = coverFlow s ∘ coverFlow t := funext fun y => Flow.map_add _ _ _ _
  rw [he, fderiv_comp x (coverFlow_differentiable s _) (coverFlow_differentiable t x)]

theorem flowDerivative_continuous : Continuous (fun p : ℝ × Space => flowDerivative p.1 p.2) :=
  coverFlow_fderiv_continuous_joint

private theorem field_coordinate_fderiv (x : Space) (i : Fin 3) :
    fderiv ℝ (fun y => field y i) x = (ContinuousLinearMap.proj i).comp (jacobian x) := by
  simpa only [Function.comp_apply] using!
    ((hasFDerivAt_apply i (field x)).comp x (field_hasFDerivAt x)).fderiv

theorem flowDerivative_linear_error (x : Space) {t : ℝ} (ht : |t| < 1 / 2) :
    ‖flowDerivative t x - ContinuousLinearMap.id ℝ Space - t • jacobian x‖ ≤
      (2 * |t|) ^ 2 / (1 - 2 * |t|) := by
  have hden : 0 < 1 - 2 * |t| := by linarith
  apply ContinuousLinearMap.opNorm_le_bound _ (by positivity)
  intro u
  apply (pi_norm_le_iff_of_nonneg (by positivity)).mpr
  intro i
  have h := TimeTaylor.coverFlow_fderiv_apply_error 1 x u i ht
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add,
    TimeTaylor.coefficient_zero, TimeTaylor.coefficient_one,
    (hasFDerivAt_apply i x).fderiv, field_coordinate_fderiv,
    ContinuousLinearMap.proj_apply, ContinuousLinearMap.comp_apply,
    pow_zero, pow_one, one_mul] at h
  simpa only [flowDerivative, sub_apply, add_apply, ContinuousLinearMap.id_apply,
    smul_apply, Pi.sub_apply, Pi.add_apply, Pi.smul_apply, smul_eq_mul,
    Real.norm_eq_abs, sub_sub] using h

private theorem flowDerivative_quadratic_error (x : Space) {t : ℝ} (ht : |t| < 1 / 4) :
    ‖flowDerivative t x - ContinuousLinearMap.id ℝ Space - t • jacobian x‖ ≤ 8 * |t| ^ 2 := by
  apply (flowDerivative_linear_error x (by linarith)).trans
  have hd : 0 < 1 - 2 * |t| := by linarith
  rw [div_le_iff₀ hd]
  have h := mul_le_mul_of_nonneg_left (show (1 / 2 : ℝ) ≤ 1 - 2 * |t| by linarith)
    (show 0 ≤ 8 * |t| ^ 2 by positivity)
  nlinarith

/-- A uniform quadratic remainder identifies the derivative at time zero. -/
theorem hasDerivAt_zero_of_quadratic_remainder
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {f : ℝ → E} {v : E} {C R : ℝ} (hR : 0 < R)
    (hf : ∀ t : ℝ, |t| < R → ‖f t - f 0 - t • v‖ ≤ C * |t| ^ 2) :
    HasDerivAt f v 0 := by
  rw [hasDerivAt_iff_tendsto]
  simp only [sub_zero, Real.norm_eq_abs]
  have hlim : Tendsto (fun t : ℝ => C * |t|) (𝓝 0) (𝓝 0) := by
    simpa using (continuous_abs.continuousAt.tendsto (x := (0 : ℝ))).const_mul C
  apply squeeze_zero' (Eventually.of_forall fun t => by positivity) _ hlim
  have hnh : {t : ℝ | |t| < R} ∈ 𝓝 0 :=
    (isOpen_lt continuous_abs continuous_const).mem_nhds (by simpa using hR)
  filter_upwards [hnh] with t ht
  calc
    _ ≤ |t|⁻¹ * (C * |t| ^ 2) :=
      mul_le_mul_of_nonneg_left (hf t ht) (by positivity)
    _ = C * |t| := by
      by_cases hz : t = 0
      · simp [hz]
      · field_simp

theorem flowDerivative_hasDerivAt_zero (x : Space) :
    HasDerivAt (fun t => flowDerivative t x) (jacobian x) 0 := by
  apply hasDerivAt_zero_of_quadratic_remainder (C := 8) (R := 1 / 4) (by norm_num)
  intro t ht
  simpa only [flowDerivative_zero] using flowDerivative_quadratic_error x ht

/-- The actual spatial derivative solves the first variational ODE at
every positive and negative physical time. -/
theorem flowDerivative_hasDerivAt (x : Space) (t : ℝ) :
    HasDerivAt (fun s => flowDerivative s x)
      ((jacobian (coverFlow t x)).comp (flowDerivative t x)) t := by
  have h := (flowDerivative_hasDerivAt_zero (coverFlow t x)).clm_comp
    (hasDerivAt_const (0 : ℝ) (flowDerivative t x))
  simp only [ContinuousLinearMap.comp_zero, add_zero] at h
  have h' : HasDerivAt (fun s => (flowDerivative s (coverFlow t x)).comp (flowDerivative t x))
      ((jacobian (coverFlow t x)).comp (flowDerivative t x)) (t - t) := by simpa using h
  have h'' := h'.comp_sub_const t t
  have he : (fun s => (flowDerivative (s - t) (coverFlow t x)).comp (flowDerivative t x)) =
      (fun s => flowDerivative s x) := by
    funext s
    rw [← flowDerivative_add, sub_add_cancel]
  rwa [he] at h''

theorem flowDerivative_apply_hasDerivAt (x u : Space) (t : ℝ) :
    HasDerivAt (fun s => flowDerivative s x u)
      (jacobian (coverFlow t x) (flowDerivative t x u)) t := by
  simpa using (flowDerivative_hasDerivAt x t).clm_apply (hasDerivAt_const t u)

end ABCFlow
