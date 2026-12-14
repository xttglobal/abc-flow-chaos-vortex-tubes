/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.ScaledFlow
import ABCFlow.HSet
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-! Exact flux densities and analytic primitives for the two KAM section charts.

These are identities for the actual spatially scaled ABC vector field. The
second section constant is the exact recorded binary64 number, not its
decimal display. Numerical existence and jet validation are separate inputs.
-/

set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM

open scoped Topology ContDiff

inductive Core | i | ii
  deriving DecidableEq, Fintype

def sectionC : ℝ := 1793108191637563 / 1125899906842624

def base : Core → Space
  | .i => ![-1/2, 0, 0]
  | .ii => ![sectionC, 0, 0]

def e₁ : Core → Space
  | .i => ![0, 1, 0]
  | .ii => ![1, -1, 0]

def e₂ : Core → Space
  | .i => ![0, 0, 1]
  | .ii => ![1, 0, 1]

def winding : Core → (Fin 3 → ℤ)
  | .i => ![1, 0, 0]
  | .ii => ![-1, -1, 1]

def chart (c : Core) (u : Plane) : Space :=
  Foundations.Dynamics.chart (base c) (e₁ c) (e₂ c) u

def coordinates : Core → Space → Plane
  | .i => fun x => ![x 1, x 2]
  | .ii => fun x => ![-x 1, x 2]

def normal : Core → Space →L[ℝ] ℝ
  | .i => ContinuousLinearMap.proj 0
  | .ii => (ContinuousLinearMap.proj 0 : Space →L[ℝ] ℝ) + ContinuousLinearMap.proj 1 - ContinuousLinearMap.proj 2

def orientation : Core → ℝ
  | .i => 1
  | .ii => -1

def level : Core → ℝ
  | .i => -1/2
  | .ii => sectionC

def density (c : Core) (u : Plane) : ℝ :=
  Foundations.Dynamics.flux scaledField (chart c u) (e₁ c) (e₂ c)

@[simp] theorem chart_i (u : Plane) : chart .i u = ![-1/2, u 0, u 1] := by
  ext j
  fin_cases j <;> simp [chart, Foundations.Dynamics.chart, base, e₁, e₂]

@[simp] theorem chart_ii (u : Plane) : chart .ii u = ![sectionC + u 0 + u 1, -u 0, u 1] := by
  ext j
  fin_cases j <;> simp [chart, Foundations.Dynamics.chart, base, e₁, e₂]

@[simp] theorem coordinates_chart (c : Core) (u : Plane) : coordinates c (chart c u) = u := by
  cases c <;> ext j <;> fin_cases j <;> simp [coordinates]

theorem normal_chart (c : Core) (u : Plane) : normal c (chart c u) = level c := by
  cases c <;> simp [normal, level] <;> ring

theorem chart_coordinates (c : Core) (x : Space) (hx : normal c x = level c) :
    chart c (coordinates c x) = x := by
  cases c <;> ext j <;> fin_cases j <;> simp [coordinates, normal, level] at hx ⊢ <;> linarith

theorem density_eq_normal (c : Core) (u : Plane) :
    density c u = orientation c * normal c (scaledField (chart c u)) := by
  cases c <;> simp [density, Foundations.Dynamics.flux, Foundations.Dynamics.triple,
    Foundations.Dynamics.columns3, Matrix.det_fin_three, e₁, e₂, orientation, normal] <;> ring

theorem density_i (u : Plane) :
    density .i u = (Real.sin (Real.pi * u 1) + Real.cos (Real.pi * u 0)) / Real.pi := by
  rw [density_eq_normal]
  simp [orientation, normal, scaledField, field, div_eq_mul_inv]
  ring

theorem density_ii (u : Plane) :
    density .ii u =
      (-Real.sin (Real.pi * u 1) - Real.cos (Real.pi * u 0) -
       Real.sin (Real.pi * (sectionC + u 0 + u 1)) - Real.cos (Real.pi * u 1) -
       Real.sin (Real.pi * u 0) + Real.cos (Real.pi * (sectionC + u 0 + u 1))) / Real.pi := by
  rw [density_eq_normal]
  simp [orientation, normal, scaledField, field, div_eq_mul_inv, Real.cos_neg, Real.sin_neg]
  ring

theorem density_contDiff (c : Core) (n : ℕ∞ω) : ContDiff ℝ n (density c) := by
  change ContDiff ℝ n (fun u => density c u)
  cases c
  · simp_rw [density_i]
    fun_prop
  · simp_rw [density_ii]
    fun_prop

/-- An explicit primitive in the first section coordinate. -/
def primitive : Core → ℝ → ℝ → ℝ
  | .i => fun a b => (Real.pi * a * Real.sin (Real.pi * b) + Real.sin (Real.pi * a)) / Real.pi ^ 2
  | .ii => fun a b =>
      (Real.cos (Real.pi * a) - Real.sin (Real.pi * a) +
       Real.cos (Real.pi * (sectionC + a + b)) + Real.sin (Real.pi * (sectionC + a + b)) -
       Real.pi * a * (Real.sin (Real.pi * b) + Real.cos (Real.pi * b))) / Real.pi ^ 2

theorem primitive_contDiff (c : Core) (n : ℕ∞ω) :
    ContDiff ℝ n (fun u : Plane => primitive c (u 0) (u 1)) := by
  cases c <;> unfold primitive <;> fun_prop

theorem primitive_analyticAt (c : Core) (u : Plane) :
    AnalyticAt ℝ (fun v : Plane => primitive c (v 0) (v 1)) u :=
  (primitive_contDiff c ω).contDiffAt.analyticAt

theorem primitive_hasDerivAt (c : Core) (a b : ℝ) :
    HasDerivAt (fun s => primitive c s b) (density c ![a, b]) a := by
  have hA : HasDerivAt (fun s : ℝ => Real.pi * s) Real.pi a := by
    simpa using (hasDerivAt_id a).const_mul Real.pi
  have hD : HasDerivAt (fun s : ℝ => Real.pi * (sectionC + s + b)) Real.pi a := by
    simpa using (((hasDerivAt_id a).const_add sectionC).add_const b).const_mul Real.pi
  cases c
  · have h := ((hA.mul_const (Real.sin (Real.pi * b))).add hA.sin).div_const (Real.pi ^ 2)
    convert! h using 1
    rw [density_i]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
    field_simp <;> ring
  · have h := ((((hA.cos.sub hA.sin).add hD.cos).add hD.sin).sub
      (hA.mul_const (Real.sin (Real.pi * b) + Real.cos (Real.pi * b)))).div_const (Real.pi ^ 2)
    convert! h using 1
    rw [density_ii]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons]
    field_simp <;> ring

/-- The closed-form primitive is exactly the density integral, for any endpoints. -/
theorem integral_density (c : Core) (a₀ a b : ℝ) :
    (∫ s in a₀..a, density c ![s, b]) = primitive c a b - primitive c a₀ b := by
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt
    (fun s _ => primitive_hasDerivAt c s b)
  have hc : Continuous (fun s : ℝ => density c ![s, b]) :=
    (density_contDiff c 0).continuous.comp (by fun_prop)
  exact hc.intervalIntegrable _ _

end ABCFlow.KAM

