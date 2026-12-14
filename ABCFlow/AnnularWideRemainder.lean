/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularExtensionData
import ABCFlow.AnnularWideBandGeometry
import Mathlib.Analysis.Complex.Liouville

/-! Cauchy control of the actual angular remainder on closed comparison disks.
The same retained extension and annular lift are used at every real angle. -/
set_option autoImplicit false
noncomputable section
open Set

namespace ABCFlow.Annular

variable {K : ℂ → ℂ} {α τ : ℝ} (D : ExtensionData K α τ)

def ExtensionData.angularRemainder (t θ : ℝ) (z : ℂ) : ℂ :=
  (D.lift (t^2) ((θ : ℂ),z)).1 - (θ : ℂ) - (α : ℂ) -
    (τ : ℂ)*(t : ℂ)^4*z^2

theorem ExtensionData.angular_remainder_eq (t θ : ℝ) (z : ℂ) :
    D.angularRemainder t θ z =
      angleIncrement (plusFactor D.plus (polarPlus (α : ℂ)) (t^2) (θ : ℂ) z)
        (minusFactor D.minus (polarPlus (α : ℂ)) (t^2) (θ : ℂ) z) -
          (τ : ℂ)*(t : ℂ)^4*z^2 := by
  unfold angularRemainder lift annularLift
  ring

variable {t s : ℝ} (hs : 0 ≤ s) (ht : 0 < t) (ht1 : t ≤ 1)
variable (hdom : t^2*3*Real.exp s ≤ D.radius)
variable (hsmall : (|τ| * 3^2 + factorErrorBudget D.error (1/4) 3 s)*t^4 ≤ 1/2)
include hs ht ht1 hdom hsmall

theorem ExtensionData.wide_remainder_disk (θ : ℝ) {y : ℝ}
    (hy : y ∈ Icc (1/2 : ℝ) (5/2)) :
    AnalyticOnNhd ℂ (D.angularRemainder t θ) (Metric.closedBall (y : ℂ) (1/4)) ∧
      ∀ z ∈ Metric.closedBall (y : ℂ) (1/4),
        ‖D.angularRemainder t θ z‖ ≤ logErrorBudget τ D.error (1/4) 3 s*t^6 := by
  have hθ : |(θ : ℂ).im| ≤ s := by simpa only [Complex.ofReal_im,abs_zero] using hs
  have bounds : ∀ z ∈ Metric.closedBall (y : ℂ) (1/4),
      (1/4 : ℝ) ≤ ‖z‖ ∧ ‖z‖ ≤ 3 := by
    intro z hz
    exact wide_band_disk_norm_bounds hy.1 hy.2 (by
      simpa only [Metric.mem_closedBall,dist_eq_norm] using hz)
  constructor
  · intro z hz
    have hj := annularLift_analyticAt_of_factor_bounds
      D.plus_analytic D.minus_analytic D.plus_bound D.minus_bound D.error_nonneg
      ht ht1 (by norm_num : (0 : ℝ) < 1/4)
      (bounds z hz).1 (bounds z hz).2 hθ hdom hsmall
    have hp : AnalyticAt ℂ (fun w : ℂ => ((θ : ℂ),w)) z :=
      analyticAt_const.prod analyticAt_id
    have hf : AnalyticAt ℂ (fun w : ℂ => (D.lift (t^2) ((θ : ℂ),w)).1) z :=
      analyticAt_fst.comp (hj.comp hp)
    exact ((hf.sub analyticAt_const).sub analyticAt_const).sub
      (analyticAt_const.mul (analyticAt_id.pow 2))
  · intro z hz
    rw [D.angular_remainder_eq]
    exact (actual_scaled_log_coordinates D.plus_bound D.minus_bound D.error_nonneg
      ht ht1 (by norm_num : (0 : ℝ) < 1/4)
      (bounds z hz).1 (bounds z hz).2 hθ hdom hsmall).2.2.2

theorem ExtensionData.wide_remainder_deriv_bound (θ : ℝ) {y : ℝ}
    (hy : y ∈ Icc (1/2 : ℝ) (5/2)) :
    ‖deriv (D.angularRemainder t θ) (y : ℂ)‖ ≤
      4*logErrorBudget τ D.error (1/4) 3 s*t^6 := by
  have hd := D.wide_remainder_disk hs ht ht1 hdom hsmall θ hy
  have hdiff : DifferentiableOn ℂ (D.angularRemainder t θ)
      (closure (Metric.ball (y : ℂ) (1/4))) := by
    intro z hz
    exact (hd.1 z (Metric.closure_ball_subset_closedBall hz)).differentiableAt.differentiableWithinAt
  apply (Complex.norm_deriv_le_of_forall_mem_sphere_norm_le
    (by norm_num : (0 : ℝ) < 1/4) hdiff.diffContOnCl
    (fun z hz => hd.2 z (Metric.sphere_subset_closedBall hz))).trans_eq
  ring

end ABCFlow.Annular

