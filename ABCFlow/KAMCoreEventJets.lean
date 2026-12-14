/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMReturnEventJet3
import ABCFlow.KAMCoreAreaSpectra

/-! Actual cubic event jets at both already certified cores. The same stored
time, raw return, area-return neighborhood and spectral data are retained. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAM
open Set ReturnEventJet

/-- Semantic identities for the supplied neighborhood. These are exact actual
derivatives, without numerical higher-jet intervals or Taylor factorials. -/
structure EventJetData {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) : Prop where
  speed_ne_zero : speed c T m ≠ 0
  first : ∀ u : Plane, fderiv ℝ N.time m u = time1 c T m u ∧
    fderiv ℝ N.returnMap m u = sectionCoordinates c
      (source1 c T m u + time1 c T m u • velocity c T m)
  second : ∀ u v : Plane, iteratedFDeriv ℝ 2 N.time m ![u,v] = time2 c T m u v ∧
    iteratedFDeriv ℝ 2 N.returnMap m ![u,v] = sectionCoordinates c
      (remainder2 c T m u v + time2 c T m u v • velocity c T m)
  third : ∀ w u v : Plane, iteratedFDeriv ℝ 3 N.time m ![w,u,v] = time3 c T m w u v ∧
    iteratedFDeriv ℝ 3 N.returnMap m ![w,u,v] = sectionCoordinates c
      (remainder3 c T m w u v + time3 c T m w u v • velocity c T m)

theorem eventJetData_of_neighborhood {c : Core} {m : Plane} {T : ℝ}
    (N : AnalyticAreaReturnNeighborhood c m T) (hm : m ∈ fluxBox c)
    (hclose : scaledFlow T (chart c m) = chart c m + scaledDeck (winding c))
    (hτ : AnalyticAt ℝ N.time m) (hP : AnalyticAt ℝ N.returnMap m) : EventJetData N := by
  have hs : speed c T m ≠ 0 := by
    simpa only [speed, velocity, endpoint, fixedTimeSource, hclose, scaledField_deck] using
      normal_field_ne_zero_on_fluxBox c hm
  refine ⟨hs, ?_, ?_, ?_⟩
  · intro u
    have h := first_identification c T N.time N.returnMap m u hτ hP N.time_at_core N.event_at_core hs
    refine ⟨h.1, ?_⟩
    simpa only [sectionCoordinates_sectionLinear] using congrArg (sectionCoordinates c) h.2
  · intro u v
    have h := second_identification c T N.time N.returnMap m u v hτ hP N.time_at_core N.event_at_core hs
    refine ⟨h.1, ?_⟩
    simpa only [sectionCoordinates_sectionLinear] using congrArg (sectionCoordinates c) h.2
  · intro w u v
    have h := third_identification c T N.time N.returnMap m w u v hτ hP N.time_at_core N.event_at_core hs
    refine ⟨h.1, ?_⟩
    simpa only [sectionCoordinates_sectionLinear] using congrArg (sectionCoordinates c) h.2

theorem core_i_area_spectral_event_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ KAMCoreIC0.periodBox, 0<T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .i m T,
        AreaSpectralData N KAMCoreIPrecise.traceBox KAMCoreIRotation.rotationBox ∧ EventJetData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS⟩ := KAMCoreIRotation.core_i_area_spectral_neighborhood_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,
    eventJetData_of_neighborhood N (recordedFixedBox_subset_fluxBox .i hm) hclose
      hS.time_analytic hS.return_analytic⟩

theorem core_ii_area_spectral_event_neighborhood_exists :
    ∃ m ∈ recordedFixedBox .ii,
    ∃ T ∈ Icc (1238586462630/100000000000 : ℝ) (1238586462637/100000000000),
      0<T ∧ scaledFlow T (chart .ii m) = chart .ii m + scaledDeck (winding .ii) ∧
      ∃ N : AnalyticAreaReturnNeighborhood .ii m T,
        AreaSpectralData N KAMCoreIIPrecise.traceBox KAMCoreIIRotation.rotationBox ∧ EventJetData N := by
  obtain ⟨m,hm,T,hT,hp,hclose,N,hS⟩ := KAMCoreIIRotation.core_ii_area_spectral_neighborhood_exists
  exact ⟨m,hm,T,hT,hp,hclose,N,hS,
    eventJetData_of_neighborhood N (recordedFixedBox_subset_fluxBox .ii hm) hclose
      hS.time_analytic hS.return_analytic⟩

end ABCFlow.KAM

