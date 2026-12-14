/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Order.OrderClosed

/-! Pointwise order of continuous real profiles is closed. Comparability
with a fixed profile, nonnegativity, and total ordering pass to closure. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.ProfileOrder

variable {X : Type*} [TopologicalSpace X]

theorem closed_pointwise_order :
    IsClosed {p : C(X,ℝ) × C(X,ℝ) | ∀ x, p.1 x≤p.2 x} := by
  have he : {p : C(X,ℝ) × C(X,ℝ) | ∀ x, p.1 x≤p.2 x}=
      ⋂ x : X, {p : C(X,ℝ) × C(X,ℝ) | p.1 x≤p.2 x} := by
    ext p
    simp only [Set.mem_setOf_eq,Set.mem_iInter]
  rw [he]
  exact isClosed_iInter (fun x => isClosed_le
    ((continuous_eval_const x).comp continuous_fst)
    ((continuous_eval_const x).comp continuous_snd))

theorem closed_comparable (g : C(X,ℝ)) :
    IsClosed {f : C(X,ℝ) | (∀ x, f x≤g x) ∨ (∀ x, g x≤f x)} := by
  have hl : IsClosed {f : C(X,ℝ) | ∀ x, f x≤g x} :=
    closed_pointwise_order.preimage (continuous_id.prodMk continuous_const)
  have hr : IsClosed {f : C(X,ℝ) | ∀ x, g x≤f x} :=
    closed_pointwise_order.preimage (continuous_const.prodMk continuous_id)
  exact hl.union hr

theorem closure_comparable (g : C(X,ℝ)) (A : Set C(X,ℝ))
    (hA : ∀ f∈A, (∀ x, f x≤g x) ∨ (∀ x, g x≤f x)) :
    ∀ f∈closure A, (∀ x, f x≤g x) ∨ (∀ x, g x≤f x) :=
  closure_minimal hA (closed_comparable g)

theorem closure_totally_ordered (A : Set C(X,ℝ))
    (hA : ∀ f∈A, ∀ g∈A, (∀ x, f x≤g x) ∨ (∀ x, g x≤f x)) :
    ∀ f∈closure A, ∀ g∈closure A, (∀ x, f x≤g x) ∨ (∀ x, g x≤f x) := by
  intro f hf g hg
  apply closure_comparable g A ?_ f hf
  intro a ha
  have hh := closure_comparable a A (fun b hb => hA b hb a ha) g hg
  exact hh.symm

theorem closed_nonnegative_profiles : IsClosed {f : C(X,ℝ) | ∀ x, 0≤f x} := by
  have he : {f : C(X,ℝ) | ∀ x, 0≤f x}=
      ⋂ x : X, {f : C(X,ℝ) | 0≤f x} := by
    ext f
    simp only [Set.mem_setOf_eq,Set.mem_iInter]
  rw [he]
  exact isClosed_iInter (fun x => isClosed_le continuous_const (continuous_eval_const x))

theorem closure_nonnegative (A : Set C(X,ℝ)) (hA : ∀ f∈A, ∀ x, 0≤f x) :
    ∀ f∈closure A, ∀ x, 0≤f x :=
  closure_minimal hA closed_nonnegative_profiles

end ABCFlow.ProfileOrder

