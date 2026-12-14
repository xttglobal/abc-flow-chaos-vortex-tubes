/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMQuarterDerivative
import ABCFlow.KAMReturnFlux

/-! Trace of an actual transverse return germ. The neighborhood return equation,
not a single orbit closure, is differentiated. Time is physical throughout. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
open Filter
open scoped Topology Matrix

theorem scaledSpatialDerivative_velocity (T : ℝ) (x : Space) :
    scaledSpatialDerivative T x (scaledField x) = scaledField (scaledFlow T x) := by
  have hl := (scaledFlow_hasFDerivAt_spatial T (scaledFlow 0 x)).comp_hasDerivAt 0
    (scaledFlow_hasDerivAt x 0)
  have he : (fun s => scaledFlow T (scaledFlow s x)) =
      (fun s => scaledFlow s (scaledFlow T x)) := by
    funext s
    rw [← scaledFlow_add, ← scaledFlow_add, add_comm T s]
  simp only [Function.comp_def] at hl
  rw [he] at hl
  simpa only [scaledFlow_zero] using hl.unique (scaledFlow_hasDerivAt (scaledFlow T x) 0)

theorem scaledFlow_hasFDerivAt_joint (T : ℝ) (x : Space) :
    HasFDerivAt (fun z : ℝ × Space => scaledFlow z.1 z.2)
      ((ContinuousLinearMap.toSpanSingleton ℝ (scaledField (scaledFlow T x))).coprod
        (scaledSpatialDerivative T x)) (T,x) := by
  have hp := (hasFDerivAt_fst (𝕜 := ℝ) (p := (T,x))).prodMk
    ((hasFDerivAt_snd (𝕜 := ℝ) (p := (T,x))).const_smul Real.pi)
  have h := ((coverFlow_hasStrictFDerivAt_joint (T,Real.pi • x)).hasFDerivAt.comp (T,x)
    hp).const_smul Real.pi⁻¹
  change HasFDerivAt (fun z : ℝ × Space => scaledFlow z.1 z.2) _ (T,x) at h
  convert! h using 1
  apply ContinuousLinearMap.ext
  intro v
  simp [ContinuousLinearMap.coprod_apply, ContinuousLinearMap.comp_apply,
    scaledField, scaledSpatialDerivative, flowDerivative, smul_add, map_smul,
    smul_smul, Real.pi_ne_zero, mul_comm]

namespace KAM

def coreIChartLinear : Plane →L[ℝ] Space :=
  Foundations.Dynamics.chartLinear (e₁ .i) (e₂ .i)

@[simp] theorem coreIChartLinear_apply (v : Plane) : coreIChartLinear v = ![0,v 0,v 1] := by
  ext i
  fin_cases i <;> simp [coreIChartLinear, Foundations.Dynamics.chartLinear, e₁, e₂]

theorem coreIChart_hasFDerivAt (u : Plane) :
    HasFDerivAt (chart .i) coreIChartLinear u :=
  Foundations.Dynamics.chart_hasFDerivAt (base .i) (e₁ .i) (e₂ .i) u

