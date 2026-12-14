/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMQuarterDerivative
import ABCFlow.FlowHessian

/-! Higher spatial derivatives under the actual ABC scaling chart. Only space
is scaled: `scaledFlow t x = π⁻¹ • coverFlow t (π • x)`, at the same time `t`.
The general coordinate identity includes order zero. The second and third
derivatives consequently acquire factors π and π², respectively. -/

set_option autoImplicit false

namespace ABCFlow

theorem scaledFlow_contDiff_spatial (t : ℝ) (r : ℕ∞) :
    ContDiff ℝ r (scaledFlow t) := by
  exact ((coverFlow_contDiff_spatial t r).comp
    (contDiff_id.const_smul Real.pi)).const_smul Real.pi⁻¹

/-- Actual arbitrary-order coordinate derivatives under the linear spatial
chart. The form `π⁻¹ * π^n` is valid also at order zero. Directions on the right
are unscaled; multilinearity accounts for all `n` input factors of π. -/
theorem scaledFlow_iteratedFDeriv_coordinate (n : ℕ) (t : ℝ) (x : Space)
    (d : Fin n → Space) (i : Fin 3) :
    iteratedFDeriv ℝ n (fun y => scaledFlow t y i) x d =
      (Real.pi⁻¹ * Real.pi ^ n) *
        iteratedFDeriv ℝ n (fun y => coverFlow t y i) (Real.pi • x) d := by
  let f : Space → ℝ := fun y => coverFlow t y i
  let L : Space →L[ℝ] Space := Real.pi • ContinuousLinearMap.id ℝ Space
  have hf : ContDiff ℝ n f :=
    (ContinuousLinearMap.proj i : Space →L[ℝ] ℝ).contDiff.comp
      (coverFlow_contDiff_spatial t n)
  have hcomp : ContDiff ℝ n (f ∘ L) := hf.comp L.contDiff
  change iteratedFDeriv ℝ n (fun y => Real.pi⁻¹ • (f ∘ L) y) x d = _
  rw [iteratedFDeriv_const_smul_apply' hcomp.contDiffAt,
    L.iteratedFDeriv_comp_right hf x le_rfl]
  change Real.pi⁻¹ * (iteratedFDeriv ℝ n f (Real.pi • x))
    (fun j => Real.pi • d j) = _
  rw [ContinuousMultilinearMap.map_smul_univ]
  simp [f, smul_eq_mul, mul_assoc]

/-- The actual scaled coordinate Hessian is π times the physical coordinate
Hessian at the corresponding physical point, with the same directions. -/
theorem scaledFlow_second_coordinate (t : ℝ) (x u v : Space) (i : Fin 3) :
    iteratedFDeriv ℝ 2 (fun y => scaledFlow t y i) x ![u, v] =
      Real.pi * iteratedFDeriv ℝ 2 (fun y => coverFlow t y i) (Real.pi • x) ![u, v] := by
  simpa [pow_succ, ← mul_assoc, Real.pi_ne_zero] using
    scaledFlow_iteratedFDeriv_coordinate 2 t x ![u, v] i

/-- The actual scaled coordinate third derivative is π² times the physical
coordinate third derivative. This does not introduce a time rescaling. -/
theorem scaledFlow_third_coordinate (t : ℝ) (x u v w : Space) (i : Fin 3) :
    iteratedFDeriv ℝ 3 (fun y => scaledFlow t y i) x ![u, v, w] =
      Real.pi ^ 2 *
        iteratedFDeriv ℝ 3 (fun y => coverFlow t y i) (Real.pi • x) ![u, v, w] := by
  simpa [pow_succ, ← mul_assoc, Real.pi_ne_zero] using
    scaledFlow_iteratedFDeriv_coordinate 3 t x ![u, v, w] i

/-- Direct binding to the existing actual physical Hessian API. -/
theorem scaledFlow_second_coordinate_eq_flowHessian
    (t : ℝ) (x u v : Space) (i : Fin 3) :
    iteratedFDeriv ℝ 2 (fun y => scaledFlow t y i) x ![u, v] =
      Real.pi * flowHessian t (Real.pi • x) u v i := by
  rw [scaledFlow_second_coordinate, flowHessian_coordinate]

end ABCFlow

