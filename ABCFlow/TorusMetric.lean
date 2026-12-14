/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TorusFlow
import Mathlib.Topology.UniformSpace.HeineCantor

/-! Physical-time metric estimates on the actual quotient torus. -/

set_option autoImplicit false

namespace ABCFlow

open Set

theorem project_dist_le (x y : Space) : dist (project x) (project y) ≤ dist x y := by
  apply (dist_pi_le_iff (dist_nonneg : 0 ≤ dist x y)).mpr
  intro i
  have h : dist (project x i) (project y i) ≤ dist (x i) (y i) := by
    rw [dist_eq_norm, dist_eq_norm]
    change ‖(x i : AddCircle (2 * Real.pi)) - (y i : AddCircle (2 * Real.pi))‖ ≤ ‖x i - y i‖
    rw [← AddCircle.coe_sub]
    exact QuotientAddGroup.norm_mk_le_norm
  exact h.trans (dist_le_pi_dist x y i)

theorem torusFlow_time_dist_le (x : Torus) (s t : ℝ) :
    dist (torusFlow s x) (torusFlow t x) ≤ 2 * |s - t| := by
  obtain ⟨y, rfl⟩ := project_surjective x
  rw [torusFlow_project, torusFlow_project]
  exact (project_dist_le _ _).trans (coverFlow_time_dist_le y s t)

theorem torusFlow_iterate_one (n : ℕ) (x : Torus) :
    (torusFlow 1)^[n] x = torusFlow (n : ℝ) x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih, ← Flow.map_add]
    congr 1
    push_cast
    ring

theorem exists_uniform_flow_distance {ε : ℝ} (hε : 0 < ε) (R : ℝ) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ t ∈ Icc 0 R, ∀ x y : Torus,
      dist x y < δ → dist (torusFlow t x) (torusFlow t y) < ε := by
  let f : Icc (0 : ℝ) R × Torus → Torus := fun p => torusFlow p.1 p.2
  have hf : Continuous f := torusFlow.continuous
    (continuous_subtype_val.comp continuous_fst) continuous_snd
  have hu : UniformContinuous f := CompactSpace.uniformContinuous_of_continuous hf
  obtain ⟨δ, hδ, hd⟩ := Metric.uniformContinuous_iff.mp hu ε hε
  refine ⟨δ, hδ, ?_⟩
  intro t ht x y hxy
  exact hd (a := (⟨t, ht⟩, x)) (b := (⟨t, ht⟩, y)) (by simpa [Prod.dist_eq, hδ] using hxy)

theorem exists_discrete_flow_control {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ n : ℕ, ∀ x y : Torus,
      (∀ k < n, dist ((torusFlow 1)^[k] x) ((torusFlow 1)^[k] y) < δ) →
      ∀ t ∈ Ico (0 : ℝ) n, dist (torusFlow t x) (torusFlow t y) < ε := by
  obtain ⟨δ, hδ, hd⟩ := exists_uniform_flow_distance hε 1
  refine ⟨δ, hδ, ?_⟩
  intro n x y hxy t ht
  have hk : Nat.floor t < n := (Nat.floor_lt ht.1).mpr ht.2
  have hphase : t - (Nat.floor t : ℝ) ∈ Icc (0 : ℝ) 1 := by
    constructor
    · exact sub_nonneg.mpr (Nat.floor_le ht.1)
    · linarith [Nat.lt_floor_add_one t]
  have hh := hd _ hphase _ _ (hxy (Nat.floor t) hk)
  simpa only [torusFlow_iterate_one, ← Flow.map_add, sub_add_cancel] using hh

end ABCFlow
