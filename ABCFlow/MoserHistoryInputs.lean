/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCoherentHistory

/-! Canonical residual families at every constructed index and exact
initialization from a supplied analytic map and its real planar chart. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological RealPair

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}

theorem ScheduleContext.history_families (ctx : ScheduleContext h a c ν ω ε K)
    (S0 : ScheduledStage h a c ν K 0) (n : ℕ) :
    StripFamily (angularResidual (ctx.historyM S0 n) ν γ)
      (analyticWidth a q n) (errorSize x z n) (Metric.ball (c : ℂ) (analyticRadius x z n)) ∧
    StripFamily (radialResidual (ctx.historyM S0 n))
      (analyticWidth a q n) (errorSize x z n) (Metric.ball (c : ℂ) (analyticRadius x z n)) ∧
    RealOn (angularResidual (ctx.historyM S0 n) ν γ)
      (domainSequence (analyticWidth a q) (analyticRadius x z) c n) ∧
    RealOn (radialResidual (ctx.historyM S0 n))
      (domainSequence (analyticWidth a q) (analyticRadius x z) c n) :=
  ⟨(ctx.stages S0 n).angular,(ctx.stages S0 n).radial,
    (ctx.stages S0 n).angular_real,(ctx.stages S0 n).radial_real⟩

theorem ScaleSeed.initial_stage (h : ScaleSeed C γ q x z) (M : (ℂ × ℂ) → ℂ × ℂ)
    (hchart : ∀ p∈domainSequence (analyticWidth a q) (analyticRadius x z) c 0,
      imagPart p=0 → polarReal (M p)=K (polarReal p))
    (hf : StripFamily (angularResidual M ν γ) (analyticWidth a q 0) (errorSize x z 0)
      (Metric.ball (c : ℂ) (analyticRadius x z 0)))
    (hg : StripFamily (radialResidual M) (analyticWidth a q 0) (errorSize x z 0)
      (Metric.ball (c : ℂ) (analyticRadius x z 0)))
    (hfr : RealOn (angularResidual M ν γ)
      (domainSequence (analyticWidth a q) (analyticRadius x z) c 0))
    (hgr : RealOn (radialResidual M)
      (domainSequence (analyticWidth a q) (analyticRadius x z) c 0)) :
    ∃ S0 : ScheduledStage h a c ν K 0, S0.M 0=M :=
  AnalyticStage.initial M (fun _ hp => hp) hchart hf hg hfr hgr

theorem ScheduleContext.history_from_map (ctx : ScheduleContext h a c ν ω ε K)
    (M : (ℂ × ℂ) → ℂ × ℂ)
    (hchart : ∀ p∈domainSequence (analyticWidth a q) (analyticRadius x z) c 0,
      imagPart p=0 → polarReal (M p)=K (polarReal p))
    (hf : StripFamily (angularResidual M ν γ) (analyticWidth a q 0) (errorSize x z 0)
      (Metric.ball (c : ℂ) (analyticRadius x z 0)))
    (hg : StripFamily (radialResidual M) (analyticWidth a q 0) (errorSize x z 0)
      (Metric.ball (c : ℂ) (analyticRadius x z 0)))
    (hfr : RealOn (angularResidual M ν γ)
      (domainSequence (analyticWidth a q) (analyticRadius x z) c 0))
    (hgr : RealOn (radialResidual M)
      (domainSequence (analyticWidth a q) (analyticRadius x z) c 0)) :
    ∃ S0 : ScheduledStage h a c ν K 0, ctx.historyM S0 0=M := by
  obtain ⟨S0,hM⟩ := h.initial_stage M hchart hf hg hfr hgr
  exact ⟨S0,(ctx.history_initial S0).trans hM⟩

end ABCFlow.Moser

