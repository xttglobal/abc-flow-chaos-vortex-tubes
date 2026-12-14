/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.AnnularInitialStage
import ABCFlow.AnnularDilationIntersection
import ABCFlow.MoserGeometricInvariance

/-! Assemble the actual geometric context from the original intersection property.
The rotation estimate is explicit; no frequency existence is assumed silently. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Annular
open Moser Moser.Geometric Cohomological RadialGeometry NormalForm

theorem annular_geometric_context {K : ℂ → ℂ} {α τ t c a q s C : ℝ}
    {D : ExtensionData K α τ}
    (hseed : Seed C (affineTwist τ t c) q t (residualErrorBudget τ D.error s*t^6))
    (ha : 0 < a) (ht2 : t ≤ 1/2) (hc1 : 1 ≤ c) (hc2 : c ≤ 2)
    (hτ : τ ≠ 0) (hwidth : (1+|affineTwist τ t c|)*t ≤ 8*q)
    (hrot : RotationEstimate (centerFrequency α τ t c) C)
    (hintersect : ∀ r : Circle → ℝ, Continuous r → (∀ u, 0 < r u) →
      (∀ u, r u < 3) →
      (graph r ∩ scaledPhysicalMap K (t^2) '' graph r).Nonempty) :
    Context hseed a c (affineOffset α τ t c) (centerFrequency α τ t c) 3
      (scaledPhysicalMap K (t^2)) := by
  have hrad : t+2*Geometric.componentSeq C (affineTwist τ t c) q
      (residualErrorBudget τ D.error s*t^6) 0 ≤ 1 := by
    simpa only [Geometric.componentSeq, lossSeq, errorSeq, pow_zero, mul_one, mul_assoc]
      using hseed.initial_radial_reserve ht2
  exact ⟨ha,hwidth,hrad.trans hc1,by linarith,hrot,
    affine_twist_ne_zero hτ hseed.radius_pos (by linarith),
    center_frequency_eq α τ t c,hintersect⟩

theorem ExtensionData.uniform_geometric_contexts {K : ℂ → ℂ} {α τ s A : ℝ}
    (D : ExtensionData K α τ) (hs : 0 < s) (hτ : τ ≠ 0) (hA : 0 ≤ A)
    (hK : SmallRadialIntersection K) :
    ∃ a q t0 : ℝ, 0 < a ∧ 0 < q ∧ q ≤ 1 ∧ 0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 → ∀ c : ℝ, 1 ≤ c → c ≤ 2 →
        ∀ C : ℝ, 0 ≤ C → C ≤ A/t^4 → RotationEstimate (centerFrequency α τ t c) C →
          ∃ hseed : Seed C (affineTwist τ t c) q t (residualErrorBudget τ D.error s*t^6),
            Context hseed a c (affineOffset α τ t c) (centerFrequency α τ t c) 3
              (scaledPhysicalMap K (t^2)) ∧
            ∃ S0 : ScheduledStage hseed a c (affineOffset α τ t c)
              (scaledPhysicalMap K (t^2)) 0, S0.M 0=D.lift (t^2) := by
  obtain ⟨a,q,tI,ha,hq,hq1,htI,htI2,hwidth,hstages⟩ :=
    D.uniform_geometric_stages hs hτ hA
  obtain ⟨ε0,hε0,hintersect⟩ := hK
  refine ⟨a,q,min tI (ε0/4),ha,hq,hq1,lt_min htI (div_pos hε0 (by norm_num)),
    (min_le_left _ _).trans htI2,hwidth,?_⟩
  intro t ht htt0 c hc1 hc2 C hC hCA hrot
  have hti : t ≤ tI := htt0.trans (min_le_left _ _)
  have ht2 : t ≤ 1/2 := hti.trans htI2
  have htcap : t ≤ ε0/(1+3) := by
    norm_num
    exact htt0.trans (min_le_right _ _)
  have hscale : t^2*3 ≤ ε0 := by
    have hb := power_cap_of_linear_cap (B := 3) (by norm_num) ht.le
      (by linarith : t ≤ 1) htcap 1
    simpa only [mul_comm] using hb
  obtain ⟨hseed,S0,hM,hwidtht⟩ := hstages t ht hti c hc1 hc2 C hC hCA
  have hi := radial_intersection_under_dilation (pow_pos ht 2) hscale hintersect
  exact ⟨hseed,annular_geometric_context hseed ha ht2 hc1 hc2 hτ hwidtht hrot hi,S0,hM⟩

theorem ExtensionData.uniform_invariant_lifts {K : ℂ → ℂ} {α τ s A : ℝ}
    (D : ExtensionData K α τ) (hs : 0 < s) (hτ : τ ≠ 0) (hA : 0 ≤ A)
    (hK : SmallRadialIntersection K) :
    ∃ a q t0 : ℝ, 0 < a ∧ 0 < q ∧ q ≤ 1 ∧ 0 < t0 ∧ t0 ≤ 1/2 ∧ a+16*q ≤ s ∧
      ∀ t : ℝ, 0 < t → t ≤ t0 → ∀ c : ℝ, 1 ≤ c → c ≤ 2 →
        ∀ C : ℝ, 0 ≤ C → C ≤ A/t^4 → RotationEstimate (centerFrequency α τ t c) C →
          ∃ L : AnalyticInvariantLift (scaledPhysicalMap K (t^2))
            (centerFrequency α τ t c) (D.lift (t^2))
            (domainSequence (analyticWidth a q) (radiusSeq t) c 0),
              L.width=a ∧ L.center=c ∧ L.displacement ≤ t/8 := by
  obtain ⟨a,q,t0,ha,hq,hq1,ht0,ht02,hwidth,hcontexts⟩ :=
    D.uniform_geometric_contexts hs hτ hA hK
  refine ⟨a,q,t0,ha,hq,hq1,ht0,ht02,hwidth,?_⟩
  intro t ht htt0 c hc1 hc2 C hC hCA hrot
  obtain ⟨hseed,ctx,S0,hM⟩ := hcontexts t ht htt0 c hc1 hc2 C hC hCA hrot
  rw [← hM]
  refine ⟨Context.invariantLift hseed ctx S0,rfl,rfl,?_⟩
  change 2*Geometric.componentSeq C (affineTwist τ t c) q
    (residualErrorBudget τ D.error s*t^6) 0 ≤ t/8
  have hb : Geometric.componentSeq C (affineTwist τ t c) q
      (residualErrorBudget τ D.error s*t^6) 0 ≤ t/16 := by
    simpa only [Geometric.componentSeq, radiusSeq, pow_zero, mul_one]
      using (hseed.local_margins 0).1
  linarith

end ABCFlow.Annular

