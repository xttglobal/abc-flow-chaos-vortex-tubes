/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnFlux
import ABCFlow.KAMFluxBounds
import ABCFlow.AnalyticEvent

/-! Analytic return germs in the exact two KAM section charts.
A true deck-closing orbit is an explicit premise. This file constructs the
analytic time and return germ, including its actual event equation and fixed
point; it does not assert first return to the whole projected affine plane.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow

open Filter Set
open scoped Topology ContDiff

theorem exists_scaled_analytic_event (ℓ : Space →L[ℝ] ℝ) (x : Space) (t : ℝ)
    (ht : ℓ (scaledField (scaledFlow t x)) ≠ 0) :
    ∃ τ : Space → ℝ, τ x = t ∧ AnalyticAt ℝ τ x ∧
      AnalyticAt ℝ (fun y => scaledFlow (τ y) y) x ∧
      (∀ᶠ y in 𝓝 x, ℓ (scaledFlow (τ y) y) = ℓ (scaledFlow t x)) := by
  have hh : field (coverFlow t (Real.pi • x)) = Real.pi • scaledField (scaledFlow t x) := by
    simp [scaledField, smul_smul, Real.pi_ne_zero]
  have hp : ℓ (field (coverFlow t (Real.pi • x))) ≠ 0 := by
    rw [hh, map_smul]
    exact mul_ne_zero Real.pi_ne_zero ht
  obtain ⟨τ, hτ, ha, hf, he, _⟩ := exists_analytic_event ℓ (Real.pi • x) t hp
  have hs : AnalyticAt ℝ (fun y : Space => Real.pi • y) x := by fun_prop
  refine ⟨fun y => τ (Real.pi • y), hτ, ha.comp hs, ?_, ?_⟩
  · have h := hf.comp (f := fun y : Space => Real.pi • y) hs
    simpa [scaledFlow, Function.comp_def] using! h.const_smul (c := Real.pi⁻¹)
  · filter_upwards [hs.continuousAt.eventually he] with y hy
    simpa [scaledFlow, map_smul] using congrArg (fun s : ℝ => Real.pi⁻¹ * s) hy

namespace KAM

theorem chart_analyticAt (c : Core) (u : Plane) : AnalyticAt ℝ (chart c) u := by
  have h : ContDiff ℝ ω (chart c) := by
    apply contDiff_pi.mpr
    intro j
    cases c <;> fin_cases j <;> simp [chart_i, chart_ii] <;> fun_prop
  exact h.contDiffAt.analyticAt

theorem coordinates_analyticAt (c : Core) (x : Space) : AnalyticAt ℝ (coordinates c) x := by
  have h : ContDiff ℝ ω (coordinates c) := by
    apply contDiff_pi.mpr
    intro j
    cases c <;> fin_cases j <;> simp [coordinates] <;> fun_prop
  exact h.contDiffAt.analyticAt

/-- Analytic fixed-point return germ from any actual closing orbit in a positive flux box. -/
theorem exists_analytic_return_germ (c : Core) (m : Plane) (T : ℝ)
    (hm : m ∈ fluxBox c)
    (hclose : scaledFlow T (chart c m) = chart c m + scaledDeck (winding c)) :
    ∃ (τ : Plane → ℝ) (P : Plane → Plane),
      τ m = T ∧ P m = m ∧ AnalyticAt ℝ τ m ∧ AnalyticAt ℝ P m ∧
      ReturnEquation c τ P m ∧ (fderiv ℝ P m).toLinearMap.det = 1 := by
  have ht : normal c (scaledField (scaledFlow T (chart c m))) ≠ 0 := by
    rw [hclose, scaledField_deck]
    exact normal_field_ne_zero_on_fluxBox c hm
  obtain ⟨τ, hτ, ha, hf, he⟩ := exists_scaled_analytic_event (normal c) (chart c m) T ht
  let time : Plane → ℝ := fun u => τ (chart c u)
  let point : Plane → Space := fun u => scaledFlow (time u) (chart c u)
  let P : Plane → Plane := fun u => coordinates c (point u - scaledDeck (winding c))
  have hat : AnalyticAt ℝ time m := ha.comp (chart_analyticAt c m)
  have hap : AnalyticAt ℝ point m := hf.comp (chart_analyticAt c m)
  have hP : AnalyticAt ℝ P m := (coordinates_analyticAt c _).comp
    (hap.sub (analyticAt_const (v := scaledDeck (winding c))))
  have htime : time m = T := hτ
  have hpoint : point m = chart c m + scaledDeck (winding c) := by
    change scaledFlow (time m) (chart c m) = _
    rw [htime, hclose]
  have hfix : P m = m := by
    simp [P, hpoint]
  have hevent : ReturnEquation c time P m := by
    filter_upwards [(chart_analyticAt c m).continuousAt.eventually he] with u hu
    have hn : normal c (point u - scaledDeck (winding c)) = level c := by
      rw [map_sub]
      change normal c (scaledFlow (τ (chart c u)) (chart c u)) - _ = _
      rw [hu, hclose, map_add, normal_chart]
      ring
    change chart c (coordinates c (point u - scaledDeck (winding c))) +
      scaledDeck (winding c) = point u
    rw [chart_coordinates c _ hn, sub_add_cancel]
  exact ⟨time, P, htime, hfix, hat, hP, hevent,
    return_det_at_fixedPoint c time P m hat.differentiableAt hP.differentiableAt
      hevent hfix (density_pos_on_fluxBox c hm).ne'⟩

end KAM
end ABCFlow

