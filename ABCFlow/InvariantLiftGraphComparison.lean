/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.InvariantLiftImmersion
import ABCFlow.InvariantLiftGraphOrder
import ABCFlow.RadialAreaFunctional

/-! Exact graph dynamics and frequency/area comparison for actual invariant
lifts. Common cylindrical-map equality is explicit on each graph; radial
lower bounds use the sharp center-minus-displacement estimate. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.Moser
open Cohomological

section Dynamics

variable {K : ℂ → ℂ} {ω : ℝ} {M : (ℂ × ℂ) → ℂ × ℂ} {D : Set (ℂ × ℂ)}
variable (L : AnalyticInvariantLift K ω M D)

theorem AnalyticInvariantLift.angular_derivative_continuous :
    Continuous (deriv L.angularTrace) := by
  let A : ℂ → ℂ := fun w => (L.curve w).1
  have hA : AnalyticOnNhd ℂ A (strip L.width) :=
    L.analytic.differentiableOn.fst.analyticOnNhd (strip_open L.width)
  have hd : Continuous (fun u : ℝ => deriv A (u : ℂ)) :=
    hA.deriv.continuousOn.comp_continuous Complex.continuous_ofReal L.real_angle_mem
  have he : deriv L.angularTrace = (fun u : ℝ => (deriv A (u : ℂ)).re) := by
    funext u
    have hh : HasDerivAt L.angularTrace (deriv A (u : ℂ)).re u :=
      ((hA _ (L.real_angle_mem u)).differentiableAt.hasDerivAt).real_of_complex
    exact hh.deriv
  rw [he]
  exact Complex.continuous_re.comp hd

theorem AnalyticInvariantLift.angle_order_iso_hasDerivAt (u : ℝ) :
    HasDerivAt L.angleOrderIso (deriv L.angularTrace u) u := by
  have he : (L.angleOrderIso : ℝ → ℝ) = L.angularTrace :=
    funext L.angle_order_iso_apply
  rw [he]
  exact (L.traces_differentiable.1 u).hasDerivAt

theorem AnalyticInvariantLift.angle_order_iso_deck (u : ℝ) :
    L.angleOrderIso (u + 2 * Real.pi) = L.angleOrderIso u + 2 * Real.pi := by
  simpa only [L.angle_order_iso_apply] using (L.traces_deck u).1

theorem AnalyticInvariantLift.curve_graph_pair (θ : ℝ) :
    L.curve ((L.angleOrderIso.symm θ : ℝ) : ℂ) =
      ((θ : ℂ), (L.graphRadiusReal θ : ℂ)) := by
  rw [RealPair.eq_realPart (L.real (L.angleOrderIso.symm θ))]
  change ((L.angularTrace (L.angleOrderIso.symm θ) : ℂ),
    (L.radialTrace (L.angleOrderIso.symm θ) : ℂ)) = _
  rw [← L.angle_order_iso_apply, OrderIso.apply_symm_apply]
  rfl

theorem AnalyticInvariantLift.curve_graph_phase (u : ℝ) :
    L.curve (u : ℂ) = ((L.angleOrderIso u : ℂ),
      (L.graphRadiusReal (L.angleOrderIso u) : ℂ)) := by
  simpa only [OrderIso.symm_apply_apply] using L.curve_graph_pair (L.angleOrderIso u)

theorem AnalyticInvariantLift.graph_pair_mem_initial (θ : ℝ) :
    ((θ : ℂ), (L.graphRadiusReal θ : ℂ)) ∈ D := by
  rw [← L.curve_graph_pair θ]
  exact L.initial_mem _

theorem AnalyticInvariantLift.graph_pair_dynamics (θ : ℝ) :
    M ((θ : ℂ), (L.graphRadiusReal θ : ℂ)) =
      ((L.angleOrderIso (L.angleOrderIso.symm θ + ω) : ℂ),
        (L.graphRadiusReal (L.angleOrderIso (L.angleOrderIso.symm θ + ω)) : ℂ)) := by
  have hh := L.conjugacy (L.angleOrderIso.symm θ)
  rw [L.curve_graph_pair θ, L.curve_graph_phase] at hh
  exact hh

