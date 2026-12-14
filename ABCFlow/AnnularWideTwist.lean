/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularWideRemainder
import ABCFlow.ProfileGraphUniqueness
import Mathlib.Analysis.Complex.RealDeriv

/-! Actual radial angular derivative, strict signed twist and comparison on a
common real band. Every derivative is taken of the retained annular lift. -/
set_option autoImplicit false
noncomputable section
open Set

namespace ABCFlow.Annular

variable {K : ℂ → ℂ} {α τ : ℝ} (D : ExtensionData K α τ)

theorem ExtensionData.angular_decomposition (t θ y : ℝ) :
    NormalizedProfiles.angularMap (D.lift (t^2)) θ y =
      θ+α+τ*t^4*y^2+(D.angularRemainder t θ (y : ℂ)).re := by
  unfold NormalizedProfiles.angularMap angularRemainder
  simp only [Complex.sub_re, ← Complex.ofReal_pow, ← Complex.ofReal_mul, Complex.ofReal_re]
  ring

variable {t s : ℝ} (hs : 0 ≤ s) (ht : 0 < t) (ht1 : t ≤ 1)
variable (hdom : t^2*3*Real.exp s ≤ D.radius)
variable (hsmall : (|τ| * 3^2 + factorErrorBudget D.error (1/4) 3 s)*t^4 ≤ 1/2)
include hs ht ht1 hdom hsmall

theorem ExtensionData.wide_angular_hasDerivAt (θ : ℝ) {y : ℝ}
    (hy : y ∈ Icc (1/2 : ℝ) (5/2)) :
    HasDerivAt (NormalizedProfiles.angularMap (D.lift (t^2)) θ)
      (2*τ*t^4*y+(deriv (D.angularRemainder t θ) (y : ℂ)).re) y := by
  have hd := D.wide_remainder_disk hs ht ht1 hdom hsmall θ hy
  have he := (hd.1 (y : ℂ) (Metric.mem_closedBall_self (by norm_num))).differentiableAt.hasDerivAt.real_of_complex
  have hp : HasDerivAt (fun x : ℝ => θ+α+τ*t^4*x^2) (2*τ*t^4*y) y := by
    apply (((hasDerivAt_pow 2 y).const_mul (τ*t^4)).const_add (θ+α)).congr_deriv
    norm_num
    <;> ring
  have hid : NormalizedProfiles.angularMap (D.lift (t^2)) θ =
      fun x : ℝ => θ+α+τ*t^4*x^2+(D.angularRemainder t θ (x : ℂ)).re := by
    funext x
    exact D.angular_decomposition t θ x
  rw [hid]
  exact hp.add he

theorem ExtensionData.wide_angular_deriv_error (θ : ℝ) {y : ℝ}
    (hy : y ∈ Icc (1/2 : ℝ) (5/2)) :
    |deriv (NormalizedProfiles.angularMap (D.lift (t^2)) θ) y-2*τ*t^4*y| ≤
      4*logErrorBudget τ D.error (1/4) 3 s*t^6 := by
  rw [(D.wide_angular_hasDerivAt hs ht ht1 hdom hsmall θ hy).deriv,add_sub_cancel_left]
  exact (Complex.abs_re_le_norm _).trans (D.wide_remainder_deriv_bound hs ht ht1 hdom hsmall θ hy)

theorem ExtensionData.wide_angular_deriv_bound (θ : ℝ) {y : ℝ}
    (hy : y ∈ Icc (1/2 : ℝ) (5/2)) :
    |deriv (NormalizedProfiles.angularMap (D.lift (t^2)) θ) y| ≤
      5*|τ| *t^4+4*logErrorBudget τ D.error (1/4) 3 s*t^6 := by
  have he := D.wide_angular_deriv_error hs ht ht1 hdom hsmall θ hy
  have hy0 : 0 ≤ y := by linarith [hy.1]
  have hlead : |2*τ*t^4*y| ≤ 5*|τ| *t^4 := by
    rw [abs_mul,abs_mul,abs_mul,abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2),
      abs_of_nonneg (pow_nonneg ht.le 4),abs_of_nonneg hy0]
    nlinarith only [mul_le_mul_of_nonneg_left hy.2 (by positivity : 0 ≤ 2*|τ| *t^4)]
  have hh := abs_add_le
    (deriv (NormalizedProfiles.angularMap (D.lift (t^2)) θ) y-2*τ*t^4*y) (2*τ*t^4*y)
  rw [sub_add_cancel] at hh
  linarith

