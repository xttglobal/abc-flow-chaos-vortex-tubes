/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.JointAnalyticFlow
import ABCFlow.ABCFlux

/-! The exact coordinates used by the periodic-core certificates.

Only spatial coordinates are divided by π; physical time is unchanged.
The scaled flow is conjugate to the actual cover flow. The section flux
identity is transferred with its exact π³ volume factor.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow

open Filter
open scoped Topology ContDiff

def scaledField (x : Space) : Space := Real.pi⁻¹ • field (Real.pi • x)
def scaledFlow (t : ℝ) (x : Space) : Space := Real.pi⁻¹ • coverFlow t (Real.pi • x)
def scaledDeck (k : Fin 3 → ℤ) : Space := fun i => 2 * (k i : ℝ)

@[simp] theorem pi_smul_scaledFlow (t : ℝ) (x : Space) :
    Real.pi • scaledFlow t x = coverFlow t (Real.pi • x) := by
  simp [scaledFlow, smul_smul, Real.pi_ne_zero]

@[simp] theorem scaledFlow_zero (x : Space) : scaledFlow 0 x = x := by
  simp [scaledFlow, smul_smul, Real.pi_ne_zero]

theorem scaledFlow_add (s t : ℝ) (x : Space) :
    scaledFlow (s + t) x = scaledFlow s (scaledFlow t x) := by
  simp [scaledFlow, smul_smul, Real.pi_ne_zero, Flow.map_add]

theorem scaledFlow_hasDerivAt (x : Space) (t : ℝ) :
    HasDerivAt (fun s => scaledFlow s x) (scaledField (scaledFlow t x)) t := by
  simpa [scaledField, scaledFlow, smul_smul, Real.pi_ne_zero] using!
    (coverFlow_hasDerivAt (Real.pi • x) t).const_smul Real.pi⁻¹

theorem scaledFlow_analyticAt_joint (t : ℝ) (x : Space) :
    AnalyticAt ℝ (fun p : ℝ × Space => scaledFlow p.1 p.2) (t, x) := by
  have hp : AnalyticAt ℝ (fun p : ℝ × Space => (p.1, Real.pi • p.2)) (t, x) := by
    have hs : AnalyticAt ℝ (fun p : ℝ × Space => Real.pi • p.2) (t, x) := by
      simpa using! (analyticAt_snd : AnalyticAt ℝ (fun p : ℝ × Space => p.2) (t, x)).const_smul (c := Real.pi)
    exact analyticAt_fst.prod hs
  have h := (coverFlow_analyticAt_joint t (Real.pi • x)).comp
    (f := fun p : ℝ × Space => (p.1, Real.pi • p.2)) hp
  simpa [scaledFlow, Function.comp_def] using! h.const_smul (c := Real.pi⁻¹)

theorem scaledField_analyticAt (x : Space) : AnalyticAt ℝ scaledField x := by
  have h := (field_contDiff ω).contDiffAt.analyticAt (x := Real.pi • x)
  have hp : AnalyticAt ℝ (fun y : Space => Real.pi • y) x := by fun_prop
  have hc := h.comp (f := fun y : Space => Real.pi • y) hp
  simpa [scaledField, Function.comp_def] using! hc.const_smul (c := Real.pi⁻¹)

@[simp] theorem pi_smul_scaledDeck (k : Fin 3 → ℤ) : Real.pi • scaledDeck k = deck k := by
  ext i
  simp [scaledDeck, deck]
  ring

theorem scaledField_deck (x : Space) (k : Fin 3 → ℤ) :
    scaledField (x + scaledDeck k) = scaledField x := by
  simp only [scaledField, smul_add, pi_smul_scaledDeck, field_deck]