def AnalyticInvariantLift.graphAngularMap (θ : ℝ) : ℝ :=
  (M ((θ : ℂ), (L.graphRadiusReal θ : ℂ))).1.re

theorem AnalyticInvariantLift.graph_angular_eq (θ : ℝ) :
    L.graphAngularMap θ = L.angleOrderIso (L.angleOrderIso.symm θ + ω) := by
  simpa only [graphAngularMap, Complex.ofReal_re] using
    congrArg (fun p : ℂ × ℂ => p.1.re) (L.graph_pair_dynamics θ)

theorem AnalyticInvariantLift.graph_angular_conjugacy (u : ℝ) :
    L.graphAngularMap (L.angleOrderIso u) = L.angleOrderIso (u + ω) := by
  rw [L.graph_angular_eq, OrderIso.symm_apply_apply]

theorem AnalyticInvariantLift.graph_radial_dynamics (θ : ℝ) :
    (M ((θ : ℂ), (L.graphRadiusReal θ : ℂ))).2.re =
      L.graphRadiusReal (L.graphAngularMap θ) := by
  rw [L.graph_angular_eq]
  simpa only [Complex.ofReal_re] using
    congrArg (fun p : ℂ × ℂ => p.2.re) (L.graph_pair_dynamics θ)

end Dynamics

section Comparison

variable {K : ℂ → ℂ} {ω₁ ω₂ : ℝ}
variable {M₁ M₂ : (ℂ × ℂ) → ℂ × ℂ} {D₁ D₂ : Set (ℂ × ℂ)}
variable (L₁ : AnalyticInvariantLift K ω₁ M₁ D₁)
  (L₂ : AnalyticInvariantLift K ω₂ M₂ D₂)
variable {F : (ℂ × ℂ) → ℂ × ℂ} {B m : ℝ}

theorem AnalyticInvariantLift.graph_frequency_gap
    (hm₁ : ∀ θ : ℝ, M₁ ((θ : ℂ), (L₁.graphRadiusReal θ : ℂ)) =
      F ((θ : ℂ), (L₁.graphRadiusReal θ : ℂ)))
    (hm₂ : ∀ θ : ℝ, M₂ ((θ : ℂ), (L₂.graphRadiusReal θ : ℂ)) =
      F ((θ : ℂ), (L₂.graphRadiusReal θ : ℂ)))
    (hB : 0 ≤ B) (horder : ∀ θ, L₁.graphRadiusReal θ ≤ L₂.graphRadiusReal θ)
    (hbound : ∀ θ : ℝ,
      |(F ((θ : ℂ), (L₂.graphRadiusReal θ : ℂ))).1.re -
        (F ((θ : ℂ), (L₁.graphRadiusReal θ : ℂ))).1.re| ≤
          B * (L₂.graphRadiusReal θ - L₁.graphRadiusReal θ)) :
    |ω₂ - ω₁| ≤ (4 * B / (2 * Real.pi)) *
      (∫ θ in 0..2 * Real.pi, L₂.graphRadiusReal θ - L₁.graphRadiusReal θ) := by
  have hg : Continuous (fun θ => L₂.graphRadiusReal θ - L₁.graphRadiusReal θ) :=
    L₂.graph_radius_lipschitz.continuous.sub L₁.graph_radius_lipschitz.continuous
  have hp : Function.Periodic
      (fun θ => L₂.graphRadiusReal θ - L₁.graphRadiusReal θ) (2 * Real.pi) := by
    intro θ
    change L₂.graphRadiusReal (θ + 2 * Real.pi) - L₁.graphRadiusReal (θ + 2 * Real.pi) = _
    rw [L₂.graph_radius_periodic θ, L₁.graph_radius_periodic θ]
  have hb (θ : ℝ) : |L₂.graphAngularMap θ - L₁.graphAngularMap θ| ≤
      B * (L₂.graphRadiusReal θ - L₁.graphRadiusReal θ) := by
    unfold AnalyticInvariantLift.graphAngularMap
    rw [hm₁ θ, hm₂ θ]
    exact hbound θ
  have hh := RotationAverage.rotation_gap_integral_bound
    L₁.angleOrderIso L₂.angleOrderIso
    (mul_pos (by norm_num : (0 : ℝ) < 2) Real.pi_pos) hB
    L₁.angle_order_iso_deck L₂.angle_order_iso_deck
    L₁.graph_angular_conjugacy L₂.graph_angular_conjugacy
    L₁.angle_inverse_lipschitz hg (fun θ => sub_nonneg.mpr (horder θ)) hp
    L₂.angle_order_iso_hasDerivAt L₂.angular_derivative_continuous
    L₂.angular_deriv_lower hb
  convert hh using 1 <;> norm_num

