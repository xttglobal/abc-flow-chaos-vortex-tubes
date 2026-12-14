/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularInitialInputs
import ABCFlow.MoserGeometricHistory
import ABCFlow.MoserGeometricInitialization

/-! Install the literal actual annular lift as the geometric initial stage.
This adapter retains the supplied scalar seed and introduces no new map choice. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open Moser Moser.Geometric

theorem InitialInputs.geometric_stage {K : ℂ → ℂ} {α τ t c a q s C : ℝ}
    {D : ExtensionData K α τ}
    (hi : InitialInputs D t c (analyticWidth a q 0) s)
    (hseed : Seed C (affineTwist τ t c) q t (residualErrorBudget τ D.error s*t^6)) :
    ∃ S0 : ScheduledStage hseed a c (affineOffset α τ t c) (scaledPhysicalMap K (t^2)) 0,
      S0.M 0=D.lift (t^2) := by
  apply hseed.initial_stage (D.lift (t^2))
  · simpa only [domainSequence, polydomain, radiusSeq, pow_zero, mul_one] using hi.chart
  · simpa only [radiusSeq, errorSeq, pow_zero, mul_one] using hi.angular
  · simpa only [radiusSeq, errorSeq, pow_zero, mul_one] using hi.radial
  · simpa only [domainSequence, polydomain, radiusSeq, pow_zero, mul_one] using hi.angular_real
  · simpa only [domainSequence, polydomain, radiusSeq, pow_zero, mul_one] using hi.radial_real

theorem ExtensionData.uniform_geometric_stages {K : ℂ → ℂ} {α τ s A : ℝ}
    (D : ExtensionData K α τ) (hs : 0 < s) (hτ : τ ≠ 0) (hA : 0 ≤ A) :
    ∃ a q t0 : ℝ, 0 < a ∧ 0 < q ∧ q ≤ 1 ∧ 0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 → ∀ c : ℝ, 1 ≤ c → c ≤ 2 →
        ∀ C : ℝ, 0 ≤ C → C ≤ A/t^4 →
          ∃ hseed : Seed C (affineTwist τ t c) q t (residualErrorBudget τ D.error s*t^6),
            ∃ S0 : ScheduledStage hseed a c (affineOffset α τ t c)
              (scaledPhysicalMap K (t^2)) 0,
                S0.M 0=D.lift (t^2) ∧ (1+|affineTwist τ t c|)*t ≤ 8*q := by
  obtain ⟨a,q,ha,hq,hq1,hwidth⟩ := exists_initial_width_reserve hs
  obtain ⟨tI,htI,htI2,hinputs⟩ := D.uniform_initial_inputs s
  have hminus : 0 < 2*|τ| := mul_pos (by norm_num) (abs_pos.mpr hτ)
  have hplus : 0 ≤ 4*|τ| := by positivity
  have hD := residualErrorBudget_nonneg (τ := τ) (s := s) D.error_nonneg
  obtain ⟨tG,htG,hcaps⟩ := exists_uniform_scaled_caps hminus hplus hA hD hq
  refine ⟨a,q,min tI tG,ha,hq,hq1,lt_min htI htG,
    (min_le_left _ _).trans htI2,hwidth,?_⟩
  intro t ht htt0 c hc1 hc2 C hC hCA
  have hti : t ≤ tI := htt0.trans (min_le_left _ _)
  have htg : t ≤ tG := htt0.trans (min_le_right _ _)
  have hc := hcaps t ht htg
  have htw := affine_twist_bounds (τ := τ) ht.le hc1 hc2
  have ht1 : t ≤ 1 := by linarith [hc.1]
  have seed := seed_of_scaled_bounds ht ht1 hminus htw.1 htw.2 hC hCA hq hq1 hD
    hc.2.1 hc.2.2.1
  have hw : 0 < analyticWidth a q 0 := by
    dsimp only [analyticWidth, lossSeq]
    positivity
  have hws : analyticWidth a q 0 ≤ s := by
    simpa only [analyticWidth, lossSeq] using hwidth
  have hi := hinputs t ht hti c hc1 hc2 (analyticWidth a q 0) hw hws
  obtain ⟨S0,hM⟩ := hi.geometric_stage seed
  exact ⟨seed,S0,hM,scaled_angular_reserve ht ht1 hplus htw.2 hc.2.2.2⟩

end ABCFlow.Annular

