/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HistoricalHeightData

/-! The two literal historical height margins on every original box-labelled
closed physical-time interval, with the original rectangle coordinates. -/
set_option autoImplicit false
namespace ABCFlow.HistoricalHeightMargins
open Set HistoricalCrossingSpeed HistoricalHeightData

theorem poststart_height (e : Fin 9) (b : Fin 2) {u : Plane}
    (hu : u ∈ HistoricalCrossingDomains.sourceBox b) {t : ℝ}
    (ht : t ∈ HistoricalCrossingDomains.poststart e b) :
    (14076005680455416:ℝ)/1000000000000000000 ≤
      coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) 2-Real.pi := by
  by_cases he : t ≤ 1/8
  · have hh := HistoricalDepartureData.early_height e b hu ⟨ht.1,he⟩
    linarith
  obtain ⟨q,hq,hcell⟩ := HistoricalTraceHeight.half_covered b hu
  have hf := finite e b q hq
  have hlow : (HistoricalHeightData.lower:ℝ) ≤
      coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) 2 := by
    by_cases hm : t ≤ ((event e).left:ℝ)
    · exact middle_lower e q hcell ⟨not_le.mp he,hm⟩
    · exact HistoricalWindowHeight.late_height e b _ hf.1 hf.2.1 hu.1
        ⟨(not_le.mp hm).le,ht.2⟩
  have hpi := TrigInterval.pi_mem.2
  dsimp [HistoricalHeightData.lower] at hlow
  push_cast at hlow
  linarith

theorem prewindow_height (e : Fin 9) (b : Fin 2) {u : Plane}
    (hu : u ∈ HistoricalCrossingDomains.sourceBox b) {t : ℝ}
    (ht : t ∈ HistoricalCrossingDomains.prewindow e b) :
    (29245901127303852:ℝ)/10000000000000000000 ≤
      3*Real.pi-coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) 2 := by
  obtain ⟨q,hq,hcell⟩ := HistoricalTraceHeight.half_covered b hu
  have hf := finite e b q hq
  have htop : coverFlow t ((Geometry.rectangles (Geometry.source e)).chart u) 2 ≤
      (HistoricalHeightData.upper:ℝ) := by
    by_cases hp : t ≤ (prefixTime e q:ℝ)
    · exact prefix_upper e q hcell ⟨by simpa only [hf.2.2.1,Rat.cast_zero] using ht.1,hp⟩
    · have hh := HistoricalWindowHeight.before_cut_height e b (nearTrig e)
        (prefixTime e q) (endpointUpper e q) (near_valid e).1 (near_valid e).2
        hf.2.2.2.1 hf.2.2.2.2.1 hf.2.2.2.2.2.1 hf.2.2.2.2.2.2.1 hu.1
        (endpoint_upper e q hcell) ⟨(not_le.mp hp).le,ht.2⟩
      have hg : ((endpointUpper e q-
          (EventWindowTimeExtension.speedBox (event e) (extension e b)).lo*
          ((event e).left-(HistoricalCrossingDomains.prewindow e b).hi):ℚ):ℝ) ≤
          (HistoricalHeightData.upper:ℝ) := Rat.cast_le.mpr hf.2.2.2.2.2.2.2
      push_cast at hg
      exact hh.trans hg
  have hpi := TrigInterval.pi_mem.1
  dsimp [HistoricalHeightData.upper] at htop
  push_cast at htop
  linarith

end ABCFlow.HistoricalHeightMargins
