/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCircleImmersion

/-! The actual invariant curve's angular coordinate is an order isomorphism,
with a quantitatively controlled inverse. Radial regularity is also retained. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal

namespace ABCFlow.Moser
open Cohomological

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

theorem ScheduleContext.trace_displacement_bounds (u : ℝ) :
    |ctx.angularTrace S0 u-u|≤2*componentSeq C γ q x z 0 ∧
    |ctx.radialTrace S0 u-c|≤2*componentSeq C γ q x z 0 := by
  have hh := ctx.curve_limit_displacement S0 (ctx.real_angle_mem u)
  constructor
  · have hp := (Complex.abs_re_le_norm
      (ctx.curveLimit S0 (u : ℂ)-((u : ℂ),(c : ℂ))).1).trans ((norm_fst_le _).trans hh)
    simpa only [angularTrace,Prod.fst_sub,Complex.sub_re,Complex.ofReal_re] using hp
  · have hp := (Complex.abs_re_le_norm
      (ctx.curveLimit S0 (u : ℂ)-((u : ℂ),(c : ℂ))).2).trans ((norm_snd_le _).trans hh)
    simpa only [radialTrace,Prod.snd_sub,Complex.sub_re,Complex.ofReal_re] using hp

theorem ScheduleContext.angular_displacement_lipschitz :
    LipschitzWith (1/2 : ℝ≥0) (fun u => ctx.angularTrace S0 u-u) := by
  apply lipschitzWith_iff_norm_sub_le.mpr
  intro u v
  simpa only [NNReal.coe_div,NNReal.coe_one,NNReal.coe_ofNat,Real.norm_eq_abs]
    using ctx.angular_displacement_lip S0 u v

theorem ScheduleContext.radial_trace_lipschitz :
    LipschitzWith (1/2 : ℝ≥0) (ctx.radialTrace S0) := by
  apply lipschitzWith_iff_norm_sub_le.mpr
  intro u v
  have hh := ctx.limit_displacement_lipschitz S0 (ctx.real_angle_mem u) (ctx.real_angle_mem v)
  have hp := (Complex.abs_re_le_norm
    (((ctx.curveLimit S0 (u : ℂ)-((u : ℂ),(c : ℂ)))-
      (ctx.curveLimit S0 (v : ℂ)-((v : ℂ),(c : ℂ)))).2)).trans ((norm_snd_le _).trans hh)
  simpa only [radialTrace,Prod.snd_sub,Complex.sub_re,Complex.ofReal_re,
    sub_sub_sub_cancel_right,← Complex.ofReal_sub,Complex.norm_real,Real.norm_eq_abs,
    NNReal.coe_div,NNReal.coe_one,NNReal.coe_ofNat] using hp

def ScheduleContext.angleOrderIso : ℝ ≃o ℝ :=
  RealAngleGraph.angleEquiv (ctx.angular_displacement_lipschitz S0) (by norm_num)
    (fun u => (ctx.trace_displacement_bounds S0 u).1)

theorem ScheduleContext.angle_order_iso_apply (u : ℝ) :
    ctx.angleOrderIso S0 u=ctx.angularTrace S0 u := by
  change u+(ctx.angularTrace S0 u-u)=ctx.angularTrace S0 u
  ring

theorem ScheduleContext.angular_trace_separation (u v : ℝ) :
    |u-v|≤2*|ctx.angularTrace S0 u-ctx.angularTrace S0 v| := by
  have hh := norm_sub_le (ctx.angularTrace S0 u-ctx.angularTrace S0 v)
    ((ctx.angularTrace S0 u-u)-(ctx.angularTrace S0 v-v))
  have he : (ctx.angularTrace S0 u-ctx.angularTrace S0 v)-
      ((ctx.angularTrace S0 u-u)-(ctx.angularTrace S0 v-v))=u-v := by ring
  rw [he] at hh
  simp only [Real.norm_eq_abs] at hh
  linarith [ctx.angular_displacement_lip S0 u v]

theorem ScheduleContext.angle_inverse_lipschitz :
    LipschitzWith 2 (ctx.angleOrderIso S0).symm := by
  apply lipschitzWith_iff_norm_sub_le.mpr
  intro u v
  have hh := ctx.angular_trace_separation S0 ((ctx.angleOrderIso S0).symm u)
    ((ctx.angleOrderIso S0).symm v)
  rw [← ctx.angle_order_iso_apply S0,← ctx.angle_order_iso_apply S0,
    OrderIso.apply_symm_apply,OrderIso.apply_symm_apply] at hh
  simpa only [Real.norm_eq_abs,NNReal.coe_ofNat] using hh

end ABCFlow.Moser

