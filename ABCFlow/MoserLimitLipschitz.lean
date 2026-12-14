/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserHistoryLimit

/-! Quantitative separation of the actual limit follows from small displacement,
not merely from injectivity of the finite approximants. -/
set_option autoImplicit false
noncomputable section
open scoped Topology
open Filter

namespace ABCFlow.Moser
open Cohomological NearIdentity

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

theorem ScheduleContext.curve_displacement_lipschitz (n : ℕ) {w v : ℂ}
    (hw : w∈strip a) (hv : v∈strip a) :
    ‖(ctx.historyCurve S0 n w-(w,(c : ℂ)))-
      (ctx.historyCurve S0 n v-(v,(c : ℂ)))‖≤(1/2)*‖w-v‖ := by
  have hh := lipschitzOnWith_iff_norm_sub_le.mp (ctx.accumulated_lipschitz S0 n)
    (ctx.central_slice_mem n hw) (ctx.central_slice_mem n hv)
  have he : ‖(w,(c : ℂ))-(v,(c : ℂ))‖=‖w-v‖ := by simp [Prod.norm_def]
  rw [he] at hh
  have hb := hh.trans (mul_le_mul_of_nonneg_right (h.total_budgets n).2.1 (norm_nonneg (w-v)))
  simpa only [historyCurve,perturb,add_sub_cancel_left] using hb

theorem ScheduleContext.limit_displacement_lipschitz {w v : ℂ}
    (hw : w∈strip a) (hv : v∈strip a) :
    ‖(ctx.curveLimit S0 w-(w,(c : ℂ)))-
      (ctx.curveLimit S0 v-(v,(c : ℂ)))‖≤(1/2)*‖w-v‖ := by
  have hh := (((ctx.curve_tendsto S0 hw).sub_const (w,(c : ℂ))).sub
    ((ctx.curve_tendsto S0 hv).sub_const (v,(c : ℂ)))).norm
  exact le_of_tendsto hh (Eventually.of_forall (fun n => ctx.curve_displacement_lipschitz S0 n hw hv))

theorem ScheduleContext.curve_limit_separation {w v : ℂ}
    (hw : w∈strip a) (hv : v∈strip a) :
    (1/2)*‖w-v‖≤‖ctx.curveLimit S0 w-ctx.curveLimit S0 v‖ := by
  have hd := ctx.limit_displacement_lipschitz S0 hw hv
  have hh := norm_sub_le (ctx.curveLimit S0 w-ctx.curveLimit S0 v)
    ((ctx.curveLimit S0 w-(w,(c : ℂ)))-(ctx.curveLimit S0 v-(v,(c : ℂ))))
  have he : (ctx.curveLimit S0 w-ctx.curveLimit S0 v)-
      ((ctx.curveLimit S0 w-(w,(c : ℂ)))-(ctx.curveLimit S0 v-(v,(c : ℂ))))=
      (w,(c : ℂ))-(v,(c : ℂ)) := by abel
  rw [he] at hh
  have hn : ‖(w,(c : ℂ))-(v,(c : ℂ))‖=‖w-v‖ := by simp [Prod.norm_def]
  rw [hn] at hh
  linarith

theorem ScheduleContext.curve_limit_injOn : Set.InjOn (ctx.curveLimit S0) (strip a) := by
  intro w hw v hv he
  have hh := ctx.curve_limit_separation S0 hw hv
  rw [he,sub_self,norm_zero] at hh
  have hn : ‖w-v‖=0 := by linarith [norm_nonneg (w-v)]
  exact sub_eq_zero.mp (norm_eq_zero.mp hn)

end ABCFlow.Moser

