/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIIExistence
import ABCFlow.KAMCoreIPhysicalOrbit

/-! Least physical period and all-time drift for the proved second core.
This reuses unit winding in coordinate two and requires no new integration. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIIC0
open Set Filter KAM
open scoped Topology

theorem core_ii_physical_orbit_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      IsLeast {t : ℝ | 0 < t ∧ torusFlow t (project (Real.pi • chart .ii m)) =
        project (Real.pi • chart .ii m)} T ∧
      coverFlow T (Real.pi • chart .ii m) = Real.pi • chart .ii m + deck (winding .ii) ∧
      (∀ U : ℝ, U ≠ 0 → coverFlow U (Real.pi • chart .ii m) ≠ Real.pi • chart .ii m) ∧
      (∀ j : Fin 3, Tendsto
        (fun t : ℝ => (coverFlow t (Real.pi • chart .ii m) j - (Real.pi • chart .ii m) j)/t)
        atTop (𝓝 (deck (winding .ii) j / T))) ∧
      Nonempty (AnalyticAreaReturnNeighborhood .ii m T) := by
  obtain ⟨m,hm,T,hbox,hp,hc⟩ := core_ii_exists
  have hphysical : coverFlow T (Real.pi • chart .ii m) =
      Real.pi • chart .ii m + deck (winding .ii) := by
    rw [← pi_smul_scaledFlow, hc, smul_add, pi_smul_scaledDeck]
  have hn := torus_nonstationary_of_unit_deck hp hphysical 2 (by simp [winding])
  have hk : winding .ii ≠ 0 := by
    intro h
    have h2 := congrFun h 2
    norm_num [winding, Matrix.cons_val_two] at h2
  exact ⟨m,hm,T,hbox,
    CoverDrift.least_period_of_unit_deck_coordinate hp hphysical hn 2 (by simp [winding]),
    hphysical, fun U hU => CoverDrift.no_cover_period hp.ne' hphysical hk hU,
    fun j => CoverDrift.average_velocity hp.ne' hphysical j,
    exists_analytic_area_return_neighborhood .ii m T (recordedFixedBox_subset_fluxBox .ii hm) hp hc⟩

end ABCFlow.KAMCoreIIC0
