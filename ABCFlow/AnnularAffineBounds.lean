/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularScaleBounds

/-! Centered affine decomposition of the annular cubic twist.
These scalar identities and estimates do not construct an analytic lift. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular

def affineOffset (α τ t c : ℝ) : ℝ := α - τ * t^4 * c^2
def affineTwist (τ t c : ℝ) : ℝ := 2 * τ * t^4 * c
def centerFrequency (α τ t c : ℝ) : ℝ := α + τ * t^4 * c^2

theorem affine_twist_decomposition (α τ t c : ℝ) (y : ℂ) :
    (α : ℂ) + (τ : ℂ) * (t : ℂ)^4 * y^2 =
      (affineOffset α τ t c : ℂ) + (affineTwist τ t c : ℂ) * y +
        (τ : ℂ) * (t : ℂ)^4 * (y - (c : ℂ))^2 := by
  simp only [affineOffset, affineTwist, Complex.ofReal_sub, Complex.ofReal_mul,
    Complex.ofReal_pow, Complex.ofReal_ofNat]
  ring

theorem centered_twist_remainder_bound {τ t c R : ℝ} {y : ℂ}
    (ht : 0 ≤ t) (hR : R ≤ t) (hy : ‖y - (c : ℂ)‖ ≤ R) :
    ‖(τ : ℂ) * (t : ℂ)^4 * (y - (c : ℂ))^2‖ ≤ |τ| * t^6 := by
  have hyt : ‖y - (c : ℂ)‖ ≤ t := hy.trans hR
  have hs : ‖y - (c : ℂ)‖^2 ≤ t^2 := by
    nlinarith [norm_nonneg (y - (c : ℂ))]
  simp only [norm_mul, norm_pow, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg ht]
  calc
    |τ| * t^4 * ‖y - (c : ℂ)‖^2 ≤ |τ| * t^4 * t^2 :=
      mul_le_mul_of_nonneg_left hs (by positivity)
    _ = |τ| * t^6 := by ring

theorem affine_angle_error_bound {α τ t c R L : ℝ} {y v : ℂ}
    (ht : 0 ≤ t) (hR : R ≤ t) (hy : ‖y - (c : ℂ)‖ ≤ R)
    (hv : ‖v - (τ : ℂ) * (t : ℂ)^4 * y^2‖ ≤ L * t^6) :
    ‖(α : ℂ) + v - (affineOffset α τ t c : ℂ) -
      (affineTwist τ t c : ℂ) * y‖ ≤ (L + |τ|) * t^6 := by
  have hid : (α : ℂ) + v - (affineOffset α τ t c : ℂ) -
      (affineTwist τ t c : ℂ) * y =
        (v - (τ : ℂ) * (t : ℂ)^4 * y^2) +
          (τ : ℂ) * (t : ℂ)^4 * (y - (c : ℂ))^2 := by
    simp only [affineOffset, affineTwist, Complex.ofReal_sub, Complex.ofReal_mul,
      Complex.ofReal_pow, Complex.ofReal_ofNat]
    ring
  rw [hid]
  calc
    _ ≤ ‖v - (τ : ℂ) * (t : ℂ)^4 * y^2‖ +
        ‖(τ : ℂ) * (t : ℂ)^4 * (y - (c : ℂ))^2‖ := norm_add_le _ _
    _ ≤ L * t^6 + |τ| * t^6 :=
      add_le_add hv (centered_twist_remainder_bound ht hR hy)
    _ = (L + |τ|) * t^6 := by ring

theorem affine_twist_abs {τ t c : ℝ} (ht : 0 ≤ t) (hc : 0 ≤ c) :
    |affineTwist τ t c| = 2 * |τ| * t^4 * c := by
  simp only [affineTwist, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2),
    abs_of_nonneg (pow_nonneg ht 4), abs_of_nonneg hc]

theorem affine_twist_bounds {τ t c : ℝ} (ht : 0 ≤ t)
    (hc1 : 1 ≤ c) (hc2 : c ≤ 2) :
    (2 * |τ|) * t^4 ≤ |affineTwist τ t c| ∧
      |affineTwist τ t c| ≤ (4 * |τ|) * t^4 := by
  rw [affine_twist_abs ht (by linarith)]
  have hbase : 0 ≤ 2 * |τ| * t^4 := by positivity
  constructor
  · have hh := mul_le_mul_of_nonneg_left hc1 hbase
    simpa only [mul_one] using hh
  · calc
      2 * |τ| * t^4 * c ≤ 2 * |τ| * t^4 * 2 :=
        mul_le_mul_of_nonneg_left hc2 hbase
      _ = (4 * |τ|) * t^4 := by ring

theorem center_frequency_eq (α τ t c : ℝ) :
    centerFrequency α τ t c = affineOffset α τ t c + affineTwist τ t c * c := by
  unfold centerFrequency affineOffset affineTwist
  ring

theorem affine_twist_ne_zero {τ t c : ℝ} (hτ : τ ≠ 0)
    (ht : 0 < t) (hc : 0 < c) : affineTwist τ t c ≠ 0 := by
  unfold affineTwist
  exact mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num) hτ)
    (pow_ne_zero 4 (ne_of_gt ht))) (ne_of_gt hc)

end ABCFlow.Annular

