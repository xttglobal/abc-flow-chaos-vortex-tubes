/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserLimitInvariance
import ABCFlow.MoserLimitLipschitz

/-! Positive polar coordinates and exact fibers for the actual limiting curve. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological RealPair

theorem polarReal_continuous : Continuous polarReal :=
  (Complex.continuous_re.comp continuous_snd).smul
    (continuous_subtype_val.comp (Circle.exp.continuous.comp
      (Complex.continuous_re.comp continuous_fst)))

theorem polarReal_int_translate (p : ℂ × ℂ) (k : ℤ) :
    polarReal (translate ((k : ℝ)*(2*Real.pi)) p)=polarReal p := by
  have he : Circle.exp (p.1.re+(k : ℝ)*(2*Real.pi))=Circle.exp p.1.re :=
    Circle.exp_eq_exp.mpr ⟨k,rfl⟩
  simpa only [polarReal,translate,Complex.add_re,Complex.ofReal_re,he]

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

def ScheduleContext.planarParam (u : ℝ) : ℂ := polarReal (ctx.curveLimit S0 (u : ℂ))

theorem ScheduleContext.curve_limit_radial_pos (u : ℝ) : 0<(ctx.curveLimit S0 (u : ℂ)).2.re := by
  have hh := (Complex.abs_re_le_norm ((ctx.curveLimit S0 (u : ℂ)).2-(c : ℂ))).trans
    ((norm_snd_le (ctx.curveLimit S0 (u : ℂ)-((u : ℂ),(c : ℂ)))).trans
      (ctx.curve_limit_displacement S0 (ctx.real_angle_mem u)))
  simp only [Complex.sub_re,Complex.ofReal_re] at hh
  have hb := (abs_le.mp hh).1
  linarith [ctx.radial_reserve,(h.radius_bounds 0).1]

theorem ScheduleContext.planar_param_continuous : Continuous (ctx.planarParam S0) := by
  have hc : Continuous (fun u : ℝ => ctx.curveLimit S0 (u : ℂ)) := by
    apply continuous_iff_continuousAt.mpr
    intro u
    exact ((ctx.curve_limit_differentiable S0).continuousOn.continuousAt
      ((strip_open a).mem_nhds (ctx.real_angle_mem u))).comp Complex.continuous_ofReal.continuousAt
  exact polarReal_continuous.comp hc

theorem ScheduleContext.planar_param_periodic : Function.Periodic (ctx.planarParam S0) (2*Real.pi) := by
  intro u
  have hh := ctx.curve_limit_deck S0 (1 : ℤ) (ctx.real_angle_mem u)
  simp only [Int.cast_one,one_mul] at hh
  change polarReal (ctx.curveLimit S0 ((u+2*Real.pi : ℝ) : ℂ))=polarReal (ctx.curveLimit S0 (u : ℂ))
  rw [Complex.ofReal_add,hh]
  simpa only [Int.cast_one,one_mul] using polarReal_int_translate (ctx.curveLimit S0 (u : ℂ)) (1 : ℤ)

theorem ScheduleContext.planar_param_fibers {u v : ℝ}
    (he : ctx.planarParam S0 u=ctx.planarParam S0 v) : Circle.exp u=Circle.exp v := by
  obtain ⟨k,hk⟩ := polarReal_eq_deck (ctx.curve_limit_real S0 u) (ctx.curve_limit_real S0 v)
    (ctx.curve_limit_radial_pos S0 u) (ctx.curve_limit_radial_pos S0 v) he
  have hd := ctx.curve_limit_deck S0 k (ctx.real_angle_mem v)
  have hm : ((v+(k : ℝ)*(2*Real.pi) : ℝ) : ℂ)∈strip a := ctx.real_angle_mem _
  have heq : (u : ℂ)=((v+(k : ℝ)*(2*Real.pi) : ℝ) : ℂ) :=
    ctx.curve_limit_injOn S0 (ctx.real_angle_mem u) hm (by
      rw [Complex.ofReal_add]
      exact hk.trans hd.symm)
  exact Circle.exp_eq_exp.mpr ⟨k,Complex.ofReal_injective heq⟩

end ABCFlow.Moser

