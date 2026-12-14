/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreSpectralGaps

/-! The two original printed nonresonance bounds, for every multiplier of
the actual area-normalized return derivative and all four required powers. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.LiteralSpectralGaps
open EllipticSpectralGaps

theorem core_i_gate : Valid KAMCoreIPrecise.traceBox (fun _ => (3749/10000 : ℚ)^2) := by
  decide +kernel
theorem core_ii_gate : Valid KAMCoreIIPrecise.traceBox (fun _ => (9377/10000 : ℚ)^2) := by
  decide +kernel

theorem norm_of_squared {r : ℚ} (hr : 0 ≤ r) {z : ℂ}
    (h : ((r^2 : ℚ) : ℝ) ≤ ‖z‖^2) : (r : ℝ) ≤ ‖z‖ := by
  have hr' : (0 : ℝ) ≤ r := Rat.cast_nonneg.mpr hr
  rw [Rat.cast_pow] at h
  nlinarith [norm_nonneg z]

theorem core_i {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .i m T)
    (hS : AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox)
    (z : ℂ) (hz : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (n : Fin 4) : (0.3749 : ℝ) ≤ ‖z^(n.val+1)-1‖ := by
  have h := norm_of_squared (by norm_num : (0 : ℚ) ≤ 3749/10000)
    (core_i_gate.matrix_gap_lower N.areaDerivativeMatrix hS.area_det hS.trace_mem z hz n)
  convert h using 1 <;> norm_num [norm_sub_rev]

theorem core_ii {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood .ii m T)
    (hS : AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox)
    (z : ℂ) (hz : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (n : Fin 4) : (0.9377 : ℝ) ≤ ‖z^(n.val+1)-1‖ := by
  have h := norm_of_squared (by norm_num : (0 : ℚ) ≤ 9377/10000)
    (core_ii_gate.matrix_gap_lower N.areaDerivativeMatrix hS.area_det hS.trace_mem z hz n)
  convert h using 1 <;> norm_num [norm_sub_rev]

end ABCFlow.KAM.LiteralSpectralGaps
