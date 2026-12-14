/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserLimitPolar

/-! The actual periodic limit descends to an embedded invariant circle.
The circle coordinate is the input rotation phase, not the output polar angle. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

def ScheduleContext.invariantCircle (w : Circle) : ℂ :=
  (ctx.planar_param_periodic S0).lift (AddCircle.homeomorphCircle'.symm w)

theorem ScheduleContext.invariant_circle_exp (u : ℝ) :
    ctx.invariantCircle S0 (Circle.exp u)=ctx.planarParam S0 u := by
  unfold invariantCircle
  rw [← AddCircle.homeomorphCircle'_apply_mk u,Homeomorph.symm_apply_apply]
  exact Function.Periodic.lift_coe (ctx.planar_param_periodic S0) u

theorem ScheduleContext.invariant_circle_continuous : Continuous (ctx.invariantCircle S0) := by
  have hh : Continuous ((ctx.planar_param_periodic S0).lift : AddCircle (2*Real.pi) → ℂ) := by
    unfold Function.Periodic.lift
    exact (ctx.planar_param_continuous S0).quotient_liftOn' _
  exact hh.comp AddCircle.homeomorphCircle'.symm.continuous

theorem ScheduleContext.invariant_circle_injective : Function.Injective (ctx.invariantCircle S0) := by
  intro w v he
  obtain ⟨u,rfl⟩ := Circle.exp_surjective w
  obtain ⟨t,rfl⟩ := Circle.exp_surjective v
  rw [ctx.invariant_circle_exp S0 u,ctx.invariant_circle_exp S0 t] at he
  exact ctx.planar_param_fibers S0 he

theorem ScheduleContext.invariant_circle_embedding : Topology.IsClosedEmbedding (ctx.invariantCircle S0) :=
  (ctx.invariant_circle_continuous S0).isClosedEmbedding (ctx.invariant_circle_injective S0)

theorem ScheduleContext.invariant_circle_conjugacy (w : Circle) :
    K (ctx.invariantCircle S0 w)=ctx.invariantCircle S0 (w*Circle.exp ω) := by
  obtain ⟨u,rfl⟩ := Circle.exp_surjective w
  rw [← Circle.exp_add,ctx.invariant_circle_exp S0 u,ctx.invariant_circle_exp S0 (u+ω)]
  exact ctx.curve_limit_planar_invariant S0 u

theorem ScheduleContext.invariant_circle_range :
    K '' Set.range (ctx.invariantCircle S0)=Set.range (ctx.invariantCircle S0) := by
  ext p
  constructor
  · rintro ⟨q,⟨w,rfl⟩,rfl⟩
    exact ⟨w*Circle.exp ω,(ctx.invariant_circle_conjugacy S0 w).symm⟩
  · rintro ⟨w,rfl⟩
    refine ⟨ctx.invariantCircle S0 (w*(Circle.exp ω)⁻¹),⟨w*(Circle.exp ω)⁻¹,rfl⟩,?_⟩
    rw [ctx.invariant_circle_conjugacy S0]
    simp only [mul_assoc,inv_mul_cancel,mul_one]

end ABCFlow.Moser

