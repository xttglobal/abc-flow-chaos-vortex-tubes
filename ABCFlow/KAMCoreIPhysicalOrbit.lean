/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIExistence
import ABCFlow.CoverDrift

/-! The proved core-i closing time is its least torus period, and its lift
has the asserted nonzero physical drift. No new integration is required. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow
open Set Filter
open scoped Topology

theorem torus_nonstationary_of_unit_deck {x : Space} {T : ℝ} {k : Fin 3 → ℤ}
    (hT : 0 < T) (hclose : coverFlow T x = x + deck k)
    (i : Fin 3) (hunit : k i = 1) : ∃ t, torusFlow t (project x) ≠ project x := by
  have hc : Continuous (fun t => coverFlow t x i) :=
    (continuous_apply i).comp (coverFlow.cont'.comp (continuous_id.prodMk continuous_const))
  have hend : coverFlow T x i = x i + 2*Real.pi := by
    rw [hclose]
    simp [deck, hunit]
  have htarget : x i + Real.pi ∈ Icc (coverFlow 0 x i) (coverFlow T x i) := by
    rw [Flow.map_zero, id_eq, hend]
    constructor <;> linarith [Real.pi_pos]
  obtain ⟨t, _, he⟩ := intermediate_value_Icc hT.le hc.continuousOn htarget
  refine ⟨t, ?_⟩
  intro hfix
  have hproj : project x = project (coverFlow t x) := by
    rw [← torusFlow_project, hfix]
  obtain ⟨l, hl⟩ := (project_eq_iff x (coverFlow t x)).mp hproj
  have hcoord := congrFun hl i
  change coverFlow t x i = x i + (l i : ℝ)*(2*Real.pi) at hcoord
  change coverFlow t x i = x i + Real.pi at he
  have heq : (l i : ℝ)*2 = 1 := by
    apply mul_right_cancel₀ Real.pi_ne_zero
    nlinarith only [hcoord, he]
  have hpos : (0 : ℤ) < l i := by exact_mod_cast (show (0 : ℝ) < (l i : ℝ) by linarith)
  have hlt : l i < (1 : ℤ) := by exact_mod_cast (show (l i : ℝ) < (1 : ℝ) by linarith)
  omega

namespace KAMCoreIC0
open KAM

theorem core_i_physical_orbit_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ periodBox,
      IsLeast {t : ℝ | 0 < t ∧ torusFlow t (project (Real.pi • chart .i m)) =
        project (Real.pi • chart .i m)} T ∧
      coverFlow T (Real.pi • chart .i m) = Real.pi • chart .i m + deck (winding .i) ∧
      (∀ U : ℝ, U ≠ 0 → coverFlow U (Real.pi • chart .i m) ≠ Real.pi • chart .i m) ∧
      (∀ j : Fin 3, Tendsto
        (fun t : ℝ => (coverFlow t (Real.pi • chart .i m) j - (Real.pi • chart .i m) j)/t)
        atTop (𝓝 (deck (winding .i) j / T))) ∧
      Nonempty (AnalyticAreaReturnNeighborhood .i m T) := by
  obtain ⟨m, hm, T, hbox, hp, hc⟩ := core_i_exists
  have hphysical : coverFlow T (Real.pi • chart .i m) =
      Real.pi • chart .i m + deck (winding .i) := by
    rw [← pi_smul_scaledFlow, hc, smul_add, pi_smul_scaledDeck]
  have hn := torus_nonstationary_of_unit_deck hp hphysical 0 (by simp [winding])
  have hk : winding .i ≠ 0 := by
    intro h
    have h0 := congrFun h 0
    norm_num [winding] at h0
  exact ⟨m, hm, T, hbox,
    CoverDrift.least_period_of_unit_deck_coordinate hp hphysical hn 0 (by simp [winding]),
    hphysical, fun U hU => CoverDrift.no_cover_period hp.ne' hphysical hk hU,
    fun j => CoverDrift.average_velocity hp.ne' hphysical j,
    exists_analytic_area_return_neighborhood .i m T (recordedFixedBox_subset_fluxBox .i hm) hp hc⟩

end KAMCoreIC0
end ABCFlow
