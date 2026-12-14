/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.PositiveRotationFrequencies
import ABCFlow.MoserGraphOrder
import Mathlib.Topology.Perfect

/-! A perfect frequency subset retains all the measure and the uniform
divisor bound. Nonresonance gives total disconnectedness in real frequency. -/
set_option autoImplicit false
noncomputable section
open Set MeasureTheory
open scoped ENNReal

namespace ABCFlow.Cohomological

theorem exists_perfect_subset_same_volume {Ω : Set ℝ} (hΩ : IsCompact Ω) :
    ∃ D : Set ℝ, D ⊆ Ω ∧ IsCompact D ∧ Perfect D ∧ volume D = volume Ω := by
  obtain ⟨V, D, hV, hD, he⟩ := exists_countable_union_perfect_of_isClosed hΩ.isClosed
  have hsub : D ⊆ Ω := by rw [he]; exact subset_union_right
  refine ⟨D, hsub, hΩ.of_isClosed_subset hD.closed hsub, hD, ?_⟩
  apply le_antisymm (measure_mono hsub)
  rw [he]
  calc
    volume (V ∪ D) ≤ volume V + volume D := measure_union_le V D
    _ = volume D := by rw [hV.measure_zero volume, zero_add]

theorem rotation_family_totally_disconnected {Ω : Set ℝ} {C : ℝ}
    (hΩ : ∀ ω ∈ Ω, RotationEstimate ω C) : IsTotallyDisconnected Ω := by
  apply isTotallyDisconnected_iff_lt.mpr
  intro x hx y hy hxy
  have hp : 0 < 2 * Real.pi := mul_pos (by norm_num) Real.pi_pos
  obtain ⟨q, hq⟩ := exists_rat_btwn (div_lt_div_of_pos_right hxy hp)
  refine ⟨(q : ℝ) * (2 * Real.pi), ?_, ?_⟩
  · intro hz
    apply (hΩ _ hz).irrational.ne_rat q
    field_simp
  · exact ⟨(div_lt_iff₀ hp).mp hq.1, (lt_div_iff₀ hp).mp hq.2⟩

theorem exists_perfect_rotation_estimates {a b : ℝ} (hab : a < b) :
    ∃ (C : ℝ) (Ω : Set ℝ), 0 < C ∧ IsCompact Ω ∧ Perfect Ω ∧
      IsTotallyDisconnected Ω ∧ Ω ⊆ Ioo a b ∧ 0 < volume Ω ∧
      ENNReal.ofReal ((b - a) / 6) ≤ volume Ω ∧
      ∀ ω ∈ Ω, RotationEstimate ω C := by
  obtain ⟨C, A, hC, hc, ha, hv, hbound, hr⟩ := exists_compact_rotation_estimates hab
  obtain ⟨D, hD, hdc, hdp, he⟩ := exists_perfect_subset_same_volume hc
  have hdr : ∀ ω ∈ D, RotationEstimate ω C := fun ω hω => hr ω (hD hω)
  refine ⟨C, D, hC, hdc, hdp, rotation_family_totally_disconnected hdr,
    hD.trans ha, ?_, ?_, hdr⟩
  · rwa [he]
  · rwa [he]

end ABCFlow.Cohomological

