/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserLimitCircle

/-! A genuine holomorphic extension of the real-angle planar trace.
The real polar bookkeeping map itself is not holomorphic on complex pairs. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological RealPair

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

def ScheduleContext.planarExtension (w : ℂ) : ℂ :=
  (ctx.curveLimit S0 w).2*Complex.exp ((ctx.curveLimit S0 w).1*Complex.I)

theorem ScheduleContext.planar_extension_analytic :
    AnalyticOnNhd ℂ (ctx.planarExtension S0) (strip a) := by
  have hh := ctx.curve_limit_differentiable S0
  exact (hh.snd.mul (hh.fst.mul_const Complex.I).cexp).analyticOnNhd (strip_open a)

theorem ScheduleContext.planar_extension_trace (u : ℝ) :
    ctx.planarExtension S0 (u : ℂ)=ctx.planarParam S0 u := by
  have hr := eq_realPart (ctx.curve_limit_real S0 u)
  have h₁ : (ctx.curveLimit S0 (u : ℂ)).1=((ctx.curveLimit S0 (u : ℂ)).1.re : ℂ) :=
    congrArg Prod.fst hr
  have h₂ : (ctx.curveLimit S0 (u : ℂ)).2=((ctx.curveLimit S0 (u : ℂ)).2.re : ℂ) :=
    congrArg Prod.snd hr
  change (ctx.curveLimit S0 (u : ℂ)).2*Complex.exp ((ctx.curveLimit S0 (u : ℂ)).1*Complex.I)=
    (ctx.curveLimit S0 (u : ℂ)).2.re • (Circle.exp (ctx.curveLimit S0 (u : ℂ)).1.re : ℂ)
  rw [Complex.real_smul,Circle.coe_exp,← h₁,← h₂]

theorem ScheduleContext.invariant_circle_annulus (w : Circle) :
    analyticRadius x z 0≤‖ctx.invariantCircle S0 w‖ ∧
      ‖ctx.invariantCircle S0 w‖≤ε-analyticRadius x z 0 := by
  obtain ⟨u,rfl⟩ := Circle.exp_surjective w
  rw [ctx.invariant_circle_exp S0 u]
  change analyticRadius x z 0≤‖polarReal (ctx.curveLimit S0 (u : ℂ))‖ ∧
    ‖polarReal (ctx.curveLimit S0 (u : ℂ))‖≤ε-analyticRadius x z 0
  rw [polarReal_norm,abs_of_pos (ctx.curve_limit_radial_pos S0 u)]
  have hh := (Complex.abs_re_le_norm ((ctx.curveLimit S0 (u : ℂ)).2-(c : ℂ))).trans
    ((norm_snd_le (ctx.curveLimit S0 (u : ℂ)-((u : ℂ),(c : ℂ)))).trans
      (ctx.curve_limit_displacement S0 (ctx.real_angle_mem u)))
  simp only [Complex.sub_re,Complex.ofReal_re] at hh
  have hb := abs_le.mp hh
  constructor <;> linarith [ctx.radial_reserve,ctx.upper_reserve]

end ABCFlow.Moser

