/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnTrace
import ABCFlow.KAMCoreIIMiranda

/-! Actual core-ii return trace from two chart tangent images. The derivative
comes from the neighborhood return equation. No full spatial matrix is needed. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Filter
open scoped Topology Matrix

def coreIIChartLinear : Plane →L[ℝ] Space :=
  Foundations.Dynamics.chartLinear (e₁ .ii) (e₂ .ii)

@[simp] theorem coreIIChartLinear_apply (v : Plane) :
    coreIIChartLinear v = ![v 0+v 1,-v 0,v 1] := by
  ext i
  fin_cases i <;> simp [coreIIChartLinear, Foundations.Dynamics.chartLinear, e₁, e₂]

@[simp] theorem coreIIEvent_chartLinear (v : Plane) : coreIIEvent (coreIIChartLinear v) = 0 := by
  simp [coreIIEvent,normal]

theorem coreIIChart_hasFDerivAt (u : Plane) :
    HasFDerivAt (chart .ii) coreIIChartLinear u :=
  Foundations.Dynamics.chart_hasFDerivAt (base .ii) (e₁ .ii) (e₂ .ii) u

theorem core_ii_return_derivative (u : Plane) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (hτ : DifferentiableAt ℝ τ u) (hP : DifferentiableAt ℝ P u)
    (ht : τ u=T) (hfix : P u=u) (he : ReturnEquation .ii τ P u) :
    ∀ v : Plane, coreIIChartLinear (fderiv ℝ P u v) =
      (fderiv ℝ τ u v) • scaledField (chart .ii u) +
        scaledSpatialDerivative T (chart .ii u) (coreIIChartLinear v) := by
  have hc : scaledFlow T (chart .ii u) = chart .ii u + scaledDeck (winding .ii) := by
    have hh := he.self_of_nhds
    simpa only [ht,hfix] using hh.symm
  have hl := ((coreIIChart_hasFDerivAt (P u)).comp u hP.hasFDerivAt).add_const
    (scaledDeck (winding .ii))
  have hr := (scaledFlow_hasFDerivAt_joint (τ u) (chart .ii u)).comp u
    (hτ.hasFDerivAt.prodMk (coreIIChart_hasFDerivAt u))
  have he' : (fun v => chart .ii (P v) + scaledDeck (winding .ii)) =ᶠ[𝓝 u]
      (fun v => scaledFlow (τ v) (chart .ii v)) := he
  have hd := (hl.congr_of_eventuallyEq he'.symm).unique hr
  intro v
  have h := congrArg (fun L : Plane →L[ℝ] Space => L v) hd
  simpa only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.coprod_apply,
    ContinuousLinearMap.prod_apply, ContinuousLinearMap.toSpanSingleton_apply, ht,hc,
    scaledField_deck] using h

def coreIITraceExpression (f U V : Space) : ℝ :=
  -U 1+V 2+(f 1*coreIIEvent U-f 2*coreIIEvent V)/coreIIEvent f

theorem core_ii_return_trace (u : Plane) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (hτ : DifferentiableAt ℝ τ u) (hP : DifferentiableAt ℝ P u)
    (ht : τ u=T) (hfix : P u=u) (he : ReturnEquation .ii τ P u)
    (hspeed : coreIIEvent (scaledField (chart .ii u)) ≠ 0) :
    Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P u).toLinearMap) =
      coreIITraceExpression (scaledField (chart .ii u))
        (scaledSpatialDerivative T (chart .ii u) (e₁ .ii))
        (scaledSpatialDerivative T (chart .ii u) (e₂ .ii)) := by
  let f := scaledField (chart .ii u)
  let U := scaledSpatialDerivative T (chart .ii u) (e₁ .ii)
  let V := scaledSpatialDerivative T (chart .ii u) (e₂ .ii)
  let B := LinearMap.toMatrix' (fderiv ℝ P u).toLinearMap
  have hd0 := core_ii_return_derivative u T τ P hτ hP ht hfix he (Pi.single 0 1)
  have hd1 := core_ii_return_derivative u T τ P hτ hP ht hfix he (Pi.single 1 1)
  have hj0 : coreIIChartLinear (Pi.single 0 1) = e₁ .ii := by
    ext i
    fin_cases i <;> norm_num [Pi.single_apply,Fin.ext_iff,e₁,Matrix.cons_val_two]
  have hj1 : coreIIChartLinear (Pi.single 1 1) = e₂ .ii := by
    ext i
    fin_cases i <;> norm_num [Pi.single_apply,Fin.ext_iff,e₂,Matrix.cons_val_two]
  rw [hj0] at hd0
  rw [hj1] at hd1
  have hY := congrFun hd0 1
  have hZ := congrFun hd1 2
  have hN0 := congrArg coreIIEvent hd0
  have hN1 := congrArg coreIIEvent hd1
  simp only [coreIIEvent_chartLinear,map_add,map_smul,smul_eq_mul] at hN0 hN1
  simp only [coreIIChartLinear_apply,Matrix.cons_val_one,Matrix.cons_val_two,
    Pi.add_apply,Pi.smul_apply,smul_eq_mul] at hY hZ
  change -(B 0 0) = _*f 1+U 1 at hY
  change B 1 1 = _*f 2+V 2 at hZ
  change 0 = _*coreIIEvent f+coreIIEvent U at hN0
  change 0 = _*coreIIEvent f+coreIIEvent V at hN1
  change Matrix.trace B = -U 1+V 2+(f 1*coreIIEvent U-f 2*coreIIEvent V)/coreIIEvent f
  apply mul_right_cancel₀ hspeed
  rw [add_mul,div_mul_cancel₀ _ hspeed]
  simp only [Matrix.trace,Matrix.diag_apply,Fin.sum_univ_two]
  linear_combination (norm := ring_nf!)
    -(coreIIEvent f)*hY+(coreIIEvent f)*hZ+(f 1)*hN0-(f 2)*hN1

theorem coreIITraceExpression_smul_field (a : ℝ) (ha : a ≠ 0) (f U V : Space) :
    coreIITraceExpression (a • f) U V = coreIITraceExpression f U V := by
  by_cases hf : coreIIEvent f = 0
  · simp [coreIITraceExpression,hf]
  · simp only [coreIITraceExpression,Pi.smul_apply,smul_eq_mul,map_smul]
    field_simp

theorem core_ii_return_trace_physical (u : Plane) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (hτ : DifferentiableAt ℝ τ u) (hP : DifferentiableAt ℝ P u)
    (ht : τ u=T) (hfix : P u=u) (he : ReturnEquation .ii τ P u)
    (hspeed : coreIIEvent (scaledField (chart .ii u)) ≠ 0) :
    Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P u).toLinearMap) =
      coreIITraceExpression (field (Real.pi • chart .ii u))
        (flowDerivative T (Real.pi • chart .ii u) (e₁ .ii))
        (flowDerivative T (Real.pi • chart .ii u) (e₂ .ii)) := by
  have hf : field (Real.pi • chart .ii u) = Real.pi • scaledField (chart .ii u) := by
    simp [scaledField,smul_smul,Real.pi_ne_zero]
  rw [core_ii_return_trace u T τ P hτ hP ht hfix he hspeed,hf,
    coreIITraceExpression_smul_field Real.pi Real.pi_ne_zero]
  rfl

end ABCFlow.KAM
