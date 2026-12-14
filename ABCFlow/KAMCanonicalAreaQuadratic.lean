/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCanonicalFluxJets
import ABCFlow.KAMCenteredAreaJets

/-! Canonical actual area matrix and three Hessian entries. Reciprocal
cancellations precede interval arithmetic. Every raw entry belongs to the
same stored return map; all values are derivatives, not Taylor coefficients. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open LocalJet

def canonicalPair : Fin 3 → Fin 2 × Fin 2 := ![(0,0),(0,1),(1,1)]

namespace AnalyticAreaReturnNeighborhood
variable {c : Core} {m : Plane} {T : ℝ}

def rawColumn (N : AnalyticAreaReturnNeighborhood c m T) (j : Fin 2) : Plane :=
  fderiv ℝ N.returnMap m (fluxAxis j)
def rawHessian (N : AnalyticAreaReturnNeighborhood c m T) (j : Fin 3) : Plane :=
  second N.returnMap m (fluxAxis (canonicalPair j).1) (fluxAxis (canonicalPair j).2)
def inverseRawColumn (N : AnalyticAreaReturnNeighborhood c m T) : Fin 2 → Plane :=
  ![densityReciprocal c m • N.rawColumn 0,N.rawColumn 1]
def inverseRawHessian (N : AnalyticAreaReturnNeighborhood c m T) : Fin 3 → Plane :=
  ![(densityReciprocal c m)^2 • N.rawHessian 0,
    densityReciprocal c m • N.rawHessian 1,N.rawHessian 2]
def fluxTransformedHessian (N : AnalyticAreaReturnNeighborhood c m T) : Fin 3 → Plane :=
  let r := densityReciprocal c m
  ![![r*(N.rawHessian 0) 0,r^2*(N.rawHessian 0) 1],
    ![(N.rawHessian 1) 0,r*(N.rawHessian 1) 1],
    ![density c m*(N.rawHessian 2) 0,(N.rawHessian 2) 1]]
def canonicalLinear (N : AnalyticAreaReturnNeighborhood c m T) : Fin 2 → Plane :=
  ![![(N.rawColumn 0) 0,densityReciprocal c m*(N.rawColumn 0) 1],
    ![density c m*(N.rawColumn 1) 0,(N.rawColumn 1) 1]]
def canonicalHessian (N : AnalyticAreaReturnNeighborhood c m T) : Fin 3 → Plane :=
  let E := second (straighten c (m 0)) m
  let V := N.inverseRawColumn
  let L := N.canonicalLinear 0
  ![E (V 0) (V 0) + N.fluxTransformedHessian 0 -
      (densityA c m*(densityReciprocal c m)^2) • L,
    E (V 0) (V 1) + N.fluxTransformedHessian 1 -
      (densityB c m*densityReciprocal c m) • L,
    E (V 1) (V 1) + N.fluxTransformedHessian 2]

theorem raw_inverse_column (N : AnalyticAreaReturnNeighborhood c m T) (j : Fin 2) :
    fderiv ℝ N.returnMap m (coreFluxInverse c m (fluxAxis j)) = N.inverseRawColumn j := by
  obtain ⟨h0,h1⟩ := coreFluxInverse_basis c m
  fin_cases j
  · change fderiv ℝ N.returnMap m (coreFluxInverse c m (fluxAxis 0)) =
      densityReciprocal c m • N.rawColumn 0
    rw [h0,map_smul]; rfl
  · change fderiv ℝ N.returnMap m (coreFluxInverse c m (fluxAxis 1)) = N.rawColumn 1
    rw [h1]; rfl

theorem raw_inverse_hessian (N : AnalyticAreaReturnNeighborhood c m T) (j : Fin 3) :
    second N.returnMap m (coreFluxInverse c m (fluxAxis (canonicalPair j).1))
      (coreFluxInverse c m (fluxAxis (canonicalPair j).2)) = N.inverseRawHessian j := by
  obtain ⟨h0,h1⟩ := coreFluxInverse_basis c m
  fin_cases j
  · change second N.returnMap m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 0)) = (densityReciprocal c m)^2 • N.rawHessian 0
    rw [h0]
    simp only [second,map_smul,smul_apply,smul_smul,pow_two,rawHessian,canonicalPair]
    rfl
  · change second N.returnMap m (coreFluxInverse c m (fluxAxis 0))
      (coreFluxInverse c m (fluxAxis 1)) = densityReciprocal c m • N.rawHessian 1
    rw [h0,h1]
    simp only [second,map_smul,smul_apply,rawHessian,canonicalPair]
    rfl
  · change second N.returnMap m (coreFluxInverse c m (fluxAxis 1))
      (coreFluxInverse c m (fluxAxis 1)) = N.rawHessian 2
    rw [h1]; rfl

