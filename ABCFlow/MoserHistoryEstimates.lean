/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserHistoryGeometry

/-! Uniform estimates for actual accumulated changes on the fixed central slice.
Every estimate is derived from the constructed history and initial scalar seed. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators

namespace ABCFlow.Moser
open Cohomological NearIdentity

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)
local notation "𝒞" => domainSequence (controlWidth a q) (controlRadius x z) c

theorem ScheduleContext.history_norm (n : ℕ) {p : ℂ × ℂ} (hp : p∈𝒞 (n+1)) :
    ‖ctx.historyH S0 n p‖≤componentSeq C γ q x z n := by
  rw [Prod.norm_def]
  exact max_le (ctx.history_bounds S0 n p hp).1 (ctx.history_bounds S0 n p hp).2

theorem ScheduleContext.accumulated_lipschitz (n : ℕ) :
    LipschitzOnWith (lipBudget h.lipschitzSeq n) (accumulated (ctx.historyH S0) n) (𝒞 n) :=
  prefix_lipschitz n (fun j _ => ctx.history_lipschitz S0 j) (fun j _ => ctx.history_mapC S0 j)

theorem ScheduleContext.accumulated_norm (n : ℕ) {p : ℂ × ℂ} (hp : p∈𝒞 n) :
    ‖accumulated (ctx.historyH S0) n p‖≤2*componentSeq C γ q x z 0 :=
  (prefix_norm (S := 𝒞) n (fun j _ p hp => ctx.history_norm S0 j hp)
    (fun j _ => ctx.history_mapC S0 j) p hp).trans (h.total_budgets n).1

theorem ScheduleContext.accumulated_increment (n : ℕ) {p : ℂ × ℂ} (hp : p∈𝒞 (n+1)) :
    ‖perturb (accumulated (ctx.historyH S0) (n+1)) p-
      perturb (accumulated (ctx.historyH S0) n) p‖≤2*componentSeq C γ q x z n := by
  have hnest := h.domain_inclusions (a := a) n
  have hh := prefix_increment (S := 𝒞) n
    (fun j _ => ctx.history_lipschitz S0 j) (fun j _ => ctx.history_mapC S0 j)
    (fun p hp => ctx.history_norm S0 n hp) (polydomain_mono hnest.2.2.1 hnest.2.2.2)
    (ctx.history_mapC S0 n) hp
  have hL : 1+(lipBudget h.lipschitzSeq n : ℝ)≤2 := by
    linarith [(h.total_budgets n).2.1]
  exact hh.trans (mul_le_mul_of_nonneg_right hL (h.component_nonneg n))

include ctx in
theorem ScheduleContext.central_slice_mem (n : ℕ) {w : ℂ} (hw : w∈strip a) :
    (w,(c : ℂ))∈𝒞 n := by
  have hb : 0<controlRadius x z n := by
    cases n with
    | zero => exact (h.radius_bounds 0).1
    | succ n => exact div_pos (h.radius_bounds n).1 (by norm_num)
  exact ⟨hw.trans (h.width_lower n).2,Metric.mem_ball_self hb⟩

def ScheduleContext.historyCurve (n : ℕ) (w : ℂ) : ℂ × ℂ :=
  perturb (accumulated (ctx.historyH S0) n) (w,(c : ℂ))

theorem ScheduleContext.curve_increment (n : ℕ) {w : ℂ} (hw : w∈strip a) :
    ‖ctx.historyCurve S0 (n+1) w-ctx.historyCurve S0 n w‖≤
      (2*componentSeq C γ q x z 0)*(1/2)^n := by
  have hh := ctx.accumulated_increment S0 n (ctx.central_slice_mem (n+1) hw)
  have hd := dyadic_decay (fun i => (h.budget_decay i).1) n
  change ‖perturb (accumulated (ctx.historyH S0) (n+1)) (w,(c : ℂ))-
    perturb (accumulated (ctx.historyH S0) n) (w,(c : ℂ))‖≤_
  linarith only [hh,hd]

theorem ScheduleContext.curve_displacement (n : ℕ) {w : ℂ} (hw : w∈strip a) :
    ‖ctx.historyCurve S0 n w-(w,(c : ℂ))‖≤2*componentSeq C γ q x z 0 := by
  simpa only [historyCurve,perturb,add_sub_cancel_left] using
    ctx.accumulated_norm S0 n (ctx.central_slice_mem n hw)

end ABCFlow.Moser

