/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.VariationalODE
import Foundations.Dynamics.VariationalFlux

/-!
The shared flux theorem specialized to the actual equal-parameter ABC flow.
The ODE, variational equation, joint differentiability, and zero divergence
are proved inputs, not consumer hypotheses. Event-map hypotheses specify
the actual local section map; event existence and analyticity are separate.
-/

set_option autoImplicit false

namespace ABCFlow
open Filter Set
open scoped Topology Matrix.Norms.Elementwise

theorem field_divergence_zero (x : Space) :
    Matrix.trace (Foundations.Dynamics.jac field x) = 0 := by
  simp [Foundations.Dynamics.jac, field_fderiv, Matrix.trace, Matrix.diag,
    LinearMap.toMatrix'_apply, Fin.sum_univ_succ, jacobian_apply]

theorem coverFlow_variational_integralCurve (x v : Space) :
    IsIntegralCurveOn (fun t => fderiv ℝ (coverFlow t) x v)
      (fun t z => fderiv ℝ field (coverFlow t x) z) Set.univ := by
  intro t _
  simpa only [field_fderiv, flowDerivative] using
    (flowDerivative_apply_hasDerivAt x v t).hasDerivWithinAt

/-- Signed flux preservation along the actual ABC flow, at all real times. -/
theorem coverFlow_flux (x v w : Space) (t : ℝ) :
    Foundations.Dynamics.flux field (coverFlow t x)
      (flowDerivative t x v) (flowDerivative t x w) =
      Foundations.Dynamics.flux field x v w := by
  have h := Foundations.Dynamics.flux_eq_of_variational
    (X := field) (q := fun s => coverFlow s x)
    (v := fun s => flowDerivative s x v) (w := fun s => flowDerivative s x w)
    convex_univ (s := 0) (t := t) (mem_univ _) (mem_univ _)
    (fun s _ => (field_hasFDerivAt _).differentiableAt)
    (fun s _ => (coverFlow_hasDerivAt x s).hasDerivWithinAt)
    (coverFlow_variational_integralCurve x v)
    (coverFlow_variational_integralCurve x w)
    (fun s _ => field_divergence_zero _)
  simpa using h

/-- Liouville's identity for the actual spatial derivative of the ABC flow. -/
theorem coverFlow_det_derivative (x : Space) (t : ℝ) :
    Matrix.det (LinearMap.toMatrix' (flowDerivative t x).toLinearMap) = 1 := by
  let M : ℝ → Foundations.Dynamics.Mat3 := fun r =>
    Foundations.Dynamics.columns3
      (flowDerivative r x (Pi.single 0 1))
      (flowDerivative r x (Pi.single 1 1))
      (flowDerivative r x (Pi.single 2 1))
  have hM : IsIntegralCurveOn M
      (fun r N => Foundations.Dynamics.jac field (coverFlow r x) * N) Set.univ := by
    intro r _
    change HasDerivWithinAt M
      (Foundations.Dynamics.jac field (coverFlow r x) * M r) Set.univ r
    dsimp [M]
    rw [Foundations.Dynamics.columns3_mul]
    simp only [Foundations.Dynamics.jac, LinearMap.toMatrix'_mulVec,
      ContinuousLinearMap.coe_coe, field_fderiv]
    exact Foundations.Dynamics.columns3_deriv
      (flowDerivative_apply_hasDerivAt x (Pi.single 0 1) r).hasDerivWithinAt
      (flowDerivative_apply_hasDerivAt x (Pi.single 1 1) r).hasDerivWithinAt
      (flowDerivative_apply_hasDerivAt x (Pi.single 2 1) r).hasDerivWithinAt
  have h := Foundations.Dynamics.det_eq_of_trace_zero convex_univ
    (s := 0) (t := t) (mem_univ _) (mem_univ _) hM
    (fun r _ => field_divergence_zero _)
  have hmatrix : M t = LinearMap.toMatrix' (flowDerivative t x).toLinearMap := by
    ext i j
    fin_cases j <;> simp [M, Foundations.Dynamics.columns3, LinearMap.toMatrix'_apply]
  rw [hmatrix] at h
  simpa [M, Foundations.Dynamics.columns3, Matrix.det_fin_three] using h

/-- The variable-time section flux identity for the actual ABC flow.
The target section is the source section translated by the exact deck vector.
All flow and variational hypotheses of the shared theorem are discharged. -/
theorem abc_periodic_section_flux
    (b e₁ e₂ : Space) (k : Fin 3 → ℤ)
    (τ : Foundations.Dynamics.Plane → ℝ)
    (P : Foundations.Dynamics.Plane → Foundations.Dynamics.Plane)
    (y : Foundations.Dynamics.Plane)
    (hτ : DifferentiableAt ℝ τ y) (hP : DifferentiableAt ℝ P y)
    (hevent : ∀ᶠ z in nhds y,
      Foundations.Dynamics.chart (b + deck k) e₁ e₂ (P z) =
        coverFlow (τ z) (Foundations.Dynamics.chart b e₁ e₂ z)) :
    Foundations.Dynamics.flux field (Foundations.Dynamics.chart b e₁ e₂ (P y)) e₁ e₂ *
      Matrix.det (LinearMap.toMatrix' (fderiv ℝ P y).toLinearMap) =
      Foundations.Dynamics.flux field (Foundations.Dynamics.chart b e₁ e₂ y) e₁ e₂ := by
  apply Foundations.Dynamics.periodic_section_flux_jacobian
    field (fun t x => coverFlow t x) b e₁ e₂ (deck k) (fun x => field_deck x k)
    τ P y Set.univ convex_univ (mem_univ _) (mem_univ _)
    (fun x => by simp)
    (fun t _ => (field_hasFDerivAt _).differentiableAt)
    (fun t _ => (coverFlow_hasDerivAt _ t).hasDerivWithinAt)
    (fun v => coverFlow_variational_integralCurve _ v)
    (fun t _ => field_divergence_zero _)
    (coverFlow_hasStrictFDerivAt_joint _).hasFDerivAt.differentiableAt
    (coverFlow_hasDerivAt _ _) hτ hP hevent

/-- At any transverse fixed point of that actual section map, det DP = 1. -/
theorem abc_periodic_section_det_one
    (b e₁ e₂ : Space) (k : Fin 3 → ℤ)
    (τ : Foundations.Dynamics.Plane → ℝ)
    (P : Foundations.Dynamics.Plane → Foundations.Dynamics.Plane)
    (y : Foundations.Dynamics.Plane)
    (hτ : DifferentiableAt ℝ τ y) (hP : DifferentiableAt ℝ P y)
    (hevent : ∀ᶠ z in nhds y,
      Foundations.Dynamics.chart (b + deck k) e₁ e₂ (P z) =
        coverFlow (τ z) (Foundations.Dynamics.chart b e₁ e₂ z))
    (hfixed : P y = y)
    (htransverse : Foundations.Dynamics.flux field
      (Foundations.Dynamics.chart b e₁ e₂ y) e₁ e₂ ≠ 0) :
    Matrix.det (LinearMap.toMatrix' (fderiv ℝ P y).toLinearMap) = 1 := by
  have h := abc_periodic_section_flux b e₁ e₂ k τ P y hτ hP hevent
  rw [hfixed] at h
  exact (mul_left_cancel₀ htransverse) (h.trans (mul_one _).symm)

end ABCFlow

