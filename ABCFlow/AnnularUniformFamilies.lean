/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularResidualFamilies

/-! One positive cutoff supplies the actual residual families uniformly in
the radial center and angular width. The same extensions and lift are used
throughout; no real chart or intersection property is asserted. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open NormalForm Moser Cohomological

theorem residualErrorBudget_nonneg {τ C s : ℝ} (hC : 0 ≤ C) :
    0 ≤ residualErrorBudget τ C s := by
  unfold residualErrorBudget logErrorBudget factorErrorBudget
  positivity

theorem exists_uniform_residual_strip_families
    {F G : (ℂ × ℂ) → ℂ} {α τ C r s : ℝ}
    (hFa : AnalyticOnNhd ℂ F (Metric.closedBall 0 r))
    (hGa : AnalyticOnNhd ℂ G (Metric.closedBall 0 r))
    (hF : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖F Z - cartesianCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C * ‖Z‖^4)
    (hG : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖G Z - cartesianConjugateCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C * ‖Z‖^4)
    (hr : 0 < r) (hC : 0 ≤ C) :
    ∃ t0 : ℝ, 0 < t0 ∧ t0 ≤ 1/2 ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 →
        t ≤ 1/2 ∧ t^2 * 3 * Real.exp s ≤ r ∧
        (|τ| * (3 : ℝ)^2 + factorErrorBudget C (1/2) 3 s) * t^4 ≤ 1/2 ∧
        logErrorBudget τ C (1/2) 3 s * t^6 ≤ 1 ∧
        ∀ c : ℝ, 1 ≤ c → c ≤ 2 → ∀ w : ℝ, w ≤ s →
        StripFamily (angularResidual (annularLift F G α (t^2))
          (affineOffset α τ t c) (affineTwist τ t c)) w
          (residualErrorBudget τ C s * t^6) (Metric.ball (c : ℂ) t) ∧
        StripFamily (radialResidual (annularLift F G α (t^2))) w
          (residualErrorBudget τ C s * t^6) (Metric.ball (c : ℂ) t) := by
  have hH : 0 ≤ |τ| * (3 : ℝ)^2 + factorErrorBudget C (1/2) 3 s := by
    unfold factorErrorBudget
    positivity
  have hL : 0 ≤ logErrorBudget τ C (1/2) 3 s := by
    unfold logErrorBudget factorErrorBudget
    positivity
  obtain ⟨t0, ht0, hcaps⟩ := exists_uniform_annular_cutoff (s := s) hr
    (by norm_num : (0 : ℝ) ≤ 3) hH hL
  refine ⟨t0, ht0, (hcaps t0 ht0 (le_refl t0)).1, ?_⟩
  intro t ht htt0
  have hh := hcaps t ht htt0
  refine ⟨hh.1, hh.2.1, hh.2.2.1, hh.2.2.2, ?_⟩
  intro c hc1 hc2 w hws
  exact actual_residual_strip_families hFa hGa hF hG hC ht hh.1 hc1 hc2 hws
    hh.2.1 hh.2.2.1 hh.2.2.2

theorem exists_initial_width_reserve {s : ℝ} (hs : 0 < s) :
    ∃ a q : ℝ, 0 < a ∧ 0 < q ∧ q ≤ 1 ∧ a + 16 * q ≤ s := by
  let a : ℝ := s / 2
  let q : ℝ := min (s / 64) (1/2)
  have ha : 0 < a := div_pos hs (by norm_num)
  have hq : 0 < q := lt_min (div_pos hs (by norm_num)) (by norm_num)
  have hqhalf : q ≤ 1/2 := min_le_right _ _
  have hqs : q ≤ s / 64 := min_le_left _ _
  refine ⟨a, q, ha, hq, by linarith, ?_⟩
  dsimp only [a]
  linarith

end ABCFlow.Annular

