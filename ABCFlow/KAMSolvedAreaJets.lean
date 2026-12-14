/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreFluxInverse
import ABCFlow.KAMHigherReturnConjugacy

/-!
Actual stored area-return derivatives solved from raw-return derivatives and
fixed-anchor flux-straightening tensors. No inverse-map derivatives are used.
Every candidate is defined solely from raw jets, straightening and its explicit
inverse linear map at the core; actual area derivatives are conclusions.
-/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
open LocalJet

variable {c : Core} {m : Plane} {T : ℝ}

def areaLinearFromRaw (N : AnalyticAreaReturnNeighborhood c m T) (v : Plane) : Plane :=
  fderiv ℝ (straighten c (m 0)) m (fderiv ℝ N.returnMap m (coreFluxInverse c m v))

def areaSecondFromRaw (N : AnalyticAreaReturnNeighborhood c m T) (a b : Plane) : Plane :=
  let S := straighten c (m 0)
  let U := coreFluxInverse c m
  let A := fderiv ℝ N.returnMap m
  second S m (A (U a)) (A (U b)) + fderiv ℝ S m (second N.returnMap m (U a) (U b)) -
    N.areaLinearFromRaw (second S m (U a) (U b))

def areaThirdFromRaw (N : AnalyticAreaReturnNeighborhood c m T) (a b d : Plane) : Plane :=
  let S := straighten c (m 0)
  let U := coreFluxInverse c m
  let A := fderiv ℝ N.returnMap m
  third S m (A (U a)) (A (U b)) (A (U d)) +
    second S m (second N.returnMap m (U a) (U b)) (A (U d)) +
    second S m (A (U b)) (second N.returnMap m (U a) (U d)) +
    second S m (A (U a)) (second N.returnMap m (U b) (U d)) +
    fderiv ℝ S m (third N.returnMap m (U a) (U b) (U d)) -
    N.areaSecondFromRaw (second S m (U a) (U b)) d -
    N.areaSecondFromRaw b (second S m (U a) (U d)) -
    N.areaSecondFromRaw a (second S m (U b) (U d)) -
    N.areaLinearFromRaw (third S m (U a) (U b) (U d))

theorem area_first_from_raw (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (v : Plane) :
    fderiv ℝ N.areaReturn (straighten c (m 0) m) v = N.areaLinearFromRaw v := by
  have h := congrArg (fun L : Plane →L[ℝ] Plane => L (coreFluxInverse c m v))
    (N.derivative_intertwining hP.differentiableAt)
  change fderiv ℝ N.areaReturn (straighten c (m 0) m)
    (fderiv ℝ (straighten c (m 0)) m (coreFluxInverse c m v)) = N.areaLinearFromRaw v at h
  rw [straighten_core_right_inverse c m hm v] at h
  exact h

theorem area_second_from_raw (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (a b : Plane) :
    second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) a b =
      N.areaSecondFromRaw a b := by
  have h := N.second_intertwining hP (coreFluxInverse c m a) (coreFluxInverse c m b)
  dsimp only at h
  rw [straighten_core_right_inverse c m hm a, straighten_core_right_inverse c m hm b,
    N.area_first_from_raw hm hP] at h
  exact eq_sub_of_add_eq h

theorem area_third_from_raw (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (a b d : Plane) :
    third (N.areaReturn : Plane → Plane) (straighten c (m 0) m) a b d =
      N.areaThirdFromRaw a b d := by
  have h := N.third_intertwining hP (coreFluxInverse c m a)
    (coreFluxInverse c m b) (coreFluxInverse c m d)
  dsimp only at h
  rw [straighten_core_right_inverse c m hm a, straighten_core_right_inverse c m hm b,
    straighten_core_right_inverse c m hm d,
    N.area_second_from_raw hm hP, N.area_second_from_raw hm hP,
    N.area_second_from_raw hm hP, N.area_first_from_raw hm hP] at h
  dsimp only [areaThirdFromRaw]
  apply eq_sub_iff_add_eq.mpr
  apply eq_sub_iff_add_eq.mpr
  apply eq_sub_iff_add_eq.mpr
  apply eq_sub_iff_add_eq.mpr
  convert h using 1 <;> abel

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

