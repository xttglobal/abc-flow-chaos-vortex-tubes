/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnNeighborhood
import ABCFlow.EllipticMatrix
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

/-! Derivative conjugacy for the actual stored area-return neighborhood.

Differentiate areaReturn ∘ straightening = straightening ∘ returnMap at the
fixed core. The inverse straightening need not have a separately assumed
derivative: its topological inverse identity proves this local conjugacy.
The explicit straightening derivative is invertible on the positive flux box.
-/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Filter Set
open scoped Topology

namespace AnalyticAreaReturnNeighborhood

variable {c : Core} {m : Plane} {T : ℝ}

def rawDerivativeMatrix (N : AnalyticAreaReturnNeighborhood c m T) :
    Matrix (Fin 2) (Fin 2) ℝ :=
  LinearMap.toMatrix' (fderiv ℝ N.returnMap m).toLinearMap

def areaDerivativeMatrix (N : AnalyticAreaReturnNeighborhood c m T) :
    Matrix (Fin 2) (Fin 2) ℝ :=
  LinearMap.toMatrix'
    (fderiv ℝ N.areaReturn (straighten c (m 0) m)).toLinearMap

def straighteningDerivativeMatrix (N : AnalyticAreaReturnNeighborhood c m T) :
    Matrix (Fin 2) (Fin 2) ℝ :=
  LinearMap.toMatrix' (fderiv ℝ (straighten c (m 0)) m).toLinearMap

theorem eventually_conjugate (N : AnalyticAreaReturnNeighborhood c m T) :
    (fun u => N.areaReturn (straighten c (m 0) u)) =ᶠ[𝓝 m]
      (fun u => straighten c (m 0) (N.returnMap u)) := by
  filter_upwards [N.straightening.open_source.mem_nhds N.core_in_source] with u hu
  have hinv : N.straightening.symm (straighten c (m 0) u) = u := by
    rw [← N.straightening_eq]
    exact N.straightening.left_inv hu
  simp only [N.areaReturn_eq, conjugatedReturn, hinv]

theorem derivative_intertwining (N : AnalyticAreaReturnNeighborhood c m T)
    (hP : DifferentiableAt ℝ N.returnMap m) :
    (fderiv ℝ N.areaReturn (straighten c (m 0) m)).comp
        (fderiv ℝ (straighten c (m 0)) m) =
      (fderiv ℝ (straighten c (m 0)) m).comp (fderiv ℝ N.returnMap m) := by
  have hA := (N.regular _ N.core_in_domain).1.differentiableAt
  have hg := (straighten_analyticAt c (m 0) m).differentiableAt
  have hd := N.eventually_conjugate.fderiv_eq (𝕜 := ℝ)
  change fderiv ℝ ((N.areaReturn : Plane → Plane) ∘ straighten c (m 0)) m =
    fderiv ℝ (straighten c (m 0) ∘ N.returnMap) m at hd
  rw [fderiv_comp _ hA hg,
    fderiv_comp _ (straighten_analyticAt c (m 0) (N.returnMap m)).differentiableAt hP,
    N.return_at_core] at hd
  exact hd

