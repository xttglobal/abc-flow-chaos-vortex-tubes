/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserGeometricHistory
import ABCFlow.MoserAbstractLimit

/-! The actual geometric history instantiates the generic summable-budget limit.
Analytic initial data remain explicit; no invariant-limit equation is asserted. -/
set_option autoImplicit false
noncomputable section
open scoped NNReal BigOperators Topology
open Filter

namespace ABCFlow.Moser.Geometric
open Cohomological NearIdentity

variable {C γ q R d : ℝ} (h : Seed C γ q R d)

include h in
theorem Seed.component_summable : Summable (componentSeq C γ q d) := by
  have hs : Summable (fun n : ℕ => componentSeq C γ q d 0*(1/2 : ℝ)^n) :=
    (summable_geometric_of_abs_lt_one (by norm_num : |(1/2 : ℝ)| < 1)).mul_left _
  exact Summable.of_nonneg_of_le h.component_nonneg
    (fun n => dyadic_decay (fun j => (h.budget_decay j).1) n) hs

theorem Seed.slice_bounds (a : ℝ) :
    SliceBounds (controlWidth a q) (controlRadiusSeq R) h.lipschitzSeq
      (componentSeq C γ q d) a (2*componentSeq C γ q d 0) := by
  refine ⟨fun n => (h.width_lower (a := a) n).2.le, ?_,
    fun n => (h.domain_inclusions (a := a) n).2.2.1,
    fun n => (h.domain_inclusions (a := a) n).2.2.2,
    h.component_nonneg, h.component_summable,
    fun n => (h.total_budgets n).1, fun n => (h.total_budgets n).2.1⟩
  intro n
  cases n with
  | zero => exact h.radius_pos
  | succ n => exact div_pos (h.radius_bounds n).1 (by norm_num)

variable {a c ν ω ε : ℝ} {K : ℂ → ℂ}

theorem Context.limit_properties (ctx : Context h a c ν ω ε K)
    (S0 : ScheduledStage h a c ν K 0) :
    TendstoUniformlyOn (ctx.historyContext.historyCurve S0)
      (ctx.historyContext.curveLimit S0) atTop (strip a) ∧
    DifferentiableOn ℂ (ctx.historyContext.curveLimit S0) (strip a) ∧
    (∀ w ∈ strip a, ‖ctx.historyContext.curveLimit S0 w-(w,(c : ℂ))‖ ≤
      2*componentSeq C γ q d 0) ∧
    (∀ w ∈ strip a, ∀ v ∈ strip a,
      (1/2)*‖w-v‖ ≤ ‖ctx.historyContext.curveLimit S0 w-ctx.historyContext.curveLimit S0 v‖) ∧
    Set.InjOn (ctx.historyContext.curveLimit S0) (strip a) := by
  exact ⟨ctx.historyContext.curve_uniform_limit S0 (h.slice_bounds a),
    ctx.historyContext.curve_limit_differentiable S0 (h.slice_bounds a),
    fun _ hw => ctx.historyContext.curve_limit_displacement S0 (h.slice_bounds a) hw,
    fun _ hw _ hv => ctx.historyContext.curve_limit_separation S0 (h.slice_bounds a) hw hv,
    ctx.historyContext.curve_limit_injOn S0 (h.slice_bounds a)⟩

end ABCFlow.Moser.Geometric