theorem scaled_chart (b e₁ e₂ : Space) (y : Foundations.Dynamics.Plane) :
    Foundations.Dynamics.chart (Real.pi • b) (Real.pi • e₁) (Real.pi • e₂) y =
      Real.pi • Foundations.Dynamics.chart b e₁ e₂ y := by
  simp only [Foundations.Dynamics.chart, smul_add, smul_smul]
  rw [mul_comm (y 0) Real.pi, mul_comm (y 1) Real.pi]

theorem triple_smul (a b c : Space) (r s t : ℝ) :
    Foundations.Dynamics.triple (r • a) (s • b) (t • c) =
      (r * s * t) * Foundations.Dynamics.triple a b c := by
  simp [Foundations.Dynamics.triple, Foundations.Dynamics.columns3, Matrix.det_fin_three]
  ring

/-- The rescaling contributes π³, rather than π or π², to the flux density. -/
theorem physical_flux_eq_scaled (x e₁ e₂ : Space) :
    Foundations.Dynamics.flux field (Real.pi • x) (Real.pi • e₁) (Real.pi • e₂) =
      Real.pi ^ 3 * Foundations.Dynamics.flux scaledField x e₁ e₂ := by
  change Foundations.Dynamics.triple (field (Real.pi • x)) (Real.pi • e₁) (Real.pi • e₂) =
    Real.pi ^ 3 * Foundations.Dynamics.triple
      (Real.pi⁻¹ • field (Real.pi • x)) e₁ e₂
  have hl := triple_smul (field (Real.pi • x)) e₁ e₂ 1 Real.pi Real.pi
  have hr := triple_smul (field (Real.pi • x)) e₁ e₂ Real.pi⁻¹ 1 1
  simp only [one_smul, one_mul, mul_one] at hl hr
  rw [hl, hr]
  field_simp

/-- Section-flux preservation in the exact spatially scaled certificate chart.
The event equation uses a positive deck translation at the target; the return
coordinates therefore incorporate translation back by its negative. -/
theorem scaled_periodic_section_flux
    (b e₁ e₂ : Space) (k : Fin 3 → ℤ)
    (τ : Foundations.Dynamics.Plane → ℝ)
    (P : Foundations.Dynamics.Plane → Foundations.Dynamics.Plane)
    (y : Foundations.Dynamics.Plane)
    (hτ : DifferentiableAt ℝ τ y) (hP : DifferentiableAt ℝ P y)
    (hevent : ∀ᶠ z in 𝓝 y,
      Foundations.Dynamics.chart (b + scaledDeck k) e₁ e₂ (P z) =
        scaledFlow (τ z) (Foundations.Dynamics.chart b e₁ e₂ z)) :
    Foundations.Dynamics.flux scaledField (Foundations.Dynamics.chart b e₁ e₂ (P y)) e₁ e₂ *
      Matrix.det (LinearMap.toMatrix' (fderiv ℝ P y).toLinearMap) =
      Foundations.Dynamics.flux scaledField (Foundations.Dynamics.chart b e₁ e₂ y) e₁ e₂ := by
  have he : ∀ᶠ z in 𝓝 y,
      Foundations.Dynamics.chart (Real.pi • b + deck k) (Real.pi • e₁) (Real.pi • e₂) (P z) =
        coverFlow (τ z) (Foundations.Dynamics.chart (Real.pi • b)
          (Real.pi • e₁) (Real.pi • e₂) z) := by
    filter_upwards [hevent] with z hz
    have h := congrArg (fun v : Space => Real.pi • v) hz
    rw [pi_smul_scaledFlow] at h
    rw [← scaled_chart, smul_add, pi_smul_scaledDeck] at h
    simpa only [scaled_chart] using h
  have h := abc_periodic_section_flux (Real.pi • b) (Real.pi • e₁) (Real.pi • e₂)
    k τ P y hτ hP he
  simp only [scaled_chart, physical_flux_eq_scaled] at h
  apply mul_left_cancel₀ (pow_ne_zero 3 Real.pi_ne_zero)
  simpa only [mul_assoc] using h

end ABCFlow

