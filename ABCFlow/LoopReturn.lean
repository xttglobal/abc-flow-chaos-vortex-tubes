/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.FirstReturnChain
import ABCFlow.Disjointness
import ABCFlow.EntropyConstants

/-!
The frozen eight-edge itinerary yields a physical first return to N0 once
its actual section-return legs are supplied. The declared leg bounds then
bound the summed roof by the same long-loop constant used by the entropy
calculation. This module supplies no numerical leg witnesses.
-/

set_option autoImplicit false

namespace ABCFlow.LoopReturn

open Set Geometry

theorem N0_subset_section : N0 ⊆ sectionPlane := fun _ hx =>
  (rectangles 0).carrier_section hx

theorem intermediate_not_N0 {i : Fin 8} (hi : i ≠ 0) {x : Torus}
    (hx : x ∈ (rectangles i).carrier) : x ∉ N0 := by
  intro hn
  exact (Set.disjoint_left.mp (rectangles_pairwise_disjoint hi)) hx hn

theorem long_firstReturn (x : ℕ → Torus) (τ : ℕ → ℝ)
    (hleg : ∀ i < 8, IsFirstReturn sectionPlane (x i) (τ i))
    (hnext : ∀ i < 8, torusFlow (τ i) (x i) = x (i + 1))
    (hrect : ∀ i (hi : i < 8), x i ∈ (rectangles ⟨i, hi⟩).carrier)
    (hlast : x 8 ∈ N0) :
    IsFirstReturn N0 (x 0) (∑ i ∈ Finset.range 8, τ i) := by
  apply FirstReturnChain.firstReturn N0_subset_section (by norm_num : 0 < 8)
    x τ hleg hnext (fun i hi hn => ?_) hlast
  apply intermediate_not_N0 (i := ⟨i, hn⟩) _ (hrect i hn)
  intro he
  have hv := congrArg Fin.val he
  change i = 0 at hv
  omega

noncomputable def longUpper (i : ℕ) : ℝ :=
  if hi : i < 8 then upperTime ⟨i + 1, by omega⟩ else 0

noncomputable def longLower (i : ℕ) : ℝ :=
  if hi : i < 8 then lowerTime ⟨i + 1, by omega⟩ else 0

noncomputable def longLowerTime : ℝ := ∑ i ∈ Finset.range 8, longLower i

theorem long_upper_sum : (∑ i ∈ Finset.range 8, longUpper i) = EntropyConstants.longTime := by
  rw [← Fin.sum_univ_eq_sum_range longUpper 8, EntropyConstants.longTime_eq_declared]
  apply Finset.sum_congr rfl
  intro i _
  simp only [longUpper, dif_pos i.isLt]
  rfl

theorem long_lower_pos : 0 < longLowerTime := by
  apply Finset.sum_pos
  · intro i hi
    have hn : i < 8 := Finset.mem_range.mp hi
    simpa only [longLower, dif_pos hn] using time_positive ⟨i + 1, by omega⟩
  · exact ⟨0, by simp⟩

theorem long_time_bounds (τ : ℕ → ℝ)
    (hτ : ∀ i < 8, τ i ∈ Icc (longLower i) (longUpper i)) :
    (∑ i ∈ Finset.range 8, τ i) ∈ Icc longLowerTime EntropyConstants.longTime := by
  constructor
  · exact Finset.sum_le_sum (fun i hi => (hτ i (Finset.mem_range.mp hi)).1)
  · rw [← long_upper_sum]
    exact Finset.sum_le_sum (fun i hi => (hτ i (Finset.mem_range.mp hi)).2)

/-- Actual first return, actual terminal point, and the original physical
roof bounds are certified together from the per-leg facts. -/
theorem long_return_with_bounds (x : ℕ → Torus) (τ : ℕ → ℝ)
    (hleg : ∀ i < 8, IsFirstReturn sectionPlane (x i) (τ i))
    (hnext : ∀ i < 8, torusFlow (τ i) (x i) = x (i + 1))
    (hrect : ∀ i (hi : i < 8), x i ∈ (rectangles ⟨i, hi⟩).carrier)
    (hlast : x 8 ∈ N0)
    (hτ : ∀ i < 8, τ i ∈ Icc (longLower i) (longUpper i)) :
    IsFirstReturn N0 (x 0) (∑ i ∈ Finset.range 8, τ i) ∧
      torusFlow (∑ i ∈ Finset.range 8, τ i) (x 0) = x 8 ∧
      (∑ i ∈ Finset.range 8, τ i) ∈ Icc longLowerTime EntropyConstants.longTime :=
  ⟨long_firstReturn x τ hleg hnext hrect hlast,
    FirstReturnChain.flow_sum 8 x τ hnext, long_time_bounds τ hτ⟩

theorem self_return_with_bounds (x : Torus) (τ : ℝ)
    (hleg : IsFirstReturn sectionPlane x τ) (hreturn : torusFlow τ x ∈ N0)
    (hτ : τ ∈ Icc (lowerTime 0) (upperTime 0)) :
    IsFirstReturn N0 x τ ∧ τ ∈ Icc (lowerTime 0) EntropyConstants.selfTime := by
  refine ⟨hleg.of_subset N0_subset_section hreturn, ?_⟩
  simpa only [EntropyConstants.selfTime_eq_declared] using hτ

end ABCFlow.LoopReturn