theorem AnalyticInvariantLift.graph_frequency_area_abs
    (hω : Irrational (ω₁ / (2 * Real.pi)))
    (hm₁ : ∀ θ : ℝ, M₁ ((θ : ℂ), (L₁.graphRadiusReal θ : ℂ)) =
      F ((θ : ℂ), (L₁.graphRadiusReal θ : ℂ)))
    (hm₂ : ∀ θ : ℝ, M₂ ((θ : ℂ), (L₂.graphRadiusReal θ : ℂ)) =
      F ((θ : ℂ), (L₂.graphRadiusReal θ : ℂ)))
    (hB : 0 ≤ B) (hm : 0 < m)
    (hmin₁ : m ≤ L₁.center - L₁.displacement)
    (hmin₂ : m ≤ L₂.center - L₂.displacement)
    (hbound : ∀ θ : ℝ,
      |(F ((θ : ℂ), (L₂.graphRadiusReal θ : ℂ))).1.re -
        (F ((θ : ℂ), (L₁.graphRadiusReal θ : ℂ))).1.re| ≤
          B * |L₂.graphRadiusReal θ - L₁.graphRadiusReal θ|) :
    |ω₂ - ω₁| ≤ ((4 * B / (2 * Real.pi)) / m) *
      |RotationAverage.radialArea (2 * Real.pi) L₂.graphRadiusReal -
        RotationAverage.radialArea (2 * Real.pi) L₁.graphRadiusReal| := by
  have hT : 0 ≤ 2 * Real.pi := (mul_pos (by norm_num : (0 : ℝ) < 2) Real.pi_pos).le
  have hQ : 0 ≤ 4 * B / (2 * Real.pi) := div_nonneg (mul_nonneg (by norm_num) hB) hT
  have hc : 0 ≤ (4 * B / (2 * Real.pi)) / m := div_nonneg hQ hm.le
  rcases L₁.graph_radius_real_order L₂ hω with ho | ho
  · have hg := L₁.graph_frequency_gap L₂ hm₁ hm₂ hB ho (fun θ => by
      simpa only [abs_of_nonneg (sub_nonneg.mpr (ho θ))] using hbound θ)
    have ha := RotationAverage.frequency_area_of_gap hT hm hQ
      L₁.graph_radius_lipschitz.continuous L₂.graph_radius_lipschitz.continuous
      (fun θ => hmin₁.trans (L₁.graph_radius_bounds θ).1) ho hg
    exact ha.trans (mul_le_mul_of_nonneg_left (le_abs_self _) hc)
  · have hb (θ : ℝ) :
        |(F ((θ : ℂ), (L₁.graphRadiusReal θ : ℂ))).1.re -
          (F ((θ : ℂ), (L₂.graphRadiusReal θ : ℂ))).1.re| ≤
            B * (L₁.graphRadiusReal θ - L₂.graphRadiusReal θ) := by
      rw [abs_sub_comm]
      have hh := hbound θ
      rw [abs_sub_comm (L₂.graphRadiusReal θ),
        abs_of_nonneg (sub_nonneg.mpr (ho θ))] at hh
      exact hh
    have hg := L₂.graph_frequency_gap L₁ hm₂ hm₁ hB ho hb
    have ha := RotationAverage.frequency_area_of_gap hT hm hQ
      L₂.graph_radius_lipschitz.continuous L₁.graph_radius_lipschitz.continuous
      (fun θ => hmin₂.trans (L₂.graph_radius_bounds θ).1) ho hg
    have hh := ha.trans (mul_le_mul_of_nonneg_left (le_abs_self _) hc)
    simpa only [abs_sub_comm ω₁ ω₂,
      abs_sub_comm (RotationAverage.radialArea (2 * Real.pi) L₁.graphRadiusReal)] using hh

end Comparison

end ABCFlow.Moser

