/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Dynamics.Flow
import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Algebra.Order.Floor
import Mathlib.Tactic

/-! Convergence to an equilibrium for the time-one map is equivalent to
convergence for the continuous flow. Compactness of a unit time interval
supplies the necessary uniformity; discrete convergence alone is not simply
relabelled as continuous-time convergence. -/
set_option autoImplicit false
open Set Filter
open scoped Topology
namespace ABCFlow.FlowDiscreteConvergence

variable {E : Type*} [TopologicalSpace E] (φ : Flow ℝ E)

theorem iterate_one (x : E) (n : ℕ) : (φ 1)^[n] x = φ (n : ℝ) x := by
  induction n with
  | zero => simp
  | succ n ih =>
      rw [Function.iterate_succ_apply',ih,← φ.map_add]
      congr 1
      push_cast
      ring

theorem uniform_equilibrium_neighborhood {p : E} (hp : ∀ t, φ t p = p)
    {U : Set E} (hU : U ∈ 𝓝 p) :
    ∀ᶠ x in 𝓝 p, ∀ t ∈ Icc (0 : ℝ) 1, φ t x ∈ U := by
  apply isCompact_Icc.eventually_forall_of_forall_eventually
  intro t ht
  have hc : ContinuousAt (fun z : E × ℝ => φ z.2 z.1) (p,t) :=
    (φ.cont'.comp continuous_swap).continuousAt
  rw [ContinuousAt,hp] at hc
  exact hc hU

theorem tendsto_flow_of_nat {p x : E} (hp : ∀ t, φ t p = p)
    (hn : Tendsto (fun n : ℕ => φ (n : ℝ) x) atTop (𝓝 p)) :
    Tendsto (fun t => φ t x) atTop (𝓝 p) := by
  intro U hU
  have hu := hn (uniform_equilibrium_neighborhood φ hp hU)
  have hfloor : Tendsto (Nat.floor : ℝ → ℕ) atTop atTop :=
    Nat.floor_mono.tendsto_atTop_atTop fun n => ⟨(n : ℝ), by simp⟩
  change ∀ᶠ t in atTop, φ t x ∈ U
  filter_upwards [hfloor hu,eventually_ge_atTop (0 : ℝ)] with t ht ht0
  have hrem : t - (⌊t⌋₊ : ℝ) ∈ Icc (0 : ℝ) 1 :=
    ⟨sub_nonneg.mpr (Nat.floor_le ht0),by linarith [Nat.lt_floor_add_one t]⟩
  have hh := ht (t - (⌊t⌋₊ : ℝ)) hrem
  simpa only [← φ.map_add,sub_add_cancel] using hh

theorem tendsto_flow_iff_iterate {p x : E} (hp : ∀ t, φ t p = p) :
    Tendsto (fun t => φ t x) atTop (𝓝 p) ↔
      Tendsto (fun n : ℕ => (φ 1)^[n] x) atTop (𝓝 p) := by
  constructor
  · intro h
    simpa only [iterate_one,Function.comp_def] using h.comp tendsto_natCast_atTop_atTop
  · intro h
    apply tendsto_flow_of_nat φ hp
    simpa only [iterate_one] using h

theorem tendsto_backward_iff_iterate {p x : E} (hp : ∀ t, φ t p = p) :
    Tendsto (fun t => φ t x) atBot (𝓝 p) ↔
      Tendsto (fun n : ℕ => (φ (-1))^[n] x) atTop (𝓝 p) := by
  have he := tendsto_flow_iff_iterate φ.reverse (fun t => hp (-t)) (x := x)
  constructor
  · intro h
    apply he.mp
    exact h.comp tendsto_neg_atTop_atBot
  · intro h
    have hh := he.mpr h
    simpa only [Function.comp_def,Flow.reverse_apply,neg_neg] using
      hh.comp tendsto_neg_atBot_atTop

end ABCFlow.FlowDiscreteConvergence
