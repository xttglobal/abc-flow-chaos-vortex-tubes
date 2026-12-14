/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularLift
import ABCFlow.AnnularAffineBounds

/-! Actual logarithmic lift bounds on a complex annulus.
The common extension ball, factor smallness and exponential smallness
are explicit. No real-trace or Moser initialization is inferred here. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open NormalForm

def factorErrorBudget (C m M s : ℝ) : ℝ := C * M^4 * (Real.exp s)^5 / m

def logErrorBudget (τ C m M s : ℝ) : ℝ :=
  factorErrorBudget C m M s + (|τ| * M^2 + factorErrorBudget C m M s)^2

theorem normalized_twist_div_I (τ t : ℝ) (y : ℂ) :
    (Complex.I * (τ : ℂ) * (t : ℂ)^4 * y^2) / Complex.I =
      (τ : ℂ) * (t : ℂ)^4 * y^2 := by
  field_simp
  <;> ring

theorem actual_scaled_log_coordinates
    {F G : (ℂ × ℂ) → ℂ} {θ y : ℂ} {α τ C r t m M s : ℝ}
    (hF : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖F Z - cartesianCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C * ‖Z‖^4)
    (hG : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖G Z - cartesianConjugateCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C * ‖Z‖^4)
    (hC : 0 ≤ C) (ht : 0 < t) (ht1 : t ≤ 1) (hm : 0 < m)
    (hy : m ≤ ‖y‖) (hyM : ‖y‖ ≤ M) (hθ : |θ.im| ≤ s)
    (hdom : t^2 * M * Real.exp s ≤ r)
    (hsmall : (|τ| * M^2 + factorErrorBudget C m M s) * t^4 ≤ 1/2) :
    let A := plusFactor F (polarPlus (α : ℂ)) (t^2) θ y
    let B := minusFactor G (polarPlus (α : ℂ)) (t^2) θ y
    ‖A - 1‖ ≤ 1/2 ∧ ‖B - 1‖ ≤ 1/2 ∧
      ‖radialLog A B‖ ≤ logErrorBudget τ C m M s * t^6 ∧
      ‖angleIncrement A B - (τ : ℂ) * (t : ℂ)^4 * y^2‖ ≤
        logErrorBudget τ C m M s * t^6 := by
  dsimp only
  have hz : ‖polarPlus (α : ℂ)‖ = 1 := by
    simpa only [polarPlus] using Complex.norm_exp_ofReal_mul_I α
  have herr := actual_factor_error_scaled hF hG hC hz ht hm hy hyM hθ hdom
  have hbudget : 0 ≤ factorErrorBudget C m M s := by
    unfold factorErrorBudget
    positivity
  have hbound := scaled_pair_coordinates ht.le ht1 hbudget
    (scaled_twist_norm ht.le hyM) herr.1 herr.2 hsmall
  simpa only [normalized_twist_div_I, logErrorBudget] using hbound

theorem annularLift_affine_bounds
    {F G : (ℂ × ℂ) → ℂ} {θ y : ℂ} {α τ C r t m M s c R : ℝ}
    (hF : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖F Z - cartesianCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C * ‖Z‖^4)
    (hG : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖G Z - cartesianConjugateCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C * ‖Z‖^4)
    (hC : 0 ≤ C) (ht : 0 < t) (ht1 : t ≤ 1) (hm : 0 < m)
    (hy : m ≤ ‖y‖) (hyM : ‖y‖ ≤ M) (hθ : |θ.im| ≤ s)
    (hdom : t^2 * M * Real.exp s ≤ r)
    (hsmall : (|τ| * M^2 + factorErrorBudget C m M s) * t^4 ≤ 1/2)
    (hexp : logErrorBudget τ C m M s * t^6 ≤ 1)
    (hR : R ≤ t) (hyc : ‖y - (c : ℂ)‖ ≤ R) :
    ‖(annularLift F G α (t^2) (θ,y)).1 - θ -
        (affineOffset α τ t c : ℂ) - (affineTwist τ t c : ℂ) * y‖ ≤
      (logErrorBudget τ C m M s + |τ|) * t^6 ∧
    ‖(annularLift F G α (t^2) (θ,y)).2 - y‖ ≤
      2 * M * logErrorBudget τ C m M s * t^6 := by
  have hcoords := actual_scaled_log_coordinates hF hG hC ht ht1 hm hy hyM hθ hdom hsmall
  dsimp only at hcoords
  have hL : 0 ≤ logErrorBudget τ C m M s := by
    unfold logErrorBudget factorErrorBudget
    positivity
  have ha := affine_angle_error_bound (α := α) ht.le hR hyc hcoords.2.2.2
  have hr := scaled_radial_displacement ht.le hL hyM hcoords.2.2.1 hexp
  constructor
  · have he : (annularLift F G α (t^2) (θ,y)).1 - θ -
        (affineOffset α τ t c : ℂ) - (affineTwist τ t c : ℂ) * y =
        (α : ℂ) +
          angleIncrement (plusFactor F (polarPlus (α : ℂ)) (t^2) θ y)
            (minusFactor G (polarPlus (α : ℂ)) (t^2) θ y) -
          (affineOffset α τ t c : ℂ) - (affineTwist τ t c : ℂ) * y := by
      unfold annularLift
      ring
    rw [he]
    exact ha
  · exact hr

theorem annularLift_analyticAt_of_factor_bounds
    {F G : (ℂ × ℂ) → ℂ} {θ y : ℂ} {α τ C r t m M s : ℝ}
    (hFa : AnalyticOnNhd ℂ F (Metric.closedBall 0 r))
    (hGa : AnalyticOnNhd ℂ G (Metric.closedBall 0 r))
    (hF : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖F Z - cartesianCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C * ‖Z‖^4)
    (hG : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖G Z - cartesianConjugateCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C * ‖Z‖^4)
    (hC : 0 ≤ C) (ht : 0 < t) (ht1 : t ≤ 1) (hm : 0 < m)
    (hy : m ≤ ‖y‖) (hyM : ‖y‖ ≤ M) (hθ : |θ.im| ≤ s)
    (hdom : t^2 * M * Real.exp s ≤ r)
    (hsmall : (|τ| * M^2 + factorErrorBudget C m M s) * t^4 ≤ 1/2) :
    AnalyticAt ℂ (annularLift F G α (t^2)) (θ,y) := by
  have hc := actual_scaled_log_coordinates hF hG hC ht ht1 hm hy hyM hθ hdom hsmall
  dsimp only at hc
  have hz : ‖polarPlus (α : ℂ)‖ = 1 := by
    simpa only [polarPlus] using Complex.norm_exp_ofReal_mul_I α
  have hd := polar_denominators_ne hz (pow_pos ht 2) hm hy hθ
  have hZ := (polarCartesian_norm (sq_nonneg t) hθ hyM).trans hdom
  exact annularLift_analyticAt (θ,y) hFa hGa hZ hd.1 hd.2 hc.1 hc.2.1

end ABCFlow.Annular

