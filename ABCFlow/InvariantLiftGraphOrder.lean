/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftRadialGraph
import ABCFlow.MoserGraphOrder

/-! Positive radial graphs of schedule-independent actual invariant lifts
are ordered when they share the physical map and the first rotation is
irrational. The cylindrical maps and domains may differ. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser

variable {K : ℂ → ℂ} {ω₁ ω₂ : ℝ}
variable {M₁ M₂ : (ℂ × ℂ) → ℂ × ℂ} {D₁ D₂ : Set (ℂ × ℂ)}
variable (L₁ : AnalyticInvariantLift K ω₁ M₁ D₁)
  (L₂ : AnalyticInvariantLift K ω₂ M₂ D₂)

theorem AnalyticInvariantLift.graph_radius_pos :
    ∀ w, 0 < L₁.graphRadius w := by
  apply (CircleRadialLift.forall_radius_iff L₁.graph_radius_periodic
    (fun r => 0 < r)).mpr
  intro θ
  exact L₁.radial_margin.trans_le (L₁.graph_radius_bounds θ).1

theorem AnalyticInvariantLift.graph_radius_eq_of_intersection
    (hω : Irrational (ω₁ / (2 * Real.pi)))
    (hmeet : (Set.range L₁.invariantCircle ∩ Set.range L₂.invariantCircle).Nonempty) :
    L₁.graphRadius = L₂.graphRadius := by
  have hforward : Set.MapsTo K (Set.range L₂.invariantCircle)
      (Set.range L₂.invariantCircle) := by
    rintro _ ⟨w, rfl⟩
    exact ⟨w * Circle.exp ω₂, (L₂.invariant_circle_conjugacy w).symm⟩
  have hs := RotationDynamics.invariant_range_subset_of_irrational_rotation
    L₁.invariant_circle_continuous L₁.invariant_circle_conjugacy hω
    (isCompact_range L₂.invariant_circle_continuous).isClosed hforward hmeet
  rw [L₁.invariant_circle_radial_graph, L₂.invariant_circle_radial_graph] at hs
  exact RadialGeometry.radius_eq_of_graph_subset L₁.graph_radius_pos
    L₂.graph_radius_pos hs

theorem AnalyticInvariantLift.graph_radius_trichotomy
    (hω : Irrational (ω₁ / (2 * Real.pi))) :
    L₁.graphRadius = L₂.graphRadius ∨
      (∀ w, L₁.graphRadius w < L₂.graphRadius w) ∨
      (∀ w, L₂.graphRadius w < L₁.graphRadius w) := by
  by_cases hm : (Set.range L₁.invariantCircle ∩ Set.range L₂.invariantCircle).Nonempty
  · exact Or.inl (L₁.graph_radius_eq_of_intersection L₂ hω hm)
  · right
    rw [L₁.invariant_circle_radial_graph, L₂.invariant_circle_radial_graph] at hm
    exact RadialGeometry.strict_radius_order_of_disjoint
      L₁.graph_radius_continuous L₂.graph_radius_continuous hm

theorem AnalyticInvariantLift.graph_radius_order
    (hω : Irrational (ω₁ / (2 * Real.pi))) :
    (∀ w, L₁.graphRadius w ≤ L₂.graphRadius w) ∨
      (∀ w, L₂.graphRadius w ≤ L₁.graphRadius w) := by
  rcases L₁.graph_radius_trichotomy L₂ hω with he | hl | hr
  · exact Or.inl (fun w => (congrFun he w).le)
  · exact Or.inl (fun w => (hl w).le)
  · exact Or.inr (fun w => (hr w).le)

theorem AnalyticInvariantLift.graph_radius_real_order
    (hω : Irrational (ω₁ / (2 * Real.pi))) :
    (∀ θ, L₁.graphRadiusReal θ ≤ L₂.graphRadiusReal θ) ∨
      (∀ θ, L₂.graphRadiusReal θ ≤ L₁.graphRadiusReal θ) := by
  rcases L₁.graph_radius_order L₂ hω with hl | hr
  · left
    intro θ
    simpa only [AnalyticInvariantLift.graphRadius, CircleRadialLift.radius_exp]
      using hl (Circle.exp θ)
  · right
    intro θ
    simpa only [AnalyticInvariantLift.graphRadius, CircleRadialLift.radius_exp]
      using hr (Circle.exp θ)

end ABCFlow.Moser

