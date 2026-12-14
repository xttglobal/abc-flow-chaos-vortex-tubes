/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCentralDynamics
import ABCFlow.MoserRealPairConjugacy

/-! Pass the real pair conjugacy through the actual initial analytic map.
No continuity of the abstract planar map K is assumed in this passage. -/
set_option autoImplicit false
noncomputable section
open scoped Topology
open Filter

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

variable {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
variable (ctx : ScheduleContext h a c ν ω ε K) (S0 : ScheduledStage h a c ν K 0)

theorem ScheduleContext.initial_map_regularity :
    ContDiffOn ℂ 1 (ctx.historyM S0 0)
      (domainSequence (analyticWidth a q) (analyticRadius x z) c 0) := by
  have hf := ctx.history_families S0 0
  rw [← ctx.history_twistMap S0 0]
  exact twistMap_contDiffOn hf.1.regularity hf.2.1.regularity ν γ

theorem ScheduleContext.curve_limit_mem_initial (u : ℝ) :
    ctx.curveLimit S0 (u : ℂ)∈domainSequence (analyticWidth a q) (analyticRadius x z) c 0 := by
  have hr := (imag_eq_zero_iff _).mp (ctx.curve_limit_real S0 u)
  have hB : componentSeq C γ q x z 0≤analyticRadius x z 0/16 :=
    (scalar_seq_local_margins h.C_nonneg h.q_pos h.q_le_one h.x_pos h.z_pos
      h.z_small h.x_le h.threshold 0).1
  have hh := (norm_snd_le (ctx.curveLimit S0 (u : ℂ)-((u : ℂ),(c : ℂ)))).trans
    (ctx.curve_limit_displacement S0 (ctx.real_angle_mem u))
  constructor
  · change |(ctx.curveLimit S0 (u : ℂ)).1.im|<analyticWidth a q 0
    rw [hr.1,abs_zero]
    exact ctx.width_pos.trans (h.width_lower 0).1
  · rw [Metric.mem_ball,dist_eq_norm]
    change ‖(ctx.curveLimit S0 (u : ℂ)).2-(c : ℂ)‖<analyticRadius x z 0
    change ‖(ctx.curveLimit S0 (u : ℂ)).2-(c : ℂ)‖≤2*componentSeq C γ q x z 0 at hh
    linarith [(h.radius_bounds 0).1]

theorem ScheduleContext.central_composition_tendsto (u : ℝ) :
    Tendsto (fun n => perturb (accumulated (ctx.historyH S0) n)
      (ctx.historyM S0 n ((u : ℂ),(c : ℂ)))) atTop
      (𝓝 (ctx.curveLimit S0 ((u+ω : ℝ) : ℂ))) := by
  have ht : Tendsto (fun n => 2*errorSize x z n) atTop (𝓝 0) := by
    simpa using h.error_tendsto.const_mul 2
  have hd : Tendsto (fun n => dist (ctx.historyCurve S0 n ((u+ω : ℝ) : ℂ))
      (perturb (accumulated (ctx.historyH S0) n) (ctx.historyM S0 n ((u : ℂ),(c : ℂ)))))
      atTop (𝓝 0) := by
    apply squeeze_zero (fun n => dist_nonneg) _ ht
    intro n
    simpa only [dist_eq_norm,norm_sub_rev] using ctx.central_accumulated_error S0 n u
  exact (ctx.curve_tendsto S0 (ctx.real_angle_mem (u+ω))).congr_dist hd

theorem ScheduleContext.curve_limit_invariant (u : ℝ) :
    ctx.historyM S0 0 (ctx.curveLimit S0 (u : ℂ))=ctx.curveLimit S0 ((u+ω : ℝ) : ℂ) := by
  have hm : ContinuousAt (ctx.historyM S0 0) (ctx.curveLimit S0 (u : ℂ)) :=
    (ctx.initial_map_regularity S0).continuousOn.continuousAt
      ((polydomain_open _ _ _).mem_nhds (ctx.curve_limit_mem_initial S0 u))
  have hL := hm.tendsto.comp (ctx.curve_tendsto S0 (ctx.real_angle_mem u))
  have hR := ctx.central_composition_tendsto S0 u
  have he : (fun n => perturb (accumulated (ctx.historyH S0) n)
      (ctx.historyM S0 n ((u : ℂ),(c : ℂ))))=
      (fun n => ctx.historyM S0 0 (ctx.historyCurve S0 n (u : ℂ))) := by
    funext n
    exact ctx.history_pair_conjugacy S0 n _ (ctx.central_dynamics_mem n u) (real_point u c)
  rw [he] at hR
  exact tendsto_nhds_unique hL hR

theorem ScheduleContext.curve_limit_planar_invariant (u : ℝ) :
    K (polarReal (ctx.curveLimit S0 (u : ℂ)))=
      polarReal (ctx.curveLimit S0 ((u+ω : ℝ) : ℂ)) := by
  have hc := ctx.history_chart S0 _ (ctx.curve_limit_mem_initial S0 u) (ctx.curve_limit_real S0 u)
  rw [ctx.curve_limit_invariant S0 u] at hc
  exact hc.symm

end ABCFlow.Moser