theorem flux_transformed_hessian (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (j : Fin 3) :
    fderiv ℝ (straighten c (m 0)) m (N.inverseRawHessian j) = N.fluxTransformedHessian j := by
  fin_cases j
  · change fderiv ℝ (straighten c (m 0)) m ((densityReciprocal c m)^2 • N.rawHessian 0) =
      ![densityReciprocal c m*(N.rawHessian 0) 0,(densityReciprocal c m)^2*(N.rawHessian 0) 1]
    simpa using straighten_derivative_scaled c m hm 1 (N.rawHessian 0)
  · change fderiv ℝ (straighten c (m 0)) m (densityReciprocal c m • N.rawHessian 1) =
      ![(N.rawHessian 1) 0,densityReciprocal c m*(N.rawHessian 1) 1]
    simpa using straighten_derivative_scaled c m hm 0 (N.rawHessian 1)
  · exact straighten_core_fderiv c m (N.rawHessian 2)

theorem area_linear_canonical (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (j : Fin 2) :
    fderiv ℝ N.areaReturn (straighten c (m 0) m) (fluxAxis j) = N.canonicalLinear j := by
  rw [N.area_first_from_raw hm hP,areaLinearFromRaw,N.raw_inverse_column]
  fin_cases j
  · change fderiv ℝ (straighten c (m 0)) m (densityReciprocal c m • N.rawColumn 0) =
      ![(N.rawColumn 0) 0,densityReciprocal c m*(N.rawColumn 0) 1]
    simpa using straighten_derivative_scaled c m hm 0 (N.rawColumn 0)
  · exact straighten_core_fderiv c m (N.rawColumn 1)

theorem area_hessian_canonical (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (j : Fin 3) :
    second (N.areaReturn : Plane → Plane) (straighten c (m 0) m)
      (fluxAxis (canonicalPair j).1) (fluxAxis (canonicalPair j).2) = N.canonicalHessian j := by
  have h := N.second_intertwining hP
    (coreFluxInverse c m (fluxAxis (canonicalPair j).1))
    (coreFluxInverse c m (fluxAxis (canonicalPair j).2))
  dsimp only at h
  rw [straighten_core_right_inverse c m hm,straighten_core_right_inverse c m hm,
    N.raw_inverse_column,N.raw_inverse_column,N.raw_inverse_hessian,N.flux_transformed_hessian hm] at h
  obtain ⟨h00,h01,h11⟩ := straighten_second_inverse_basis c m
  fin_cases j
  · change second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) (fluxAxis 0) (fluxAxis 0) +
        fderiv ℝ N.areaReturn (straighten c (m 0) m)
          (second (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 0))
            (coreFluxInverse c m (fluxAxis 0))) = _ at h
    rw [h00,map_smul,N.area_linear_canonical hm hP] at h
    exact eq_sub_of_add_eq h
  · change second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) (fluxAxis 0) (fluxAxis 1) +
        fderiv ℝ N.areaReturn (straighten c (m 0) m)
          (second (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 0))
            (coreFluxInverse c m (fluxAxis 1))) = _ at h
    rw [h01,map_smul,N.area_linear_canonical hm hP] at h
    exact eq_sub_of_add_eq h
  · change second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) (fluxAxis 1) (fluxAxis 1) +
        fderiv ℝ N.areaReturn (straighten c (m 0) m)
          (second (straighten c (m 0)) m (coreFluxInverse c m (fluxAxis 1))
            (coreFluxInverse c m (fluxAxis 1))) = _ at h
    rw [h11,map_zero,add_zero] at h
    exact h

end AnalyticAreaReturnNeighborhood
end ABCFlow.KAM

