/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserPolarDerivative

/-! The actual real-angle parametrization is regular, with a quantitative
derivative lower bound. This does not assert regularity across frequencies. -/
set_option autoImplicit false
noncomputable section
open scoped Topology
open Filter

namespace ABCFlow.Moser
open Cohomological

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

def ScheduleContext.angularTrace (u : ℝ) : ℝ := (ctx.curveLimit S0 (u : ℂ)).1.re
def ScheduleContext.radialTrace (u : ℝ) : ℝ := (ctx.curveLimit S0 (u : ℂ)).2.re

theorem ScheduleContext.traces_differentiable :
    Differentiable ℝ (ctx.angularTrace S0) ∧ Differentiable ℝ (ctx.radialTrace S0) := by
  have hh (u : ℝ) := (ctx.curve_limit_differentiable S0).differentiableAt
    ((strip_open a).mem_nhds (ctx.real_angle_mem u))
  exact ⟨fun u => (hh u).fst.hasDerivAt.real_of_complex.differentiableAt,
    fun u => (hh u).snd.hasDerivAt.real_of_complex.differentiableAt⟩

theorem ScheduleContext.angular_displacement_lip (u v : ℝ) :
    |(ctx.angularTrace S0 u-u)-(ctx.angularTrace S0 v-v)|≤(1/2)*|u-v| := by
  have hh := ctx.limit_displacement_lipschitz S0 (ctx.real_angle_mem u) (ctx.real_angle_mem v)
  have hp := (Complex.abs_re_le_norm
    (((ctx.curveLimit S0 (u : ℂ)-((u : ℂ),(c : ℂ)))-
      (ctx.curveLimit S0 (v : ℂ)-((v : ℂ),(c : ℂ)))).1)).trans ((norm_fst_le _).trans hh)
  simpa only [angularTrace,Prod.fst_sub,Complex.sub_re,Complex.ofReal_re,
    ← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs] using hp

theorem ScheduleContext.angular_deriv_lower (u : ℝ) :
    1/2≤deriv (ctx.angularTrace S0) u := by
  have hh := ((ctx.traces_differentiable S0).1 u).hasDerivAt.sub (hasDerivAt_id u)
  have hb := hh.le_of_lip' (by norm_num : (0 : ℝ)≤1/2)
    (Eventually.of_forall (fun v => by
      simpa only [Real.norm_eq_abs, Pi.sub_apply, id_eq] using ctx.angular_displacement_lip S0 v u))
  have ha : |deriv (ctx.angularTrace S0) u-1|≤1/2 := by simpa only [Real.norm_eq_abs] using hb
  linarith [(abs_le.mp ha).1]

theorem ScheduleContext.radial_trace_lower (u : ℝ) :
    analyticRadius x z 0≤ctx.radialTrace S0 u := by
  have hh := (ctx.invariant_circle_annulus S0 (Circle.exp u)).1
  rw [ctx.invariant_circle_exp S0 u,planarParam,polarReal_norm,
    abs_of_pos (ctx.curve_limit_radial_pos S0 u)] at hh
  exact hh

theorem ScheduleContext.planar_param_hasDerivAt (u : ℝ) :
    HasDerivAt (ctx.planarParam S0)
      ((((deriv (ctx.radialTrace S0) u : ℝ) : ℂ)+
        (ctx.radialTrace S0 u : ℂ)*((deriv (ctx.angularTrace S0) u : ℝ) : ℂ)*Complex.I)*
        Complex.exp ((ctx.angularTrace S0 u : ℂ)*Complex.I)) u := by
  change HasDerivAt (fun v : ℝ => polarReal (ctx.curveLimit S0 (v : ℂ))) _ u
  have hh := real_polar_hasDerivAt ((ctx.traces_differentiable S0).1 u).hasDerivAt
    ((ctx.traces_differentiable S0).2 u).hasDerivAt
  simpa only [planarParam,polarReal,angularTrace,radialTrace,Complex.real_smul,Circle.coe_exp] using hh

theorem ScheduleContext.planar_param_deriv_lower (u : ℝ) :
    analyticRadius x z 0/2≤‖deriv (ctx.planarParam S0) u‖ := by
  rw [(ctx.planar_param_hasDerivAt S0 u).deriv]
  exact real_polar_derivative_norm (h.radius_bounds 0).1.le
    (ctx.radial_trace_lower S0 u) (ctx.angular_deriv_lower S0 u)

theorem ScheduleContext.planar_param_deriv_ne (u : ℝ) : deriv (ctx.planarParam S0) u≠0 := by
  intro he
  have hh := ctx.planar_param_deriv_lower S0 u
  rw [he,norm_zero] at hh
  linarith [(h.radius_bounds 0).1]

theorem ScheduleContext.planar_extension_deriv_eq (u : ℝ) :
    deriv (ctx.planarExtension S0) (u : ℂ)=deriv (ctx.planarParam S0) u := by
  have hh := ((ctx.planar_extension_analytic S0) _ (ctx.real_angle_mem u)).differentiableAt.hasDerivAt.comp_ofReal
  have he : (fun v : ℝ => ctx.planarExtension S0 (v : ℂ))=ctx.planarParam S0 :=
    funext (ctx.planar_extension_trace S0)
  rw [he] at hh
  exact hh.deriv.symm

theorem ScheduleContext.planar_extension_deriv_ne (u : ℝ) :
    deriv (ctx.planarExtension S0) (u : ℂ)≠0 := by
  rw [ctx.planar_extension_deriv_eq S0 u]
  exact ctx.planar_param_deriv_ne S0 u

end ABCFlow.Moser

