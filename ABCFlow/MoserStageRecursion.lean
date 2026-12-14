/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserSchedule

/-! Choose each actual successor and its inverse together, then recurse.
The only initial analytic stage is the supplied stage at zero. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

structure ScheduleContext {C γ q x z : ℝ} (h : ScaleSeed C γ q x z)
    (a c ν ω ε : ℝ) (K : ℂ → ℂ) : Prop where
  width_pos : 0<a
  angular_reserve : (1+|γ|)*analyticRadius x z 0≤8*q
  radial_reserve : analyticRadius x z 0+2*componentSeq C γ q x z 0≤c
  upper_reserve : c+analyticRadius x z 0+2*componentSeq C γ q x z 0≤ε
  rotation : RotationEstimate ω C
  twist_ne : γ≠0
  frequency : ω=ν+γ*c
  intersection : ∀ ρ : Circle → ℝ, Continuous ρ → (∀ w, 0<ρ w) → (∀ w, ρ w<ε) →
    (RadialGeometry.graph ρ∩K '' RadialGeometry.graph ρ).Nonempty

structure StageSuccessor {C γ q x z a c ν : ℝ} {K : ℂ → ℂ}
    {h : ScaleSeed C γ q x z} (ω : ℝ) {n : ℕ} (S : ScheduledStage h a c ν K n) where
  next : ScheduledStage h a c ν K (n+1)
  inverse : OpenPartialHomeomorph (ℂ × ℂ) (ℂ × ℂ)
  oldH : ∀ j<n, next.H j=S.H j
  oldM : ∀ j≤n, next.M j=S.M j
  actualH : next.H n=correction (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ω γ
  actualM : next.M (n+1)=conjugate inverse
    (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ν γ
  source : inverse.source=domainSequence (controlWidth a q) (controlRadius x z) c (n+1)
  forward : (inverse : (ℂ × ℂ) → ℂ × ℂ)=
    changeMap (angularResidual (S.M n) ν γ) (radialResidual (S.M n)) ω γ

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}

theorem ScheduleContext.successor_exists (ctx : ScheduleContext h a c ν ω ε K)
    {n : ℕ} (S : ScheduledStage h a c ν K n) : Nonempty (StageSuccessor ω S) := by
  obtain ⟨S',e,hH,hM,hnewH,hnewM,hsource,hforward⟩ := h.extend_stage ctx.width_pos
    ctx.angular_reserve ctx.radial_reserve ctx.upper_reserve ctx.rotation
    ctx.twist_ne ctx.frequency ctx.intersection S
  exact ⟨⟨S',e,hH,hM,hnewH,hnewM,hsource,hforward⟩⟩

def ScheduleContext.successor (ctx : ScheduleContext h a c ν ω ε K)
    {n : ℕ} (S : ScheduledStage h a c ν K n) : StageSuccessor ω S :=
  Classical.choice (ctx.successor_exists S)

def ScheduleContext.stages (ctx : ScheduleContext h a c ν ω ε K)
    (S0 : ScheduledStage h a c ν K 0) : (n : ℕ) → ScheduledStage h a c ν K n
  | 0 => S0
  | n+1 => (ctx.successor (ctx.stages S0 n)).next

theorem ScheduleContext.stages_zero (ctx : ScheduleContext h a c ν ω ε K)
    (S0 : ScheduledStage h a c ν K 0) : ctx.stages S0 0=S0 := rfl

theorem ScheduleContext.stages_succ (ctx : ScheduleContext h a c ν ω ε K)
    (S0 : ScheduledStage h a c ν K 0) (n : ℕ) :
    ctx.stages S0 (n+1)=(ctx.successor (ctx.stages S0 n)).next := rfl

theorem ScheduleContext.stages_oldH (ctx : ScheduleContext h a c ν ω ε K)
    (S0 : ScheduledStage h a c ν K 0) (n : ℕ) :
    ∀ j<n, (ctx.stages S0 (n+1)).H j=(ctx.stages S0 n).H j :=
  (ctx.successor (ctx.stages S0 n)).oldH

theorem ScheduleContext.stages_oldM (ctx : ScheduleContext h a c ν ω ε K)
    (S0 : ScheduledStage h a c ν K 0) (n : ℕ) :
    ∀ j≤n, (ctx.stages S0 (n+1)).M j=(ctx.stages S0 n).M j :=
  (ctx.successor (ctx.stages S0 n)).oldM

end ABCFlow.Moser