theorem matrix_intertwining (N : AnalyticAreaReturnNeighborhood c m T)
    (hP : DifferentiableAt ℝ N.returnMap m) :
    N.areaDerivativeMatrix * N.straighteningDerivativeMatrix =
      N.straighteningDerivativeMatrix * N.rawDerivativeMatrix := by
  have h := congrArg (fun L : Plane →L[ℝ] Plane => LinearMap.toMatrix' L.toLinearMap)
    (N.derivative_intertwining hP)
  change LinearMap.toMatrix'
      ((fderiv ℝ N.areaReturn (straighten c (m 0) m)).toLinearMap.comp
        (fderiv ℝ (straighten c (m 0)) m).toLinearMap) =
    LinearMap.toMatrix'
      ((fderiv ℝ (straighten c (m 0)) m).toLinearMap.comp
        (fderiv ℝ N.returnMap m).toLinearMap) at h
  simpa only [LinearMap.toMatrix'_comp, areaDerivativeMatrix,
    straighteningDerivativeMatrix, rawDerivativeMatrix] using h

theorem straightening_det_ne_zero (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) : N.straighteningDerivativeMatrix.det ≠ 0 := by
  rw [straighteningDerivativeMatrix, LinearMap.det_toMatrix', straighten_det]
  exact (density_pos_on_fluxBox c hm).ne'

/-- Actual matrix similarity; the inverse is algebraic, not an extra inverse
regularity hypothesis on the stored partial homeomorphism. -/
theorem matrix_conjugacy (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : DifferentiableAt ℝ N.returnMap m) :
    N.areaDerivativeMatrix = N.straighteningDerivativeMatrix * N.rawDerivativeMatrix *
      N.straighteningDerivativeMatrix⁻¹ := by
  have hi : N.straighteningDerivativeMatrix * N.straighteningDerivativeMatrix⁻¹ = 1 :=
    Matrix.mul_nonsing_inv _ (isUnit_iff_ne_zero.mpr (N.straightening_det_ne_zero hm))
  calc
    N.areaDerivativeMatrix = N.areaDerivativeMatrix *
        (N.straighteningDerivativeMatrix * N.straighteningDerivativeMatrix⁻¹) := by rw [hi, mul_one]
    _ = (N.areaDerivativeMatrix * N.straighteningDerivativeMatrix) *
        N.straighteningDerivativeMatrix⁻¹ := (mul_assoc _ _ _).symm
    _ = _ := by rw [N.matrix_intertwining hP]

theorem area_trace_eq_raw (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : DifferentiableAt ℝ N.returnMap m) :
    N.areaDerivativeMatrix.trace = N.rawDerivativeMatrix.trace := by
  have hi : N.straighteningDerivativeMatrix⁻¹ * N.straighteningDerivativeMatrix = 1 :=
    Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr (N.straightening_det_ne_zero hm))
  rw [N.matrix_conjugacy hm hP, Matrix.trace_mul_cycle, hi, one_mul]

theorem area_det_eq_raw (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : DifferentiableAt ℝ N.returnMap m) :
    N.areaDerivativeMatrix.det = N.rawDerivativeMatrix.det := by
  have h := congrArg Matrix.det (N.matrix_intertwining hP)
  rw [Matrix.det_mul, Matrix.det_mul] at h
  apply mul_right_cancel₀ (N.straightening_det_ne_zero hm)
  exact h.trans (mul_comm _ _)

theorem area_charpoly_eq_raw (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : DifferentiableAt ℝ N.returnMap m) :
    N.areaDerivativeMatrix.charpoly = N.rawDerivativeMatrix.charpoly := by
  have hi : N.straighteningDerivativeMatrix⁻¹ * N.straighteningDerivativeMatrix = 1 :=
    Matrix.nonsing_inv_mul _ (isUnit_iff_ne_zero.mpr (N.straightening_det_ne_zero hm))
  rw [N.matrix_conjugacy hm hP, Matrix.charpoly_mul_comm, ← mul_assoc, hi, one_mul]

theorem area_hasEigenvalue_iff_raw (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : DifferentiableAt ℝ N.returnMap m) (z : ℂ) :
    Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z ↔
      Module.End.HasEigenvalue ((N.rawDerivativeMatrix.map Complex.ofReal).toLin') z := by
  have hp : (N.areaDerivativeMatrix.map Complex.ofReal).charpoly =
      (N.rawDerivativeMatrix.map Complex.ofReal).charpoly := by
    change (N.areaDerivativeMatrix.map Complex.ofRealHom).charpoly =
      (N.rawDerivativeMatrix.map Complex.ofRealHom).charpoly
    rw [Matrix.charpoly_map, Matrix.charpoly_map, N.area_charpoly_eq_raw hm hP]
  simp only [Module.End.hasEigenvalue_iff_isRoot_charpoly, Matrix.charpoly_toLin']
  rw [hp]

end AnalyticAreaReturnNeighborhood
end ABCFlow.KAM
