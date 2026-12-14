/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreSpectralGaps
import ABCFlow.KAMSolvedAreaJets

/-! Both certified cores retain the same stored analytic maps and acquire
actual solved area-return jets through order three. No numerical higher-jet
certificate, eigenbasis or nonzero normal-form coefficient is supplied. -/
set_option autoImplicit false
noncomputable section

namespace ABCFlow.KAM
open Set LocalJet

def AreaJetData {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop :=
  (∀ v, fderiv ℝ N.areaReturn (straighten c (m 0) m) v = N.areaLinearFromRaw v) ∧
  (∀ a b, second (N.areaReturn : Plane → Plane) (straighten c (m 0) m) a b =
    N.areaSecondFromRaw a b) ∧
  (∀ a b d, third (N.areaReturn : Plane → Plane) (straighten c (m 0) m) a b d =
    N.areaThirdFromRaw a b d)

theorem areaJetData_of_neighborhood {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hm : m ∈ fluxBox c)
    (hP : AnalyticAt ℝ N.returnMap m) : AreaJetData N :=
  ⟨N.area_first_from_raw hm hP, N.area_second_from_raw hm hP, N.area_third_from_raw hm hP⟩

theorem core_i_spectral_event_area_jet_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG⟩ := core_i_spectral_event_gap_neighborhood_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,
    areaJetData_of_neighborhood N (recordedFixedBox_subset_fluxBox .i hm) hS.return_analytic⟩

theorem core_ii_spectral_event_area_jet_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧
        EventJetData N ∧ SpectralGapData N ∧ AreaJetData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG⟩ := core_ii_spectral_event_gap_neighborhood_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,hJ,hG,
    areaJetData_of_neighborhood N (recordedFixedBox_subset_fluxBox .ii hm) hS.return_analytic⟩

end ABCFlow.KAM