theorem ExtensionData.wide_angular_lipschitz (θ r u : ℝ)
    (hr : r ∈ Icc (1/2 : ℝ) (5/2)) (hu : u ∈ Icc (1/2 : ℝ) (5/2)) :
    |NormalizedProfiles.angularMap (D.lift (t^2)) θ r-
      NormalizedProfiles.angularMap (D.lift (t^2)) θ u| ≤
      (5*|τ| *t^4+4*logErrorBudget τ D.error (1/4) 3 s*t^6)*|r-u| := by
  have hh := Convex.norm_image_sub_le_of_norm_deriv_le
    (fun y hy => (D.wide_angular_hasDerivAt hs ht ht1 hdom hsmall θ hy).differentiableAt)
    (fun y hy => by
      simpa only [Real.norm_eq_abs] using D.wide_angular_deriv_bound hs ht ht1 hdom hsmall θ hy)
    (convex_Icc (1/2 : ℝ) (5/2)) hu hr
  simpa only [Real.norm_eq_abs] using hh

theorem ExtensionData.wide_twist (hτ : τ ≠ 0)
    (htw : 4*logErrorBudget τ D.error (1/4) 3 s*t^2 ≤ |τ|/2) :
    (∀ θ, StrictMonoOn (NormalizedProfiles.angularMap (D.lift (t^2)) θ) (Icc (1/2) (5/2))) ∨
      (∀ θ, StrictAntiOn (NormalizedProfiles.angularMap (D.lift (t^2)) θ) (Icc (1/2) (5/2))) := by
  have hscaled : 4*logErrorBudget τ D.error (1/4) 3 s*t^6 ≤ |τ| *t^4/2 := by
    calc
      4*logErrorBudget τ D.error (1/4) 3 s*t^6 =
          (4*logErrorBudget τ D.error (1/4) 3 s*t^2)*t^4 := by ring
      _ ≤ (|τ|/2)*t^4 := mul_le_mul_of_nonneg_right htw (pow_nonneg ht.le 4)
      _ = |τ| *t^4/2 := by ring
  have hcont : ∀ θ, ContinuousOn (NormalizedProfiles.angularMap (D.lift (t^2)) θ)
      (Icc (1/2) (5/2)) := by
    intro θ y hy
    exact (D.wide_angular_hasDerivAt hs ht ht1 hdom hsmall θ hy).continuousAt.continuousWithinAt
  rcases lt_or_gt_of_ne hτ with hneg | hpos
  · right
    intro θ
    apply strictAntiOn_of_deriv_neg (convex_Icc _ _) (hcont θ)
    intro y hy
    have hband := interior_subset hy
    have he := (abs_le.mp (D.wide_angular_deriv_error hs ht ht1 hdom hsmall θ hband)).2
    have hlead : 2*τ*t^4*y ≤ τ*t^4 := by
      have hh := mul_le_mul_of_nonpos_left hband.1 (by
        have : τ*t^4 < 0 := mul_neg_of_neg_of_pos hneg (pow_pos ht 4)
        linarith : 2*τ*t^4 ≤ 0)
      nlinarith only [hh]
    have hτt : τ*t^4 < 0 := mul_neg_of_neg_of_pos hneg (pow_pos ht 4)
    rw [abs_of_neg hneg] at hscaled
    linarith
  · left
    intro θ
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) (hcont θ)
    intro y hy
    have hband := interior_subset hy
    have he := (abs_le.mp (D.wide_angular_deriv_error hs ht ht1 hdom hsmall θ hband)).1
    have hlead : τ*t^4 ≤ 2*τ*t^4*y := by
      have hh := mul_le_mul_of_nonneg_left hband.1 (by positivity : 0 ≤ 2*τ*t^4)
      nlinarith only [hh]
    have hτt : 0 < τ*t^4 := mul_pos hpos (pow_pos ht 4)
    rw [abs_of_pos hpos] at hscaled
    linarith

theorem ExtensionData.wide_continuousOn :
    ContinuousOn (D.lift (t^2)) (NormalizedProfiles.realBand (1/2) (5/2)) := by
  intro p hp
  have hreal : (p.2.re : ℂ)=p.2 := by
    apply Complex.ext <;> simp only [Complex.ofReal_re,Complex.ofReal_im,hp.2.1]
  have hn : ‖p.2‖=p.2.re := by
    rw [← hreal]
    exact Complex.norm_of_nonneg (by linarith [hp.2.2.1])
  have hθ : |p.1.im| ≤ s := by simpa only [hp.1,abs_zero] using hs
  have hlow : (1/4 : ℝ) ≤ ‖p.2‖ := by rw [hn]; linarith [hp.2.2.1]
  have hupp : ‖p.2‖ ≤ 3 := by rw [hn]; linarith [hp.2.2.2]
  exact (annularLift_analyticAt_of_factor_bounds D.plus_analytic D.minus_analytic
    D.plus_bound D.minus_bound D.error_nonneg ht ht1
    (by norm_num : (0 : ℝ) < 1/4) hlow hupp hθ hdom hsmall).continuousAt.continuousWithinAt

end ABCFlow.Annular