/-- The exact derivative identity retains the normal speed and time derivative. -/
theorem core_i_return_derivative (u : Plane) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (hτ : DifferentiableAt ℝ τ u) (hP : DifferentiableAt ℝ P u)
    (ht : τ u=T) (hfix : P u=u) (he : ReturnEquation .i τ P u) :
    ∀ v : Plane, coreIChartLinear (fderiv ℝ P u v) =
      (fderiv ℝ τ u v) • scaledField (chart .i u) +
        scaledSpatialDerivative T (chart .i u) (coreIChartLinear v) := by
  have hc : scaledFlow T (chart .i u) = chart .i u + scaledDeck (winding .i) := by
    have hh := he.self_of_nhds
    simpa only [ht, hfix] using hh.symm
  have hl := ((coreIChart_hasFDerivAt (P u)).comp u hP.hasFDerivAt).add_const
    (scaledDeck (winding .i))
  have hr := (scaledFlow_hasFDerivAt_joint (τ u) (chart .i u)).comp u
    (hτ.hasFDerivAt.prodMk (coreIChart_hasFDerivAt u))
  have he' : (fun v => chart .i (P v) + scaledDeck (winding .i)) =ᶠ[𝓝 u]
      (fun v => scaledFlow (τ v) (chart .i v)) := he
  have hd := (hl.congr_of_eventuallyEq he'.symm).unique hr
  intro v
  have h := congrArg (fun L : Plane →L[ℝ] Space => L v) hd
  simpa only [ContinuousLinearMap.comp_apply, ContinuousLinearMap.coprod_apply,
    ContinuousLinearMap.prod_apply, ContinuousLinearMap.toSpanSingleton_apply, ht, hc,
    scaledField_deck] using h

theorem core_i_return_trace (u : Plane) (T : ℝ) (τ : Plane → ℝ) (P : Plane → Plane)
    (hτ : DifferentiableAt ℝ τ u) (hP : DifferentiableAt ℝ P u)
    (ht : τ u=T) (hfix : P u=u) (he : ReturnEquation .i τ P u)
    (hspeed : scaledField (chart .i u) 0 ≠ 0) :
    Matrix.trace (LinearMap.toMatrix' (fderiv ℝ P u).toLinearMap) =
      Matrix.trace (scaledSpatialMatrix T (chart .i u)) - 1 := by
  let f := scaledField (chart .i u)
  let M := scaledSpatialMatrix T (chart .i u)
  let B := LinearMap.toMatrix' (fderiv ℝ P u).toLinearMap
  have hv : M *ᵥ f = f := by
    have hc : scaledFlow T (chart .i u) = chart .i u + scaledDeck (winding .i) := by
      have hh := he.self_of_nhds
      simpa only [ht, hfix] using hh.symm
    change (LinearMap.toMatrix' (scaledSpatialDerivative T (chart .i u)).toLinearMap) *ᵥ f = f
    rw [LinearMap.toMatrix'_mulVec]
    change scaledSpatialDerivative T (chart .i u) (scaledField (chart .i u)) = _
    rw [scaledSpatialDerivative_velocity, hc, scaledField_deck]
  have hv0 := congrFun hv 0
  simp only [Matrix.mulVec, dotProduct, Fin.sum_univ_three] at hv0
  have hd0 := core_i_return_derivative u T τ P hτ hP ht hfix he (Pi.single 0 1)
  have hd1 := core_i_return_derivative u T τ P hτ hP ht hfix he (Pi.single 1 1)
  have hj0 : coreIChartLinear (Pi.single 0 1) = (Pi.single (1 : Fin 3) 1 : Space) := by
    ext i
    fin_cases i <;> norm_num [Pi.single_apply, Fin.ext_iff]
  have hj1 : coreIChartLinear (Pi.single 1 1) = (Pi.single (2 : Fin 3) 1 : Space) := by
    ext i
    fin_cases i <;> norm_num [Pi.single_apply, Fin.ext_iff]
  rw [hj0] at hd0
  rw [hj1] at hd1
  have h00 := congrFun hd0 0
  have h10 := congrFun hd0 1
  have h01 := congrFun hd1 0
  have h21 := congrFun hd1 2
  simp only [coreIChartLinear_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Pi.add_apply, Pi.smul_apply, smul_eq_mul] at h00 h10 h01 h21
  change 0 = _ * f 0 + M 0 1 at h00
  change B 0 0 = _ * f 1 + M 1 1 at h10
  change 0 = _ * f 0 + M 0 2 at h01
  change B 1 1 = _ * f 2 + M 2 2 at h21
  change Matrix.trace B = Matrix.trace M - 1
  simp only [Matrix.trace, Matrix.diag_apply, Fin.sum_univ_two, Fin.sum_univ_three]
  apply mul_right_cancel₀ hspeed
  change (B 0 0+B 1 1)*f 0 = (M 0 0+M 1 1+M 2 2-1)*f 0
  linear_combination (norm := ring_nf!)
    (f 0)*h10 + (f 0)*h21 - (f 1)*h00 - (f 2)*h01 - hv0

end KAM
end ABCFlow
