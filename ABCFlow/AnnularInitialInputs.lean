/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularUniformFamilies
import ABCFlow.AnnularPhysicalChart
import ABCFlow.AnnularExtensionData

/-! All analytic and real-chart inputs for the same geometric initial map.
The scalar seed, rotation estimate and intersection property remain separate. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open Moser Cohomological RealPair

structure InitialInputs {K : ℂ → ℂ} {α τ : ℝ} (D : ExtensionData K α τ)
    (t c w s : ℝ) : Prop where
  angular : StripFamily (angularResidual (D.lift (t^2))
    (affineOffset α τ t c) (affineTwist τ t c)) w
      (residualErrorBudget τ D.error s*t^6) (Metric.ball (c : ℂ) t)
  radial : StripFamily (radialResidual (D.lift (t^2))) w
      (residualErrorBudget τ D.error s*t^6) (Metric.ball (c : ℂ) t)
  angular_real : RealOn (angularResidual (D.lift (t^2))
    (affineOffset α τ t c) (affineTwist τ t c)) (strip w ×ˢ Metric.ball (c : ℂ) t)
  radial_real : RealOn (radialResidual (D.lift (t^2))) (strip w ×ˢ Metric.ball (c : ℂ) t)
  chart : ∀ p ∈ strip w ×ˢ Metric.ball (c : ℂ) t, imagPart p=0 →
    polarReal (D.lift (t^2) p)=scaledPhysicalMap K (t^2) (polarReal p)

theorem ExtensionData.initial_inputs {K : ℂ → ℂ} {α τ t c w s : ℝ}
    (D : ExtensionData K α τ) (ht : 0 < t) (ht2 : t ≤ 1/2)
    (hc1 : 1 ≤ c) (hc2 : c ≤ 2) (hw : 0 < w) (hws : w ≤ s)
    (hdom : t^2*3*Real.exp s ≤ D.radius)
    (hsmall : (|τ| * (3 : ℝ)^2+factorErrorBudget D.error (1/2) 3 s)*t^4 ≤ 1/2)
    (hexp : logErrorBudget τ D.error (1/2) 3 s*t^6 ≤ 1) :
    InitialInputs D t c w s := by
  have hf := actual_residual_strip_families D.plus_analytic D.minus_analytic
    D.plus_bound D.minus_bound D.error_nonneg ht ht2 hc1 hc2 hws hdom hsmall hexp
  have ht1 : t ≤ 1 := by linarith
  have hphys : t^2*3 ≤ D.radius :=
    physical_radius_of_strip_budget (sq_nonneg t) (by norm_num) (hw.le.trans hws) hdom
  have hpoint (p : ℂ × ℂ) (hp : p ∈ strip w ×ˢ Metric.ball (c : ℂ) t) :
      (1/2 : ℝ) ≤ ‖p.2‖ ∧ ‖p.2‖ ≤ 3 ∧
      ‖plusFactor D.plus (polarPlus (α : ℂ)) (t^2) p.1 p.2-1‖ ≤ 1/2 := by
    have hyc : ‖p.2-(c : ℂ)‖ ≤ t :=
      (show ‖p.2-(c : ℂ)‖ < t from by
        simpa only [Metric.mem_ball, dist_eq_norm] using hp.2).le
    have hy := center_disk_norm_bounds hc1 hc2 ht2 hyc
    have hθ : |p.1.im| ≤ s := (show |p.1.im| < w from hp.1).le.trans hws
    have hh := actual_scaled_log_coordinates D.plus_bound D.minus_bound D.error_nonneg
      ht ht1 (by norm_num : (0 : ℝ) < 1/2) hy.1 hy.2 hθ hdom hsmall
    exact ⟨hy.1,hy.2,hh.1⟩
  have hr := annularLift_residuals_realOn (affineOffset α τ t c) (affineTwist τ t c)
    D.trace (sq_nonneg t) hphys (fun p hp _ => (hpoint p hp).2.1)
      (fun p hp _ => (hpoint p hp).2.2)
  refine ⟨hf.1,hf.2,hr.1,hr.2,?_⟩
  intro p hp hpr
  have hh := hpoint p hp
  have hy0 : p.2 ≠ 0 :=
    norm_pos_iff.mp ((by norm_num : (0 : ℝ) < 1/2).trans_le hh.1)
  exact annularLift_physical_chart D.trace (pow_pos ht 2) hh.2.1 hy0 hphys hpr hh.2.2

theorem ExtensionData.uniform_initial_inputs {K : ℂ → ℂ} {α τ : ℝ}
    (D : ExtensionData K α τ) (s : ℝ) :
    ∃ t0 : ℝ, 0 < t0 ∧ t0 ≤ 1/2 ∧ ∀ t : ℝ, 0 < t → t ≤ t0 →
      ∀ c : ℝ, 1 ≤ c → c ≤ 2 → ∀ w : ℝ, 0 < w → w ≤ s → InitialInputs D t c w s := by
  obtain ⟨t0,ht0,ht02,hcaps⟩ := exists_uniform_residual_strip_families
    D.plus_analytic D.minus_analytic D.plus_bound D.minus_bound D.radius_pos D.error_nonneg
    (s := s)
  refine ⟨t0,ht0,ht02,?_⟩
  intro t ht htt0 c hc1 hc2 w hw hws
  have hh := hcaps t ht htt0
  exact D.initial_inputs ht hh.1 hc1 hc2 hw hws hh.2.1 hh.2.2.1 hh.2.2.2.1

theorem actual_uniform_initial_inputs {K : ℂ → ℂ} {α τ : ℝ} (s : ℝ)
    (ha : AnalyticAt ℝ K 0) (h0 : K 0=0)
    (h1 : ∀ w, fderiv ℝ K 0 w=polarPlus (α : ℂ)*w)
    (h2 : ∀ w, ComplexRealTaylor.term K 0 2 w=0)
    (h3 : ∀ w, ComplexRealTaylor.term K 0 3 w=
      Complex.I*polarPlus (α : ℂ)*(τ : ℂ)*w^2*star w) :
    ∃ D : ExtensionData K α τ, ∃ t0 : ℝ, 0 < t0 ∧ t0 ≤ 1/2 ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 → ∀ c : ℝ, 1 ≤ c → c ≤ 2 →
        ∀ w : ℝ, 0 < w → w ≤ s → InitialInputs D t c w s := by
  obtain ⟨D⟩ := exists_extension_data ha h0 h1 h2 h3
  exact ⟨D,D.uniform_initial_inputs s⟩

end ABCFlow.Annular

