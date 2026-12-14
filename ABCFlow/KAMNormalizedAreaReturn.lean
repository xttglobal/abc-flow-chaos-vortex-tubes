/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.EllipticCoordinateMaps
import ABCFlow.KAMCanonicalAreaBounds

/-! The actual centered area-return germ in oriented complex coordinates.
All analyticity and derivatives are over R. Matrix entries explicitly use
output-row/input-column indexing. No Taylor or Birkhoff coefficient is assumed. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
open OrientedEllipticBasis
variable {c : Core} {m : Plane} {T : ℝ}

theorem areaMatrix_entry_canonical (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (i j : Fin 2) :
    N.areaDerivativeMatrix i j=N.canonicalLinear j i := by
  change (fderiv ℝ N.areaReturn (straighten c (m 0) m)) (fluxAxis j) i = _
  exact congrFun (N.area_linear_canonical hm hP j) i

theorem areaMatrix_mulVec (N : AnalyticAreaReturnNeighborhood c m T) (v : Plane) :
    N.areaDerivativeMatrix.mulVec v=fderiv ℝ N.areaReturn (straighten c (m 0) m) v :=
  LinearMap.toMatrix'_mulVec _ v

theorem areaMatrix_mem (n : ℕ) (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ recordedFixedBox c) (hA : AnalyticAt ℝ N.returnMap m)
    {P : CanonicalPacketBounds.Packet} (hP : P.Mem N) (i j : Fin 2) :
    N.areaDerivativeMatrix i j ∈ CanonicalPacketBounds.linearColumns n c P j i := by
  rw [N.areaMatrix_entry_canonical (recordedFixedBox_subset_fluxBox c hm) hA]
  exact CanonicalPacketBounds.linearColumns_mem n N hm hP j i

theorem centeredAreaReturn_analytic (N : AnalyticAreaReturnNeighborhood c m T) :
    AnalyticAt ℝ N.centeredAreaReturn 0 := by
  unfold centeredAreaReturn
  exact ((N.regular _ N.core_in_domain).1.fun_comp_of_eq
    (analyticAt_const.add analyticAt_id) (by simp)).sub analyticAt_const

def normalizedAreaReturn (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ) (w : ℂ) : ℂ :=
  coordinateCLM N.areaDerivativeMatrix z
    (N.centeredAreaReturn (inverseCoordinateCLM N.areaDerivativeMatrix z w))

theorem normalizedAreaReturn_zero (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ) :
    N.normalizedAreaReturn z 0=0 := by
  simp only [normalizedAreaReturn,map_zero,N.centeredAreaReturn_zero]

theorem normalizedAreaReturn_analytic (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ) :
    AnalyticAt ℝ (N.normalizedAreaReturn z) 0 := by
  have h := N.centeredAreaReturn_analytic.fun_comp_of_eq
    ((inverseCoordinateCLM N.areaDerivativeMatrix z).analyticAt 0) (map_zero _)
  exact ((coordinateCLM N.areaDerivativeMatrix z).analyticAt _).fun_comp h

theorem normalizedAreaReturn_iterated (N : AnalyticAreaReturnNeighborhood c m T) (z : ℂ)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (n : ℕ) (hn : n ≠ 0) (d : Fin n → ℂ) :
    iteratedFDeriv ℝ n (N.normalizedAreaReturn z) 0 d =
      coordinateCLM N.areaDerivativeMatrix z
        (iteratedFDeriv ℝ n (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
          (fun j => inverseCoordinateCLM N.areaDerivativeMatrix z (d j))) := by
  have h := normalized_iterated N.areaDerivativeMatrix z hσ N.centeredAreaReturn n 0 d
  simp only [map_zero] at h
  rw [N.centeredAreaReturn_iterated n hn] at h
  exact h

theorem normalizedAreaReturn_first (N : AnalyticAreaReturnNeighborhood c m T)
    (hd : N.areaDerivativeMatrix.det=1) (z : ℂ)
    (hz : Module.End.HasEigenvalue ((N.areaDerivativeMatrix.map Complex.ofReal).toLin') z)
    (hσ : 0<sigma N.areaDerivativeMatrix z) (w : ℂ) :
    fderiv ℝ (N.normalizedAreaReturn z) 0 w=z*w := by
  have h := N.normalizedAreaReturn_iterated z hσ 1 (by decide) ![w]
  simp only [iteratedFDeriv_one_apply] at h
  change fderiv ℝ (N.normalizedAreaReturn z) 0 w = coordinateCLM N.areaDerivativeMatrix z
    (fderiv ℝ N.areaReturn (straighten c (m 0) m)
      (inverseCoordinateCLM N.areaDerivativeMatrix z w)) at h
  rw [← N.areaMatrix_mulVec,coordinateCLM_apply,
    coordinate_intertwines N.areaDerivativeMatrix hd z hz,
    ← coordinateCLM_apply,coordinateCLM_inverse N.areaDerivativeMatrix z hσ] at h
  exact h

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

