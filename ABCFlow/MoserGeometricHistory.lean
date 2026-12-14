/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserGeometricSchedule
import ABCFlow.MoserAbstractHistory

/-! Discharge the generic history engine's successor premise with the actual
sharp geometric extension; preserve the supplied initial map exactly. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser.Geometric
open Cohomological RealPair

structure Context {C γ q R d : ℝ} (h : Seed C γ q R d)
    (a c ν ω ε : ℝ) (K : ℂ → ℂ) : Prop where
  a_pos : 0 < a
  width : (1+|γ|)*R ≤ 8*q
  lower : R+2*componentSeq C γ q d 0 ≤ c
  upper : c+R+2*componentSeq C γ q d 0 ≤ ε
  rotation : RotationEstimate ω C
  twist : γ ≠ 0
  frequency : ω=ν+γ*c
  intersection : ∀ ρ : Circle → ℝ, Continuous ρ → (∀ w, 0 < ρ w) → (∀ w, ρ w < ε) →
    (RadialGeometry.graph ρ ∩ K '' RadialGeometry.graph ρ).Nonempty

variable {C γ q R d a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : Seed C γ q R d}

theorem Context.successor_exists (ctx : Context h a c ν ω ε K) {n : ℕ}
    (S : ScheduledStage h a c ν K n) : Nonempty (AbstractSuccessor ω S) := by
  obtain ⟨S', e, hH, hM, hnewH, hnewM, hsource, hforward⟩ :=
    h.extend_stage ctx.a_pos ctx.width ctx.lower ctx.upper
      ctx.rotation ctx.twist ctx.frequency ctx.intersection S
  exact ⟨⟨S', e, hH, hM, hnewH, hnewM, hsource, hforward⟩⟩

def Context.historyContext (ctx : Context h a c ν ω ε K) :
    AbstractHistoryContext (analyticWidth a q) (radiusSeq R) (controlWidth a q)
      (controlRadiusSeq R) (errorSeq d) c ν γ ω h.lipschitzSeq
      (componentSeq C γ q d) (componentSeq C γ q d) K :=
  ⟨fun S => ctx.successor_exists S⟩

theorem Seed.initial_stage (h : Seed C γ q R d) (M : (ℂ × ℂ) → ℂ × ℂ)
    (hchart : ∀ p ∈ domainSequence (analyticWidth a q) (radiusSeq R) c 0,
      imagPart p=0 → polarReal (M p)=K (polarReal p))
    (hf : StripFamily (angularResidual M ν γ) (analyticWidth a q 0) (errorSeq d 0)
      (Metric.ball (c : ℂ) (radiusSeq R 0)))
    (hg : StripFamily (radialResidual M) (analyticWidth a q 0) (errorSeq d 0)
      (Metric.ball (c : ℂ) (radiusSeq R 0)))
    (hfr : RealOn (angularResidual M ν γ)
      (domainSequence (analyticWidth a q) (radiusSeq R) c 0))
    (hgr : RealOn (radialResidual M)
      (domainSequence (analyticWidth a q) (radiusSeq R) c 0)) :
    ∃ S0 : ScheduledStage h a c ν K 0, S0.M 0=M := by
  apply AnalyticStage.initial M _ hchart hf hg hfr hgr
  exact polydomain_mono (h.domain_inclusions (a := a) 0).1
    (h.domain_inclusions (a := a) 0).2.1

theorem Context.history_from_map (ctx : Context h a c ν ω ε K)
    (M : (ℂ × ℂ) → ℂ × ℂ)
    (hchart : ∀ p ∈ domainSequence (analyticWidth a q) (radiusSeq R) c 0,
      imagPart p=0 → polarReal (M p)=K (polarReal p))
    (hf : StripFamily (angularResidual M ν γ) (analyticWidth a q 0) (errorSeq d 0)
      (Metric.ball (c : ℂ) (radiusSeq R 0)))
    (hg : StripFamily (radialResidual M) (analyticWidth a q 0) (errorSeq d 0)
      (Metric.ball (c : ℂ) (radiusSeq R 0)))
    (hfr : RealOn (angularResidual M ν γ)
      (domainSequence (analyticWidth a q) (radiusSeq R) c 0))
    (hgr : RealOn (radialResidual M)
      (domainSequence (analyticWidth a q) (radiusSeq R) c 0)) :
    ∃ S0 : ScheduledStage h a c ν K 0, ctx.historyContext.historyM S0 0=M := by
  obtain ⟨S0, hM⟩ := h.initial_stage M hchart hf hg hfr hgr
  exact ⟨S0, (ctx.historyContext.history_initial S0).trans hM⟩

end ABCFlow.Moser.Geometric

