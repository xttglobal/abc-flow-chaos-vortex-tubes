/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMFluxTensorFormulas

/-! Exact reciprocal cancellations and fixed-anchor flux jets on the inverse
section basis. These identities are applied before interval evaluation. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open LocalJet

def densityReciprocal (c : Core) (m : Plane) : ℝ := 1 / density c m

theorem density_mul_reciprocal (c : Core) (m : Plane) (hm : m ∈ fluxBox c) :
    density c m * densityReciprocal c m = 1 := by
  simp [densityReciprocal, (density_pos_on_fluxBox c hm).ne']

theorem coreFluxInverse_basis (c : Core) (m : Plane) :
    coreFluxInverse c m (fluxAxis 0) = densityReciprocal c m • fluxAxis 0 ∧
    coreFluxInverse c m (fluxAxis 1) = fluxAxis 1 := by
  constructor <;> rw [coreFluxInverse_apply] <;> ext i <;> fin_cases i <;>
    simp [fluxAxis,densityReciprocal,smul_eq_mul]

theorem straighten_derivative_scaled (c : Core) (m : Plane) (hm : m ∈ fluxBox c)
    (k : ℕ) (v : Plane) :
    fderiv ℝ (straighten c (m 0)) m ((densityReciprocal c m)^(k+1) • v) =
      ![(densityReciprocal c m)^k * v 0,(densityReciprocal c m)^(k+1) * v 1] := by
  rw [straighten_core_fderiv]
  ext i
  fin_cases i
  · change density c m * ((densityReciprocal c m)^(k+1) * v 0) =
      (densityReciprocal c m)^k * v 0
    rw [pow_succ]
    have hr := density_mul_reciprocal c m hm
    linear_combination ((densityReciprocal c m)^k * v 0) * hr
  · rfl

theorem straighten_second_inverse_basis (c : Core) (m : Plane) :
    second (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 0)) =
      (densityA c m * (densityReciprocal c m)^2) • fluxAxis 0 ∧
    second (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 1)) =
      (densityB c m * densityReciprocal c m) • fluxAxis 0 ∧
    second (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 1))
      (coreFluxInverse c m (fluxAxis 1)) = 0 := by
  refine ⟨?_,?_,?_⟩ <;> rw [straighten_second_formula] <;>
    ext i <;> fin_cases i <;>
    simp [coreFluxInverse_apply,fluxAxis,densityReciprocal,smul_eq_mul,pow_two] <;> ring

theorem straighten_third_inverse_basis (c : Core) (m : Plane) :
    third (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 0)) (coreFluxInverse c m (fluxAxis 0)) =
      (densityAA c m * (densityReciprocal c m)^3) • fluxAxis 0 ∧
    third (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 0)) (coreFluxInverse c m (fluxAxis 1)) =
      (densityAB c m * (densityReciprocal c m)^2) • fluxAxis 0 ∧
    third (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 1)) (coreFluxInverse c m (fluxAxis 1)) =
      (densityBB c m * densityReciprocal c m) • fluxAxis 0 ∧
    third (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 1))
      (coreFluxInverse c m (fluxAxis 1)) (coreFluxInverse c m (fluxAxis 1)) = 0 := by
  refine ⟨?_,?_,?_,?_⟩ <;> rw [straighten_third_formula] <;>
    ext i <;> fin_cases i <;>
    simp [coreFluxInverse_apply,fluxAxis,densityReciprocal,smul_eq_mul,pow_succ] <;> ring

end ABCFlow.KAM

