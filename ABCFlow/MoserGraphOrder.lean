/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.MoserCircleRadialGraph
import ABCFlow.IrrationalCircleOrbit
import Mathlib.Topology.Order.IntermediateValue

/-! Actual nonresonance gives irrational dynamics. Intersecting invariant
positive radial graphs coincide; otherwise continuity gives a strict order.
The two actual circles share the physical map K. No frequency comparison
between distinct cylindrical lifts is inferred here. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Cohomological

theorem irrational_of_nonresonant {ω : ℝ}
    (hω : ∀ k : ℤ, k≠0 → divisor ω k≠0) : Irrational (ω/(2*Real.pi)) := by
  rw [irrational_iff_ne_rational]
  intro a b hb he
  have hbR : (b : ℝ)≠0 := Int.cast_ne_zero.mpr hb
  have hp : (2*Real.pi : ℝ)≠0 := ne_of_gt (mul_pos (by norm_num) Real.pi_pos)
  have hr : (b : ℝ)*ω=(a : ℝ)*(2*Real.pi) := by
    have hh := (div_eq_div_iff hp hbR).mp he
    simpa only [mul_comm ω] using hh
  have hz : (b : ℂ)*(ω : ℂ)=(a : ℂ)*(2*(Real.pi : ℂ)) := by
    exact_mod_cast hr
  have hm : mode b (ω : ℂ)=1 := by
    unfold mode
    calc
      Complex.exp (Complex.I*(b : ℂ)*(ω : ℂ))=
          Complex.exp ((a : ℂ)*(2*(Real.pi : ℂ)*Complex.I)) := by
        congr 1
        calc
          _ = Complex.I*((b : ℂ)*(ω : ℂ)) := by ring
          _ = _ := by rw [hz]; ring
      _ = 1 := Complex.exp_int_mul_two_pi_mul_I a
  exact hω b hb (by simp only [divisor,hm,sub_self])

theorem RotationEstimate.irrational {ω C : ℝ} (h : RotationEstimate ω C) :
    Irrational (ω/(2*Real.pi)) := irrational_of_nonresonant h.nonresonant

end ABCFlow.Cohomological

namespace ABCFlow.RadialGeometry

