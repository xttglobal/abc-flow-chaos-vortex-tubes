/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMStraightening
import ABCFlow.KAMFluxBounds

/-!
Exact derivative and inverse linear map for the stored flux straightening at
its true lower-endpoint core. The lower endpoint is held fixed while taking
derivatives; the diagonal identity is asserted only at this core.
-/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM

theorem integralPrimitive_core_fderiv (c : Core) (m v : Plane) :
    fderiv ℝ (integralPrimitive c (m 0)) m v = density c m * v 0 := by
  have hm : (![m 0,m 1] : Plane) = m := by ext i; fin_cases i <;> rfl
  have hd := (integralPrimitive_analyticAt c (m 0) ![m 0,m 1]).differentiableAt
  have hzero : fderiv ℝ (integralPrimitive c (m 0)) m (Pi.single 0 1) = density c m := by
    simpa only [hm] using TriangularStraightening.first_partial
      hd (integralPrimitive_hasDerivAt c (m 0) (m 0) (m 1))
  have hp : HasDerivAt (fun s : ℝ => (![m 0,s] : Plane)) (Pi.single 1 1) (m 1) := by
    apply hasDerivAt_pi.mpr
    intro i
    fin_cases i
    · simpa using! hasDerivAt_const (m 1) (m 0)
    · simpa using! hasDerivAt_id (m 1)
  have hconst : HasDerivAt (fun s : ℝ => integralPrimitive c (m 0) ![m 0,s]) 0 (m 1) := by
    simpa only [integralPrimitive, Matrix.cons_val_zero, Matrix.cons_val_one, sub_self]
      using hasDerivAt_const (m 1) (0 : ℝ)
  have hone : fderiv ℝ (integralPrimitive c (m 0)) m (Pi.single 1 1) = 0 := by
    have hf : HasFDerivAt (integralPrimitive c (m 0))
        (fderiv ℝ (integralPrimitive c (m 0)) ![m 0,m 1]) ![m 0,m 1] := hd.hasFDerivAt
    have hc := hf.comp_hasDerivAt (m 1) hp
    change HasDerivAt (fun s => integralPrimitive c (m 0) ![m 0,s])
      (fderiv ℝ (integralPrimitive c (m 0)) ![m 0,m 1] (Pi.single 1 1)) (m 1) at hc
    simpa only [hm] using hc.unique hconst
  have hv : v = v 0 • Pi.single 0 1 + v 1 • Pi.single 1 1 := by
    ext i
    fin_cases i <;> simp
  calc
    _ = fderiv ℝ (integralPrimitive c (m 0)) m
        (v 0 • Pi.single 0 1 + v 1 • Pi.single 1 1) := congrArg _ hv
    _ = _ := by rw [map_add, map_smul, map_smul, hzero, hone]; simp [smul_eq_mul, mul_comm]

theorem straighten_core_fderiv (c : Core) (m v : Plane) :
    fderiv ℝ (straighten c (m 0)) m v = ![density c m * v 0, v 1] := by
  have hd := TriangularStraightening.hasFDerivAt
    (integralPrimitive_analyticAt c (m 0) m).differentiableAt.hasFDerivAt
  change fderiv ℝ (TriangularStraightening.map (integralPrimitive c (m 0))) m v = _
  rw [hd.fderiv]
  ext i
  fin_cases i
  · exact integralPrimitive_core_fderiv c m v
  · rfl

def coreFluxInverse (c : Core) (m : Plane) : Plane →L[ℝ] Plane :=
  ContinuousLinearMap.pi ![(density c m)⁻¹ • ContinuousLinearMap.proj 0,
    ContinuousLinearMap.proj 1]

theorem coreFluxInverse_apply (c : Core) (m v : Plane) :
    coreFluxInverse c m v = ![v 0 / density c m, v 1] := by
  ext i
  fin_cases i <;> simp [coreFluxInverse, div_eq_mul_inv, mul_comm]

theorem straighten_core_right_inverse (c : Core) (m : Plane) (hm : m ∈ fluxBox c)
    (v : Plane) : fderiv ℝ (straighten c (m 0)) m (coreFluxInverse c m v) = v := by
  have hρ := (density_pos_on_fluxBox c hm).ne'
  rw [straighten_core_fderiv, coreFluxInverse_apply]
  ext i
  fin_cases i
  · change density c m * (v 0 / density c m) = v 0
    field_simp
  · rfl

theorem straighten_core_left_inverse (c : Core) (m : Plane) (hm : m ∈ fluxBox c)
    (v : Plane) : coreFluxInverse c m (fderiv ℝ (straighten c (m 0)) m v) = v := by
  have hρ := (density_pos_on_fluxBox c hm).ne'
  rw [coreFluxInverse_apply, straighten_core_fderiv]
  ext i
  fin_cases i <;> simp [hρ]

end ABCFlow.KAM

