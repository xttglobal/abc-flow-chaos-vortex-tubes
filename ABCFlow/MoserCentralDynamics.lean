/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserLimitSymmetries
import ABCFlow.MoserHistoryInputs

/-! Real central points and their current-map images belong to the control
domain. Literal residuals approximate the fixed rotation with an error tending to zero. -/
set_option autoImplicit false
noncomputable section
open scoped Topology
open Filter

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}

theorem ScaleSeed.error_bounds (h : ScaleSeed C γ q x z) (n : ℕ) :
    0≤errorSize x z n ∧ errorSize x z n≤analyticRadius x z n/16 ∧
      errorSize x z n≤componentSeq C γ q x z n := by
  have hd : 0≤errorSize x z n :=
    pow_nonneg (scalar_seq_invariants h.x_pos h.z_pos h.z_small h.x_le n).2.2.1.le 9
  have hq := loss_seq_bounds h.q_pos h.q_le_one n
  have hJ := coefficient_budget_one (γ := γ) h.C_nonneg hq.1 hq.2
  have hb : errorSize x z n≤componentSeq C γ q x z n := by
    simpa only [one_mul,componentSeq,errorSize] using mul_le_mul_of_nonneg_right hJ hd
  have hm := scalar_seq_local_margins h.C_nonneg h.q_pos h.q_le_one h.x_pos h.z_pos
    h.z_small h.x_le h.threshold n
  exact ⟨hd,hb.trans hm.1,hb⟩

theorem ScaleSeed.error_tendsto (h : ScaleSeed C γ q x z) :
    Tendsto (errorSize x z) atTop (𝓝 0) := by
  have ht : Tendsto (fun n : ℕ => componentSeq C γ q x z 0*(1/2 : ℝ)^n) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one
      (by norm_num : (0 : ℝ)≤1/2) (by norm_num : (1/2 : ℝ)<1)).const_mul
      (componentSeq C γ q x z 0)
  exact squeeze_zero (fun n => (h.error_bounds n).1)
    (fun n => (h.error_bounds n).2.2.trans (dyadic_decay (fun j => (h.budget_decay j).1) n)) ht

variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

include ctx in
theorem ScheduleContext.central_dynamics_mem (n : ℕ) (u : ℝ) :
    ((u : ℂ),(c : ℂ))∈domainSequence (analyticWidth a q) (analyticRadius x z) c n :=
  ⟨(ctx.real_angle_mem u).trans (h.width_lower n).1,Metric.mem_ball_self (h.radius_bounds n).1⟩

theorem ScheduleContext.central_map_real (n : ℕ) (u : ℝ) :
    imagPart (ctx.historyM S0 n ((u : ℂ),(c : ℂ)))=0 := by
  have hf := ctx.history_families S0 n
  rw [← ctx.history_twistMap S0 n]
  exact twistMap_real hf.2.2.1 hf.2.2.2 (ctx.central_dynamics_mem n u) (real_point u c)

theorem ScheduleContext.central_rotation_error (n : ℕ) (u : ℝ) :
    ‖ctx.historyM S0 n ((u : ℂ),(c : ℂ))-(((u+ω : ℝ) : ℂ),(c : ℂ))‖≤errorSize x z n := by
  have hf := ctx.history_families S0 n
  have hp := ctx.central_dynamics_mem n u
  have he : ctx.historyM S0 n ((u : ℂ),(c : ℂ))-(((u+ω : ℝ) : ℂ),(c : ℂ))=
      (angularResidual (ctx.historyM S0 n) ν γ ((u : ℂ),(c : ℂ)),
       radialResidual (ctx.historyM S0 n) ((u : ℂ),(c : ℂ))) := by
    apply Prod.ext
    · simp [angularResidual,ctx.frequency]
      <;> ring
    · rfl
  rw [he,Prod.norm_def]
  exact max_le (hf.1.bound _ hp.1 _ hp.2) (hf.2.1.bound _ hp.1 _ hp.2)

theorem ScheduleContext.central_map_mem (n : ℕ) (u : ℝ) :
    ctx.historyM S0 n ((u : ℂ),(c : ℂ))∈
      domainSequence (controlWidth a q) (controlRadius x z) c n := by
  have hr := (imag_eq_zero_iff _).mp (ctx.central_map_real S0 n u)
  have hd := h.error_bounds n
  have hR := h.radius_bounds n
  have hsub := h.domain_inclusions (a := a) n
  constructor
  · change |(ctx.historyM S0 n ((u : ℂ),(c : ℂ))).1.im|<controlWidth a q n
    rw [hr.1,abs_zero]
    exact ctx.width_pos.trans (h.width_lower n).2
  · rw [Metric.mem_ball,dist_eq_norm]
    have hh := (norm_snd_le (ctx.historyM S0 n ((u : ℂ),(c : ℂ))-
      (((u+ω : ℝ) : ℂ),(c : ℂ)))).trans (ctx.central_rotation_error S0 n u)
    change ‖(ctx.historyM S0 n ((u : ℂ),(c : ℂ))).2-(c : ℂ)‖<controlRadius x z n
    change ‖(ctx.historyM S0 n ((u : ℂ),(c : ℂ))).2-(c : ℂ)‖≤errorSize x z n at hh
    linarith [hd.2.1,hR.1,hsub.2.1]

theorem ScheduleContext.central_accumulated_error (n : ℕ) (u : ℝ) :
    ‖perturb (accumulated (ctx.historyH S0) n) (ctx.historyM S0 n ((u : ℂ),(c : ℂ)))-
      ctx.historyCurve S0 n ((u+ω : ℝ) : ℂ)‖≤2*errorSize x z n := by
  have hh := lipschitzOnWith_iff_norm_sub_le.mp
    (perturb_lipschitz (ctx.accumulated_lipschitz S0 n))
    (ctx.central_map_mem S0 n u) (ctx.central_slice_mem n (ctx.real_angle_mem (u+ω)))
  have hκ : (1+(lipBudget h.lipschitzSeq n : ℝ))≤2 := by
    linarith [(h.total_budgets n).2.1]
  have hn : 0≤1+(lipBudget h.lipschitzSeq n : ℝ) := by positivity
  have hh' := hh.trans (mul_le_mul_of_nonneg_left (ctx.central_rotation_error S0 n u) hn)
  exact hh'.trans (mul_le_mul_of_nonneg_right hκ (h.error_bounds n).1)

end ABCFlow.Moser