theorem radius_eq_of_graph_subset {ρ σ : Circle → ℝ}
    (hρ : ∀ w, 0<ρ w) (hσ : ∀ w, 0<σ w) (hs : graph ρ⊆graph σ) : ρ=σ := by
  funext w
  have hh : gauge σ (ρ w • (w : ℂ))=1 := by
    have hm := hs (show ρ w • (w : ℂ)∈graph ρ from ⟨w,rfl⟩)
    rwa [graph_eq_level hσ] at hm
  rw [gauge_smul (hρ w).le,gauge,direction_circle,Circle.norm_coe] at hh
  have hd : ρ w/σ w=1 := by simpa only [one_div,div_eq_mul_inv,one_mul] using hh
  have he := (div_eq_iff (hσ w).ne').mp hd
  simpa only [one_mul] using he

theorem strict_radius_order_of_disjoint {ρ σ : Circle → ℝ}
    (hρ : Continuous ρ) (hσ : Continuous σ)
    (hd : ¬(graph ρ∩graph σ).Nonempty) :
    (∀ w, ρ w<σ w) ∨ (∀ w, σ w<ρ w) := by
  have hn (w : Circle) : ρ w≠σ w := by
    intro he
    exact hd ⟨ρ w • (w : ℂ),⟨w,rfl⟩,⟨w,by rw [he]⟩⟩
  rcases lt_or_gt_of_ne (hn 1) with hl | hr
  · left
    intro w
    by_contra hw
    obtain ⟨v,hv⟩ := intermediate_value_univ₂ hρ hσ hl.le (le_of_not_gt hw)
    exact hn v hv
  · right
    intro w
    by_contra hw
    obtain ⟨v,hv⟩ := intermediate_value_univ₂ hσ hρ hr.le (le_of_not_gt hw)
    exact hn v hv.symm

end ABCFlow.RadialGeometry

namespace ABCFlow.Moser

theorem ScheduleContext.graph_radius_pos
    {C γ q x z a c ν ω ε : ℝ} {K : ℂ → ℂ} {h : ScaleSeed C γ q x z}
    (ctx : ScheduleContext h a c ν ω ε K) (S : ScheduledStage h a c ν K 0) :
    ∀ w, 0<ctx.graphRadius S w := by
  apply (CircleRadialLift.forall_radius_iff (ctx.graph_radius_periodic S) (fun r => 0<r)).mpr
  intro θ
  exact (h.radius_bounds 0).1.trans_le (ctx.graph_radius_bounds S θ).1

variable {C₁ γ₁ q₁ x₁ z₁ a₁ c₁ ν₁ ω₁ ε₁ : ℝ}
variable {C₂ γ₂ q₂ x₂ z₂ a₂ c₂ ν₂ ω₂ ε₂ : ℝ} {K : ℂ → ℂ}
variable {h₁ : ScaleSeed C₁ γ₁ q₁ x₁ z₁} {h₂ : ScaleSeed C₂ γ₂ q₂ x₂ z₂}
variable (ctx₁ : ScheduleContext h₁ a₁ c₁ ν₁ ω₁ ε₁ K)
  (S₁ : ScheduledStage h₁ a₁ c₁ ν₁ K 0)
  (ctx₂ : ScheduleContext h₂ a₂ c₂ ν₂ ω₂ ε₂ K)
  (S₂ : ScheduledStage h₂ a₂ c₂ ν₂ K 0)

theorem graph_radius_eq_of_intersection
    (hmeet : (Set.range (ctx₁.invariantCircle S₁)∩Set.range (ctx₂.invariantCircle S₂)).Nonempty) :
    ctx₁.graphRadius S₁=ctx₂.graphRadius S₂ := by
  have hforward : Set.MapsTo K (Set.range (ctx₂.invariantCircle S₂))
      (Set.range (ctx₂.invariantCircle S₂)) := by
    rintro _ ⟨w,rfl⟩
    exact ⟨w*Circle.exp ω₂,(ctx₂.invariant_circle_conjugacy S₂ w).symm⟩
  have hs := RotationDynamics.invariant_range_subset_of_irrational_rotation
    (ctx₁.invariant_circle_continuous S₁) (ctx₁.invariant_circle_conjugacy S₁)
    ctx₁.rotation.irrational (isCompact_range (ctx₂.invariant_circle_continuous S₂)).isClosed
    hforward hmeet
  rw [ctx₁.invariant_circle_radial_graph S₁,ctx₂.invariant_circle_radial_graph S₂] at hs
  exact RadialGeometry.radius_eq_of_graph_subset (ctx₁.graph_radius_pos S₁)
    (ctx₂.graph_radius_pos S₂) hs

theorem graph_radius_trichotomy :
    ctx₁.graphRadius S₁=ctx₂.graphRadius S₂ ∨
    (∀ w, ctx₁.graphRadius S₁ w<ctx₂.graphRadius S₂ w) ∨
    (∀ w, ctx₂.graphRadius S₂ w<ctx₁.graphRadius S₁ w) := by
  by_cases hm : (Set.range (ctx₁.invariantCircle S₁)∩Set.range (ctx₂.invariantCircle S₂)).Nonempty
  · exact Or.inl (graph_radius_eq_of_intersection ctx₁ S₁ ctx₂ S₂ hm)
  · right
    rw [ctx₁.invariant_circle_radial_graph S₁,ctx₂.invariant_circle_radial_graph S₂] at hm
    exact RadialGeometry.strict_radius_order_of_disjoint
      (ctx₁.graph_radius_continuous S₁) (ctx₂.graph_radius_continuous S₂) hm

theorem graph_radius_real_order :
    (∀ θ, ctx₁.graphRadiusReal S₁ θ≤ctx₂.graphRadiusReal S₂ θ) ∨
    (∀ θ, ctx₂.graphRadiusReal S₂ θ≤ctx₁.graphRadiusReal S₁ θ) := by
  rcases graph_radius_trichotomy ctx₁ S₁ ctx₂ S₂ with he | hl | hr
  · left
    intro θ
    have hh := congrFun he (Circle.exp θ)
    exact (by simpa only [ScheduleContext.graphRadius,CircleRadialLift.radius_exp] using hh.le)
  · left
    intro θ
    simpa only [ScheduleContext.graphRadius,CircleRadialLift.radius_exp] using (hl (Circle.exp θ)).le
  · right
    intro θ
    simpa only [ScheduleContext.graphRadius,CircleRadialLift.radius_exp] using (hr (Circle.exp θ)).le

end ABCFlow.Moser

