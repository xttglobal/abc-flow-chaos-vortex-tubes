/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserHistoryLimit

/-! Reality and deck equivariance pass to the same actual central-slice limit. -/
set_option autoImplicit false
noncomputable section
open scoped Topology
open Filter

namespace ABCFlow.RealPair

theorem continuous_imagPart : Continuous imagPart :=
  continuous_id.sub
    ((Complex.continuous_ofReal.comp (Complex.continuous_re.comp continuous_fst)).prodMk
      (Complex.continuous_ofReal.comp (Complex.continuous_re.comp continuous_snd)))

end ABCFlow.RealPair

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

include ctx in
theorem ScheduleContext.real_angle_mem (u : ℝ) : (u : ℂ)∈strip a := by
  simpa only [strip,Set.mem_setOf_eq,Complex.ofReal_im,abs_zero] using ctx.width_pos

theorem ScheduleContext.history_curve_real (n : ℕ) (u : ℝ) :
    imagPart (ctx.historyCurve S0 n (u : ℂ))=0 := by
  apply perturb_real (real_point u c)
  exact prefix_real n (fun j _ => ctx.history_real S0 j) (fun j _ => ctx.history_mapC S0 j)
    _ (ctx.central_slice_mem n (ctx.real_angle_mem u)) (real_point u c)

theorem ScheduleContext.curve_limit_real (u : ℝ) : imagPart (ctx.curveLimit S0 (u : ℂ))=0 := by
  have hh := continuous_imagPart.continuousAt.tendsto.comp
    (ctx.curve_tendsto S0 (ctx.real_angle_mem u))
  have he : (fun n => imagPart (ctx.historyCurve S0 n (u : ℂ)))=(fun _ : ℕ => 0) :=
    funext (fun n => ctx.history_curve_real S0 n u)
  simp only [Function.comp_def] at hh
  rw [he] at hh
  exact tendsto_nhds_unique hh tendsto_const_nhds

theorem ScheduleContext.history_curve_deck (n : ℕ) (k : ℤ) {w : ℂ} (hw : w∈strip a) :
    ctx.historyCurve S0 n (w+(((k : ℝ)*(2*Real.pi) : ℝ) : ℂ))=
      translate ((k : ℝ)*(2*Real.pi)) (ctx.historyCurve S0 n w) := by
  exact perturb_deck (prefix_deck n (fun j _ => ctx.history_deck S0 j k)
    (fun j _ => ctx.history_mapC S0 j) _ (ctx.central_slice_mem n hw))

theorem ScheduleContext.curve_limit_deck (k : ℤ) {w : ℂ} (hw : w∈strip a) :
    ctx.curveLimit S0 (w+(((k : ℝ)*(2*Real.pi) : ℝ) : ℂ))=
      translate ((k : ℝ)*(2*Real.pi)) (ctx.curveLimit S0 w) := by
  have hw' : w+(((k : ℝ)*(2*Real.pi) : ℝ) : ℂ)∈strip a := by
    simpa [strip] using hw
  have hL := ctx.curve_tendsto S0 hw'
  have hT : Continuous (translate ((k : ℝ)*(2*Real.pi))) :=
    (continuous_fst.add continuous_const).prodMk continuous_snd
  have hR := hT.continuousAt.tendsto.comp (ctx.curve_tendsto S0 hw)
  have he : (fun n => ctx.historyCurve S0 n (w+(((k : ℝ)*(2*Real.pi) : ℝ) : ℂ)))=
      (fun n => translate ((k : ℝ)*(2*Real.pi)) (ctx.historyCurve S0 n w)) :=
    funext (fun n => ctx.history_curve_deck S0 n k hw)
  rw [he] at hL
  exact tendsto_nhds_unique hL hR

theorem ScheduleContext.curve_limit_analytic : AnalyticOnNhd ℂ (ctx.curveLimit S0) (strip a) :=
  (ctx.curve_limit_differentiable S0).analyticOnNhd (strip_open a)

end ABCFlow.Moser

