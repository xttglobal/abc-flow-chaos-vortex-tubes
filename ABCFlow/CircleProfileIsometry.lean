/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.CircleAreaTopology

/-! Full-period restriction preserves the native supremum distance exactly. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.RadialGeometry
open Set

theorem circle_profile_isometry : Isometry circleProfile := by
  have hs : Circle.exp '' Icc (0 : ℝ) (2 * Real.pi) = univ := by
    simpa only [zero_add, Circle.exp_surjective.range_eq] using
      Circle.periodic_exp.image_Icc Real.two_pi_pos 0
  apply Isometry.of_dist_eq
  intro ρ σ
  apply le_antisymm
  · apply (ContinuousMap.dist_le dist_nonneg).mpr
    intro θ
    exact ContinuousMap.dist_apply_le_dist (f := ρ) (g := σ) (Circle.exp θ)
  · apply (ContinuousMap.dist_le dist_nonneg).mpr
    intro w
    have hw : w ∈ Circle.exp '' Icc (0 : ℝ) (2 * Real.pi) := by rw [hs]; trivial
    obtain ⟨θ,hθ,he⟩ := hw
    have hh := ContinuousMap.dist_apply_le_dist
      (f := circleProfile ρ) (g := circleProfile σ) ⟨θ,hθ⟩
    change dist (ρ (Circle.exp θ)) (σ (Circle.exp θ)) ≤ _ at hh
    rwa [he] at hh

end ABCFlow.RadialGeometry

