/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMRoofComplexGerm
import ABCFlow.InvariantLiftCartesianStrip
import ABCFlow.FourierStripOperator

/-! A bounded holomorphic strip extension of the actual retained roof.
The complex-domain budget controls the same invariant curve throughout. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.NormalFormChartNeighborhood
open Moser Annular NormalForm Cohomological RealComplexMultilinear
variable {c : Core} {m : Plane} {T : ℝ} {N : AnalyticAreaReturnNeighborhood c m T}
variable {z : ℂ} {H I K : ℂ → ℂ} (C : NormalFormChartNeighborhood N z H I K)
variable {ρ ω : ℝ} {F : (ℂ × ℂ) → ℂ × ℂ} {V : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V)

theorem roof_strip_of_complex_germ {B : (ℂ × ℂ) → ℂ} {M r s : ℝ}
    (ha : AnalyticOnNhd ℂ B (Metric.closedBall 0 r))
    (ht : ∀ w : ℂ, ‖w‖ ≤ r →
      B (realSlice w)=(N.time (N.normalFormSectionChart z H w) : ℂ))
    (hb : ∀ Z : ℂ × ℂ, ‖Z‖ ≤ r → ‖B Z‖ ≤ M)
    (hρ : 0 ≤ ρ) (hs : 0 < s) (hsw : s ≤ L.width)
    (hdom : ρ*(L.center+L.displacement)*Real.exp (s+L.displacement) ≤ r) :
    StripInput (fun ζ => B (L.cartesianExtension ρ ζ)) s M ∧
      ∀ u : ℝ, B (L.cartesianExtension ρ (u : ℂ))=
        (N.time (C.sectionCircle L (Circle.exp u)) : ℂ) := by
  have hball (ζ : ℂ) (hζ : ζ ∈ strip s) :
      ‖L.cartesianExtension ρ ζ‖ ≤ r :=
    (L.cartesian_extension_bound hρ hsw ζ hζ).trans hdom
  constructor
  · refine ⟨?_,?_,?_⟩
    · intro ζ hζ
      exact ((ha _ (by simpa only [Metric.mem_closedBall,dist_zero_right] using hball ζ hζ)).fun_comp
        (L.cartesian_extension_analytic ρ ζ (lt_of_lt_of_le hζ hsw))).differentiableAt.differentiableWithinAt
    · intro ζ hζ
      rw [L.cartesian_extension_periodic ρ ζ (lt_of_lt_of_le hζ hsw)]
    · intro ζ hζ
      exact hb _ (hball ζ hζ)
  · intro u
    rw [L.cartesian_extension_trace]
    apply ht
    have hc : 0 ≤ L.center+L.displacement := by
      linarith [L.radial_margin,L.displacement_nonneg]
    have he : 1 ≤ Real.exp (s+L.displacement) :=
      Real.one_le_exp (add_nonneg hs.le L.displacement_nonneg)
    have hm := mul_le_mul_of_nonneg_left he (mul_nonneg hρ hc)
    simp only [mul_one] at hm
    exact (L.physical_circle_annulus hρ (Circle.exp u)).2.trans
      (hm.trans hdom)

theorem exists_roof_strip_radius :
    ∃ r > 0, ∃ M > 0, ∀ (ρ ω : ℝ) (F : (ℂ × ℂ) → ℂ × ℂ) (V : Set (ℂ × ℂ))
      (L : AnalyticInvariantLift (scaledPhysicalMap K ρ) ω F V) (s : ℝ),
      0 ≤ ρ → 0 < s → s ≤ L.width →
      ρ*(L.center+L.displacement)*Real.exp (s+L.displacement) ≤ r →
      ∃ f : ℂ → ℂ, StripInput f s M ∧
        ∀ u : ℝ, f (u : ℂ)=(N.time (C.sectionCircle L (Circle.exp u)) : ℂ) := by
  obtain ⟨B,M,hM,r,hr,ha,ht,hb⟩ := C.roof_bounded_complex_germ
  refine ⟨r,hr,M,hM,?_⟩
  intro ρ ω F V L s hρ hs hsw hdom
  exact ⟨_,C.roof_strip_of_complex_germ L ha ht hb hρ hs hsw hdom⟩

end ABCFlow.KAM.NormalFormChartNeighborhood

