/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCircleAngle
import ABCFlow.RotationAverage

/-! The same actual invariant circle as a radial graph in its output angle.
Its radial graph is 1-Lipschitz, with the original annulus margins. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

theorem ScheduleContext.traces_deck (u : ℝ) :
    ctx.angularTrace S0 (u+2*Real.pi)=ctx.angularTrace S0 u+2*Real.pi ∧
    ctx.radialTrace S0 (u+2*Real.pi)=ctx.radialTrace S0 u := by
  have hh : ctx.curveLimit S0 ((u+2*Real.pi : ℝ) : ℂ)=
      translate (2*Real.pi) (ctx.curveLimit S0 (u : ℂ)) := by
    simpa only [Int.cast_one,one_mul,Complex.ofReal_add] using
      ctx.curve_limit_deck S0 1 (ctx.real_angle_mem u)
  constructor
  · simpa only [angularTrace,translate,Complex.add_re,Complex.ofReal_re] using
      congrArg (fun p : ℂ × ℂ => p.1.re) hh
  · simpa only [radialTrace,translate] using congrArg (fun p : ℂ × ℂ => p.2.re) hh

theorem ScheduleContext.angle_order_iso_deck (u : ℝ) :
    ctx.angleOrderIso S0 (u+2*Real.pi)=ctx.angleOrderIso S0 u+2*Real.pi := by
  simpa only [ctx.angle_order_iso_apply S0] using (ctx.traces_deck S0 u).1

def ScheduleContext.graphRadiusReal (θ : ℝ) : ℝ :=
  ctx.radialTrace S0 ((ctx.angleOrderIso S0).symm θ)

theorem ScheduleContext.graph_radius_lipschitz : LipschitzWith 1 (ctx.graphRadiusReal S0) := by
  have hh := (ctx.radial_trace_lipschitz S0).comp (ctx.angle_inverse_lipschitz S0)
  norm_num at hh
  exact hh

theorem ScheduleContext.graph_radius_periodic :
    Function.Periodic (ctx.graphRadiusReal S0) (2*Real.pi) := by
  intro θ
  unfold graphRadiusReal
  rw [RotationAverage.inverse_deck (ctx.angleOrderIso S0) (ctx.angle_order_iso_deck S0)]
  exact (ctx.traces_deck S0 _).2

theorem ScheduleContext.graph_radius_bounds (θ : ℝ) :
    analyticRadius x z 0≤ctx.graphRadiusReal S0 θ ∧
    ctx.graphRadiusReal S0 θ≤ε-analyticRadius x z 0 := by
  constructor
  · exact ctx.radial_trace_lower S0 _
  · have hh := (abs_le.mp (ctx.trace_displacement_bounds S0 ((ctx.angleOrderIso S0).symm θ)).2).2
    have hu := ctx.upper_reserve
    change ctx.radialTrace S0 ((ctx.angleOrderIso S0).symm θ)≤_
    linarith

def ScheduleContext.graphRadius : Circle → ℝ :=
  CircleRadialLift.radius (ctx.graph_radius_periodic S0)

theorem ScheduleContext.graph_radius_continuous : Continuous (ctx.graphRadius S0) :=
  CircleRadialLift.radius_continuous (ctx.graph_radius_periodic S0)
    (ctx.graph_radius_lipschitz S0).continuous

theorem ScheduleContext.invariant_circle_radial_graph :
    Set.range (ctx.invariantCircle S0)=RadialGeometry.graph (ctx.graphRadius S0) := by
  ext ξ
  constructor
  · rintro ⟨w,rfl⟩
    obtain ⟨u,rfl⟩ := Circle.exp_surjective w
    refine ⟨Circle.exp (ctx.angleOrderIso S0 u),?_⟩
    change ctx.graphRadius S0 (Circle.exp (ctx.angleOrderIso S0 u)) •
      (Circle.exp (ctx.angleOrderIso S0 u) : ℂ)=ctx.invariantCircle S0 (Circle.exp u)
    rw [ctx.invariant_circle_exp S0,graphRadius,CircleRadialLift.radius_exp,
      graphRadiusReal,OrderIso.symm_apply_apply,ctx.angle_order_iso_apply S0]
    rfl
  · rintro ⟨w,rfl⟩
    obtain ⟨θ,rfl⟩ := Circle.exp_surjective w
    refine ⟨Circle.exp ((ctx.angleOrderIso S0).symm θ),?_⟩
    rw [ctx.invariant_circle_exp S0]
    change ctx.radialTrace S0 ((ctx.angleOrderIso S0).symm θ) •
      (Circle.exp (ctx.angularTrace S0 ((ctx.angleOrderIso S0).symm θ)) : ℂ)=
      ctx.graphRadius S0 (Circle.exp θ) • (Circle.exp θ : ℂ)
    rw [← ctx.angle_order_iso_apply S0,OrderIso.apply_symm_apply,
      graphRadius,CircleRadialLift.radius_exp]
    rfl

end ABCFlow.Moser

