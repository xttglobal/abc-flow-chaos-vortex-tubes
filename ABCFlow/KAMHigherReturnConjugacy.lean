/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnDerivativeConjugacy
import ABCFlow.LocalJetComposition

/-! Higher derivatives of the exact stored area-coordinate conjugacy.
The actual raw/area maps and existing flux straightening are preserved. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
open Filter
open scoped Topology
open LocalJet

variable {c : Core} {m : Plane} {T : ℝ}

theorem second_intertwining (N : AnalyticAreaReturnNeighborhood c m T)
    (hP : AnalyticAt ℝ N.returnMap m) (u v : Plane) :
    let S := straighten c (m 0)
    let z := S m
    second (N.areaReturn : Plane → Plane) z (fderiv ℝ S m u) (fderiv ℝ S m v) +
      fderiv ℝ N.areaReturn z (second S m u v) =
    second S m (fderiv ℝ N.returnMap m u) (fderiv ℝ N.returnMap m v) +
      fderiv ℝ S m (second N.returnMap m u v) := by
  dsimp only
  have h := (N.eventually_conjugate.iteratedFDeriv ℝ 2).eq_of_nhds
  change iteratedFDeriv ℝ 2 ((N.areaReturn : Plane → Plane) ∘ straighten c (m 0)) m =
    iteratedFDeriv ℝ 2 (straighten c (m 0) ∘ N.returnMap) m at h
  have hv := congrArg (fun L => L ![u,v]) h
  simp only [← second_eq_iterated] at hv
  rw [second_comp (N.regular _ N.core_in_domain).1.contDiffAt
    (straighten_analyticAt c (m 0) m).contDiffAt,
    second_comp (straighten_analyticAt c (m 0) (N.returnMap m)).contDiffAt hP.contDiffAt,
    N.return_at_core] at hv
  exact hv

theorem third_intertwining (N : AnalyticAreaReturnNeighborhood c m T)
    (hP : AnalyticAt ℝ N.returnMap m) (w u v : Plane) :
    let S := straighten c (m 0)
    let z := S m
    third (N.areaReturn : Plane → Plane) z
        (fderiv ℝ S m w) (fderiv ℝ S m u) (fderiv ℝ S m v) +
      second (N.areaReturn : Plane → Plane) z (second S m w u) (fderiv ℝ S m v) +
      second (N.areaReturn : Plane → Plane) z (fderiv ℝ S m u) (second S m w v) +
      second (N.areaReturn : Plane → Plane) z (fderiv ℝ S m w) (second S m u v) +
      fderiv ℝ N.areaReturn z (third S m w u v) =
    third S m (fderiv ℝ N.returnMap m w) (fderiv ℝ N.returnMap m u) (fderiv ℝ N.returnMap m v) +
      second S m (second N.returnMap m w u) (fderiv ℝ N.returnMap m v) +
      second S m (fderiv ℝ N.returnMap m u) (second N.returnMap m w v) +
      second S m (fderiv ℝ N.returnMap m w) (second N.returnMap m u v) +
      fderiv ℝ S m (third N.returnMap m w u v) := by
  dsimp only
  have h := (N.eventually_conjugate.iteratedFDeriv ℝ 3).eq_of_nhds
  change iteratedFDeriv ℝ 3 ((N.areaReturn : Plane → Plane) ∘ straighten c (m 0)) m =
    iteratedFDeriv ℝ 3 (straighten c (m 0) ∘ N.returnMap) m at h
  have hv := congrArg (fun L => L ![w,u,v]) h
  simp only [← third_eq_iterated] at hv
  rw [third_comp (N.regular _ N.core_in_domain).1.contDiffAt
    (straighten_analyticAt c (m 0) m).contDiffAt,
    third_comp (straighten_analyticAt c (m 0) (N.returnMap m)).contDiffAt hP.contDiffAt,
    N.return_at_core] at hv
  exact hv

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

