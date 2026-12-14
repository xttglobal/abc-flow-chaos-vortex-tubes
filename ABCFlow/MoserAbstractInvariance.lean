/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserAbstractSymmetries
import ABCFlow.MoserRealPairConjugacy

/-! Exact invariance of the actual generic limit through the initial analytic
map. No continuity premise on the original physical map is introduced. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal Topology
open Filter

namespace ABCFlow.Moser
open Cohomological NearIdentity RealPair

structure InvarianceBounds (r R b d : ℕ → ℝ) (c ν γ ω a Δ : ℝ) : Prop where
  width_pos : 0 < a
  width : ∀ n, a ≤ r n
  radius_pos : ∀ n, 0 < R n
  error_nonneg : ∀ n, 0 ≤ d n
  error_lt : ∀ n, d n < b n
  error_tendsto : Tendsto d atTop (𝓝 0)
  frequency : ω=ν+γ*c
  initial_margin : Δ < R 0

variable {r R t b d : ℕ → ℝ} {c ν γ ω a Δ : ℝ}
variable {κ : ℕ → ℝ≥0} {B : ℕ → ℝ} {K : ℂ → ℂ}
variable (ctx : AbstractHistoryContext r R t b d c ν γ ω κ B B K)
variable (S0 : AnalyticStage r R t b d c ν γ κ B B K 0)
variable (bounds : SliceBounds t b κ B a Δ)
variable (num : InvarianceBounds r R b d c ν γ ω a Δ)

theorem AbstractHistoryContext.history_pair_conjugacy (n : ℕ) :
    ∀ p ∈ domainSequence r R c n, imagPart p=0 →
      perturb (accumulated (ctx.historyH S0) n) (ctx.historyM S0 n p)=
        ctx.historyM S0 0 (perturb (accumulated (ctx.historyH S0) n) p) :=
  prefix_real_pair_conjugacy n (fun j _ => ctx.history_mapD S0 j)
    (fun j _ p hp hpr => ctx.history_real S0 j p (ctx.history_sub S0 (j+1) hp) hpr)
    (fun j _ => ctx.history_conjugacy S0 j)

theorem AbstractHistoryContext.initial_map_regularity :
    ContDiffOn ℂ 1 (ctx.historyM S0 0) (domainSequence r R c 0) := by
  have hf := ctx.history_families S0 0
  rw [← ctx.history_twistMap S0 0]
  exact twistMap_contDiffOn hf.1.regularity hf.2.1.regularity ν γ

include num in
theorem InvarianceBounds.real_angle_mem (u : ℝ) : (u : ℂ) ∈ strip a := by
  simpa only [strip, Set.mem_setOf_eq, Complex.ofReal_im, abs_zero] using num.width_pos

include num in
theorem InvarianceBounds.central_dynamics_mem (n : ℕ) (u : ℝ) :
    ((u : ℂ),(c : ℂ)) ∈ domainSequence r R c n :=
  ⟨(num.real_angle_mem u).trans_le (num.width n), Metric.mem_ball_self (num.radius_pos n)⟩

include bounds num

theorem AbstractHistoryContext.central_map_real (n : ℕ) (u : ℝ) :
    imagPart (ctx.historyM S0 n ((u : ℂ),(c : ℂ)))=0 := by
  have hf := ctx.history_families S0 n
  rw [← ctx.history_twistMap S0 n]
  exact twistMap_real hf.2.2.1 hf.2.2.2 (num.central_dynamics_mem n u) (real_point u c)

theorem AbstractHistoryContext.central_rotation_error (n : ℕ) (u : ℝ) :
    ‖ctx.historyM S0 n ((u : ℂ),(c : ℂ))-(((u+ω : ℝ) : ℂ),(c : ℂ))‖ ≤ d n := by
  have hf := ctx.history_families S0 n
  have hp := num.central_dynamics_mem n u
  have he : ctx.historyM S0 n ((u : ℂ),(c : ℂ))-(((u+ω : ℝ) : ℂ),(c : ℂ))=
      (angularResidual (ctx.historyM S0 n) ν γ ((u : ℂ),(c : ℂ)),
       radialResidual (ctx.historyM S0 n) ((u : ℂ),(c : ℂ))) := by
    apply Prod.ext
    · simp [angularResidual, num.frequency]
      <;> ring
    · rfl
  rw [he, Prod.norm_def]
  exact max_le (hf.1.bound _ hp.1 _ hp.2) (hf.2.1.bound _ hp.1 _ hp.2)

theorem AbstractHistoryContext.central_map_mem (n : ℕ) (u : ℝ) :
    ctx.historyM S0 n ((u : ℂ),(c : ℂ)) ∈ domainSequence t b c n := by
  have hr := (imag_eq_zero_iff _).mp (ctx.central_map_real S0 bounds num n u)
  constructor
  · change |(ctx.historyM S0 n ((u : ℂ),(c : ℂ))).1.im| < t n
    rw [hr.1, abs_zero]
    exact num.width_pos.trans_le (bounds.width n)
  · rw [Metric.mem_ball, dist_eq_norm]
    exact ((norm_snd_le (ctx.historyM S0 n ((u : ℂ),(c : ℂ))-
      (((u+ω : ℝ) : ℂ),(c : ℂ)))).trans
        (ctx.central_rotation_error S0 bounds num n u)).trans_lt (num.error_lt n)

