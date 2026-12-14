/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMSolvedAreaJets

/-! Center the actual stored area-return map at its true fixed point.
All positive-order derivatives are preserved exactly, including the solved
raw-to-area jets. This is a translation, not an eigenbasis normalization. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM.AnalyticAreaReturnNeighborhood
open LocalJet

variable {c : Core} {m : Plane} {T : ℝ}

def centeredAreaReturn (N : AnalyticAreaReturnNeighborhood c m T) (v : Plane) : Plane :=
  N.areaReturn (straighten c (m 0) m + v) - straighten c (m 0) m

theorem centeredAreaReturn_zero (N : AnalyticAreaReturnNeighborhood c m T) :
    N.centeredAreaReturn 0 = 0 := by
  simp only [centeredAreaReturn, add_zero, N.fixed_point, sub_self]

theorem centeredAreaReturn_iterated (N : AnalyticAreaReturnNeighborhood c m T)
    (n : ℕ) (hn : n ≠ 0) (d : Fin n → Plane) :
    iteratedFDeriv ℝ n N.centeredAreaReturn 0 d =
      iteratedFDeriv ℝ n (N.areaReturn : Plane → Plane) (straighten c (m 0) m) d := by
  have hA : ContDiffAt ℝ n (N.areaReturn : Plane → Plane) (straighten c (m 0) m + 0) := by
    rw [add_zero]
    exact (N.regular _ N.core_in_domain).1.contDiffAt
  have hshift : ContDiffAt ℝ n
      (fun v : Plane => N.areaReturn (straighten c (m 0) m + v)) 0 :=
    hA.comp 0 (contDiffAt_const.add contDiffAt_id)
  change iteratedFDeriv ℝ n
    (fun v => N.areaReturn (straighten c (m 0) m + v) - straighten c (m 0) m) 0 d = _
  rw [fun_iteratedFDeriv_sub_apply hshift contDiffAt_const,
    iteratedFDeriv_const_of_ne hn, Pi.zero_apply, sub_zero,
    iteratedFDeriv_comp_add_left, add_zero]

theorem centeredAreaReturn_first (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (v : Plane) :
    fderiv ℝ N.centeredAreaReturn 0 v = N.areaLinearFromRaw v := by
  have h := N.centeredAreaReturn_iterated 1 (by decide) ![v]
  simp only [iteratedFDeriv_one_apply] at h
  exact h.trans (N.area_first_from_raw hm hP v)

theorem centeredAreaReturn_second (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (u v : Plane) :
    second N.centeredAreaReturn 0 u v = N.areaSecondFromRaw u v := by
  rw [second_eq_iterated, N.centeredAreaReturn_iterated 2 (by decide), ← second_eq_iterated]
  exact N.area_second_from_raw hm hP u v

theorem centeredAreaReturn_third (N : AnalyticAreaReturnNeighborhood c m T)
    (hm : m ∈ fluxBox c) (hP : AnalyticAt ℝ N.returnMap m) (w u v : Plane) :
    third N.centeredAreaReturn 0 w u v = N.areaThirdFromRaw w u v := by
  rw [third_eq_iterated, N.centeredAreaReturn_iterated 3 (by decide), ← third_eq_iterated]
  exact N.area_third_from_raw hm hP w u v

end ABCFlow.KAM.AnalyticAreaReturnNeighborhood

