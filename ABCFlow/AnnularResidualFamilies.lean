/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularLiftBounds
import ABCFlow.AnnularDomainBounds
import ABCFlow.MoserConjugateIdentity

/-! Actual residual StripFamilies for the same annular lift on the full
complex parameter disk. Every uniform domain and smallness gate is explicit. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open NormalForm Moser Cohomological

def residualErrorBudget (τ C s : ℝ) : ℝ :=
  7*logErrorBudget τ C (1/2) 3 s+|τ|

theorem residuals_analyticAt {N : (ℂ × ℂ) → ℂ × ℂ} {ν γ : ℝ} {p : ℂ × ℂ}
    (hN : AnalyticAt ℂ N p) :
    AnalyticAt ℂ (angularResidual N ν γ) p ∧ AnalyticAt ℂ (radialResidual N) p := by
  have hf : AnalyticAt ℂ (fun q => (N q).1) p := analyticAt_fst.comp hN
  have hg : AnalyticAt ℂ (fun q => (N q).2) p := analyticAt_snd.comp hN
  exact ⟨((hf.sub analyticAt_fst).sub analyticAt_const).sub
    (analyticAt_const.mul analyticAt_snd),hg.sub analyticAt_snd⟩

theorem annular_residuals_periodic (F G : (ℂ × ℂ) → ℂ) (α ρ ν γ : ℝ) (θ y : ℂ) :
    angularResidual (annularLift F G α ρ) ν γ (θ+((2*Real.pi : ℝ) : ℂ),y)=
      angularResidual (annularLift F G α ρ) ν γ (θ,y) ∧
    radialResidual (annularLift F G α ρ) (θ+((2*Real.pi : ℝ) : ℂ),y)=
      radialResidual (annularLift F G α ρ) (θ,y) := by
  have hd := annularLift_deck F G α ρ θ y 1
  simp only [Int.cast_one, one_mul] at hd
  have hc : ((2*Real.pi : ℝ) : ℂ)=2*(Real.pi : ℂ) := by
    simp only [Complex.ofReal_mul, Complex.ofReal_ofNat]
  rw [hc]
  unfold angularResidual radialResidual
  rw [hd]
  dsimp only
  constructor
  · ring
  · rfl

theorem actual_residual_strip_families
    {F G : (ℂ × ℂ) → ℂ} {α τ C r t c w s : ℝ}
    (hFa : AnalyticOnNhd ℂ F (Metric.closedBall 0 r))
    (hGa : AnalyticOnNhd ℂ G (Metric.closedBall 0 r))
    (hF : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖F Z-cartesianCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C*‖Z‖^4)
    (hG : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r →
      ‖G Z-cartesianConjugateCubic (polarPlus (α : ℂ)) τ Z‖ ≤ C*‖Z‖^4)
    (hC : 0 ≤ C) (ht : 0 < t) (ht2 : t ≤ 1/2)
    (hc1 : 1 ≤ c) (hc2 : c ≤ 2) (hws : w ≤ s)
    (hdom : t^2*3*Real.exp s ≤ r)
    (hsmall : (|τ| * (3 : ℝ)^2+factorErrorBudget C (1/2) 3 s)*t^4 ≤ 1/2)
    (hexp : logErrorBudget τ C (1/2) 3 s*t^6 ≤ 1) :
    StripFamily (angularResidual (annularLift F G α (t^2))
      (affineOffset α τ t c) (affineTwist τ t c)) w
        (residualErrorBudget τ C s*t^6) (Metric.ball (c : ℂ) t) ∧
    StripFamily (radialResidual (annularLift F G α (t^2))) w
        (residualErrorBudget τ C s*t^6) (Metric.ball (c : ℂ) t) := by
  have ht1 : t ≤ 1 := by linarith
  have hL : 0 ≤ logErrorBudget τ C (1/2) 3 s := by
    unfold logErrorBudget factorErrorBudget
    positivity
  have hpoint (p : ℂ × ℂ) (hp : p ∈ strip w ×ˢ Metric.ball (c : ℂ) t) :
      AnalyticAt ℂ (annularLift F G α (t^2)) p ∧
      ‖angularResidual (annularLift F G α (t^2))
        (affineOffset α τ t c) (affineTwist τ t c) p‖ ≤ residualErrorBudget τ C s*t^6 ∧
      ‖radialResidual (annularLift F G α (t^2)) p‖ ≤ residualErrorBudget τ C s*t^6 := by
    have hyc : ‖p.2-(c : ℂ)‖ ≤ t := by
      exact (show ‖p.2-(c : ℂ)‖ < t from by
        simpa only [Metric.mem_ball, dist_eq_norm] using hp.2).le
    have hy := center_disk_norm_bounds hc1 hc2 ht2 hyc
    have hθ : |p.1.im| ≤ s := (show |p.1.im| < w from hp.1).le.trans hws
    have ha := annularLift_analyticAt_of_factor_bounds hFa hGa hF hG hC ht ht1
      (by norm_num : (0 : ℝ) < 1/2) hy.1 hy.2 hθ hdom hsmall
    have hb := annularLift_affine_bounds hF hG hC ht ht1
      (by norm_num : (0 : ℝ) < 1/2) hy.1 hy.2 hθ hdom hsmall hexp (le_refl t) hyc
    refine ⟨ha,?_,?_⟩
    · exact hb.1.trans (mul_le_mul_of_nonneg_right
        (show logErrorBudget τ C (1/2) 3 s+|τ| ≤ residualErrorBudget τ C s from by
          unfold residualErrorBudget
          linarith) (pow_nonneg ht.le 6))
    · exact hb.2.trans (mul_le_mul_of_nonneg_right
        (show 2*3*logErrorBudget τ C (1/2) 3 s ≤ residualErrorBudget τ C s from by
          unfold residualErrorBudget
          linarith [abs_nonneg τ]) (pow_nonneg ht.le 6))
  have haf : AnalyticOnNhd ℂ (angularResidual (annularLift F G α (t^2))
      (affineOffset α τ t c) (affineTwist τ t c)) (strip w ×ˢ Metric.ball (c : ℂ) t) :=
    fun p hp => (residuals_analyticAt (hpoint p hp).1).1
  have hag : AnalyticOnNhd ℂ (radialResidual (annularLift F G α (t^2)))
      (strip w ×ˢ Metric.ball (c : ℂ) t) :=
    fun p hp => (residuals_analyticAt (ν := affineOffset α τ t c)
      (γ := affineTwist τ t c) (hpoint p hp).1).2
  refine ⟨⟨haf.contDiffOn_of_completeSpace,?_,?_⟩,⟨hag.contDiffOn_of_completeSpace,?_,?_⟩⟩
  · intro y _ z _
    exact (annular_residuals_periodic F G α (t^2) _ _ z y).1
  · intro z hz y hy
    exact (hpoint (z,y) ⟨hz,hy⟩).2.1
  · intro y _ z _
    exact (annular_residuals_periodic F G α (t^2)
      (affineOffset α τ t c) (affineTwist τ t c) z y).2
  · intro z hz y hy
    exact (hpoint (z,y) ⟨hz,hy⟩).2.2

end ABCFlow.Annular

