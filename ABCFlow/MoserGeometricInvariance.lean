/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserGeometricLimit
import ABCFlow.AnalyticInvariantLift

/-! The geometric schedule derives every remaining scalar gate of the actual
generic invariant-limit theorem. No new analytic initialization is assumed. -/
set_option autoImplicit false
noncomputable section
open scoped Topology
open Filter

namespace ABCFlow.Moser.Geometric
open Cohomological NearIdentity RealPair

variable {C γ q R d : ℝ} (h : Seed C γ q R d)
include h

theorem Seed.error_bounds (n : ℕ) :
    0 ≤ errorSeq d n ∧ errorSeq d n ≤ radiusSeq R n/16 ∧
      errorSeq d n ≤ componentSeq C γ q d n := by
  have hd := h.error_seq_nonneg n
  have hq := loss_seq_bounds h.q_pos h.q_le_one n
  have hJ := coefficient_budget_one (γ := γ) h.C_nonneg hq.1 hq.2
  have hb : errorSeq d n ≤ componentSeq C γ q d n := by
    simpa only [one_mul, componentSeq] using mul_le_mul_of_nonneg_right hJ hd
  exact ⟨hd, hb.trans (h.local_margins n).1, hb⟩

theorem Seed.error_tendsto : Tendsto (errorSeq d) atTop (𝓝 0) := by
  have ht : Tendsto (fun n : ℕ => componentSeq C γ q d 0*(1/2 : ℝ)^n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (by norm_num : (0 : ℝ) ≤ 1/2) (by norm_num : (1/2 : ℝ) < 1)).const_mul
      (componentSeq C γ q d 0)
  exact squeeze_zero (fun n => (h.error_bounds n).1)
    (fun n => (h.error_bounds n).2.2.trans (dyadic_decay (fun j => (h.budget_decay j).1) n)) ht

variable {a c ν ω ε : ℝ} {K : ℂ → ℂ}

theorem Context.invariance_bounds (ctx : Context h a c ν ω ε K) :
    InvarianceBounds (analyticWidth a q) (radiusSeq R) (controlRadiusSeq R)
      (errorSeq d) c ν γ ω a (2*componentSeq C γ q d 0) := by
  refine ⟨ctx.a_pos, fun n => (h.width_lower (a := a) n).1.le,
    fun n => (h.radius_bounds n).1, fun n => (h.error_bounds n).1,
    ?_, h.error_tendsto, ctx.frequency, ?_⟩
  · intro n
    have hd := (h.error_bounds n).2.1
    have hsub := (h.domain_inclusions (a := a) n).2.1
    linarith [(h.radius_bounds n).1]
  · have hB : componentSeq C γ q d 0 ≤ radiusSeq R 0/16 := (h.local_margins 0).1
    linarith [(h.radius_bounds 0).1]

theorem Context.limit_invariant (ctx : Context h a c ν ω ε K)
    (S0 : ScheduledStage h a c ν K 0) (u : ℝ) :
    ctx.historyContext.historyM S0 0 (ctx.historyContext.curveLimit S0 (u : ℂ))=
      ctx.historyContext.curveLimit S0 ((u+ω : ℝ) : ℂ) ∧
    K (polarReal (ctx.historyContext.curveLimit S0 (u : ℂ)))=
      polarReal (ctx.historyContext.curveLimit S0 ((u+ω : ℝ) : ℂ)) :=
  ⟨ctx.historyContext.curve_limit_invariant S0 (h.slice_bounds a) (Context.invariance_bounds h ctx) u,
    ctx.historyContext.curve_limit_planar_invariant S0 (h.slice_bounds a)
      (Context.invariance_bounds h ctx) u⟩

def Context.invariantLift (ctx : Context h a c ν ω ε K)
    (S0 : ScheduledStage h a c ν K 0) :
    AnalyticInvariantLift K ω (S0.M 0)
      (domainSequence (analyticWidth a q) (radiusSeq R) c 0) :=
  ctx.historyContext.invariantLift S0 (h.slice_bounds a) (Context.invariance_bounds h ctx)
    (by linarith [ctx.lower, h.radius_pos])

end ABCFlow.Moser.Geometric

