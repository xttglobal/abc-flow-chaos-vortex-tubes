/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftGraphComparison
import ABCFlow.AnnularPhysicalArea

/-! Distinct exact frequencies in one retained cylindrical map give disjoint
invariant circles. No frequency-modulo-period ambiguity is introduced. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.Moser

theorem AnalyticInvariantLift.frequency_eq_of_graph_radius_eq
    {K : ℂ → ℂ} {F : (ℂ × ℂ) → ℂ × ℂ} {ω₁ ω₂ : ℝ} {D₁ D₂ : Set (ℂ × ℂ)}
    (L₁ : AnalyticInvariantLift K ω₁ F D₁) (L₂ : AnalyticInvariantLift K ω₂ F D₂)
    (h : L₁.graphRadius=L₂.graphRadius) : ω₁=ω₂ := by
  have hr (θ : ℝ) : L₁.graphRadiusReal θ=L₂.graphRadiusReal θ := by
    simpa only [AnalyticInvariantLift.graphRadius,CircleRadialLift.radius_exp]
      using congrFun h (Circle.exp θ)
  have hg := L₁.graph_frequency_gap L₂ (F := F) (B := 0)
    (fun _ => rfl) (fun _ => rfl) (le_refl 0) (fun θ => (hr θ).le)
    (fun θ => by rw [hr θ]; simp)
  have hz : |ω₂-ω₁| ≤ 0 := by simpa only [mul_zero,zero_div,zero_mul] using hg
  exact (sub_eq_zero.mp (abs_nonpos_iff.mp hz)).symm

theorem InvariantLiftFamily.invariant_circle_ranges_disjoint
    {K : ℂ → ℂ} {F : (ℂ × ℂ) → ℂ × ℂ} {Ω : Set ℝ}
    (S : InvariantLiftFamily K F Ω) (ω η : Ω) (hne : ω ≠ η) :
    Disjoint (range (S.data ω).invariantCircle) (range (S.data η).invariantCircle) := by
  by_contra hn
  have hr := (S.data ω).graph_radius_eq_of_intersection (S.data η) (S.irrational ω)
    (Set.not_disjoint_iff_nonempty_inter.mp hn)
  exact hne (Subtype.ext ((S.data ω).frequency_eq_of_graph_radius_eq (S.data η) hr))

end ABCFlow.Moser