theorem AbstractHistoryContext.central_accumulated_error (n : ℕ) (u : ℝ) :
    ‖perturb (accumulated (ctx.historyH S0) n) (ctx.historyM S0 n ((u : ℂ),(c : ℂ)))-
      ctx.historyCurve S0 n ((u+ω : ℝ) : ℂ)‖ ≤ 2*d n := by
  have hh := lipschitzOnWith_iff_norm_sub_le.mp
    (perturb_lipschitz (ctx.accumulated_lipschitz S0 n))
    (ctx.central_map_mem S0 bounds num n u)
    (bounds.central_slice_mem n (num.real_angle_mem (u+ω)))
  have hκ : 1+(lipBudget κ n : ℝ) ≤ 2 := by linarith [bounds.lipschitz n]
  have hn : 0 ≤ 1+(lipBudget κ n : ℝ) := by positivity
  have hh' := hh.trans (mul_le_mul_of_nonneg_left
    (ctx.central_rotation_error S0 bounds num n u) hn)
  exact hh'.trans (mul_le_mul_of_nonneg_right hκ (num.error_nonneg n))

theorem AbstractHistoryContext.curve_limit_mem_initial (u : ℝ) :
    ctx.curveLimit S0 (u : ℂ) ∈ domainSequence r R c 0 := by
  have hr := (imag_eq_zero_iff _).mp (ctx.curve_limit_real S0 bounds num.width_pos u)
  have hh := (norm_snd_le (ctx.curveLimit S0 (u : ℂ)-((u : ℂ),(c : ℂ)))).trans
    (ctx.curve_limit_displacement S0 bounds (num.real_angle_mem u))
  constructor
  · change |(ctx.curveLimit S0 (u : ℂ)).1.im| < r 0
    rw [hr.1, abs_zero]
    exact num.width_pos.trans_le (num.width 0)
  · rw [Metric.mem_ball, dist_eq_norm]
    exact hh.trans_lt num.initial_margin

theorem AbstractHistoryContext.central_composition_tendsto (u : ℝ) :
    Tendsto (fun n => perturb (accumulated (ctx.historyH S0) n)
      (ctx.historyM S0 n ((u : ℂ),(c : ℂ)))) atTop
      (𝓝 (ctx.curveLimit S0 ((u+ω : ℝ) : ℂ))) := by
  have ht : Tendsto (fun n => 2*d n) atTop (𝓝 0) := by
    simpa using num.error_tendsto.const_mul 2
  have hd : Tendsto (fun n => dist (ctx.historyCurve S0 n ((u+ω : ℝ) : ℂ))
      (perturb (accumulated (ctx.historyH S0) n) (ctx.historyM S0 n ((u : ℂ),(c : ℂ)))))
      atTop (𝓝 0) := by
    apply squeeze_zero (fun n => dist_nonneg) _ ht
    intro n
    simpa only [dist_eq_norm, norm_sub_rev] using ctx.central_accumulated_error S0 bounds num n u
  exact (ctx.curve_tendsto S0 bounds (num.real_angle_mem (u+ω))).congr_dist hd

theorem AbstractHistoryContext.curve_limit_invariant (u : ℝ) :
    ctx.historyM S0 0 (ctx.curveLimit S0 (u : ℂ))=ctx.curveLimit S0 ((u+ω : ℝ) : ℂ) := by
  have hm : ContinuousAt (ctx.historyM S0 0) (ctx.curveLimit S0 (u : ℂ)) :=
    (ctx.initial_map_regularity S0).continuousOn.continuousAt
      ((polydomain_open _ _ _).mem_nhds (ctx.curve_limit_mem_initial S0 bounds num u))
  have hL := hm.tendsto.comp (ctx.curve_tendsto S0 bounds (num.real_angle_mem u))
  have hR := ctx.central_composition_tendsto S0 bounds num u
  have he : (fun n => perturb (accumulated (ctx.historyH S0) n)
      (ctx.historyM S0 n ((u : ℂ),(c : ℂ))))=
      (fun n => ctx.historyM S0 0 (ctx.historyCurve S0 n (u : ℂ))) := by
    funext n
    exact ctx.history_pair_conjugacy S0 n _ (num.central_dynamics_mem n u) (real_point u c)
  rw [he] at hR
  exact tendsto_nhds_unique hL hR

theorem AbstractHistoryContext.curve_limit_planar_invariant (u : ℝ) :
    K (polarReal (ctx.curveLimit S0 (u : ℂ)))=
      polarReal (ctx.curveLimit S0 ((u+ω : ℝ) : ℂ)) := by
  have hc := ctx.history_chart S0 _ (ctx.curve_limit_mem_initial S0 bounds num u)
    (ctx.curve_limit_real S0 bounds num.width_pos u)
  rw [ctx.curve_limit_invariant S0 bounds num u] at hc
  exact hc.symm

end ABCFlow.Moser

