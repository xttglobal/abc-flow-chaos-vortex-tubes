/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.TrigInterval
import ABCFlow.KAMCoreIExistence
import ABCFlow.KAMCoreIIExistence

/-! Exact recorded roof endpoints and outward scalar speed bounds.
The constants are dyadic rationals.
No whole-box return-time enclosure is assumed or proved here. -/
set_option autoImplicit false
noncomputable section
open Set
namespace ABCFlow.KAM.RecordedRate

def roofLo : Core → Bool → ℝ
  | .i, false => 0x19b2df49e04ecf / 2^51
  | .i, true => 0x19dc624354f24a / 2^51
  | .ii, false => 0x18c2b722fbc3c3 / 2^49
  | .ii, true => 0x18c5853d3dd84b / 2^49

def roofHi : Core → Bool → ℝ
  | .i, false => 0x1a125614cfb26a / 2^51
  | .i, true => 0x19e74fe5947cc8 / 2^51
  | .ii, false => 0x18c868f2c02438 / 2^49
  | .ii, true => 0x18c59adb7d4dd6 / 2^49

def speedLo : Core → ℝ
  | .i => 192797/100000
  | .ii => 50705/100000

def speedHi : Core → ℝ
  | .i => 195596/100000
  | .ii => 50752/100000

theorem roofLo_pos (c : Core) (narrow : Bool) : 0 < roofLo c narrow := by
  cases c <;> cases narrow <;> norm_num [roofLo]

theorem narrow_subset_broad (c : Core) :
    Icc (roofLo c true) (roofHi c true) ⊆ Icc (roofLo c false) (roofHi c false) := by
  apply Icc_subset_Icc
  · cases c <;> norm_num [roofLo]
  · cases c <;> norm_num [roofHi]

theorem core_i_period_interior {T : ℝ} (hT : T ∈ KAMCoreIC0.periodBox)
    (narrow : Bool) : T ∈ Ioo (roofLo .i narrow) (roofHi .i narrow) := by
  have ht : (323527732097:ℝ)/100000000000 ≤ T ∧
      T ≤ (323527732099:ℝ)/100000000000 := by
    change ((323527732097/100000000000:ℚ):ℝ) ≤ T ∧
      T ≤ ((323527732099/100000000000:ℚ):ℝ) at hT
    norm_num at hT ⊢
    exact hT
  cases narrow <;> constructor <;> norm_num [roofLo,roofHi] <;> linarith [ht.1,ht.2]

theorem core_ii_period_interior {T : ℝ}
    (hT : T ∈ Icc ((1238586462630:ℝ)/100000000000)
      ((1238586462637:ℝ)/100000000000))
    (narrow : Bool) : T ∈ Ioo (roofLo .ii narrow) (roofHi .ii narrow) := by
  cases narrow <;> constructor <;> norm_num [roofLo,roofHi] <;> linarith [hT.1,hT.2]

theorem scalar_speed_bounds {c : Core} {narrow : Bool} {mean : ℝ}
    (hm : mean ∈ Icc (roofLo c narrow) (roofHi c narrow)) :
    2*Real.pi/mean ∈ Icc (speedLo c) (speedHi c) := by
  have hpos : 0 < mean := (roofLo_pos c narrow).trans_le hm.1
  have hb : mean ∈ Icc (roofLo c false) (roofHi c false) := by
    cases narrow
    · exact hm
    · exact narrow_subset_broad c hm
  have hpi := TrigInterval.pi_mem
  change (TrigInterval.piBounds.lo:ℝ) ≤ Real.pi ∧
    Real.pi ≤ (TrigInterval.piBounds.hi:ℝ) at hpi
  norm_num [TrigInterval.piBounds] at hpi
  constructor
  · apply (le_div_iff₀ hpos).mpr
    cases c <;> norm_num [speedLo,roofLo,roofHi] at hb ⊢ <;> linarith [hpi.1]
  · apply (div_le_iff₀ hpos).mpr
    cases c <;> norm_num [speedHi,roofLo,roofHi] at hb ⊢ <;> linarith [hpi.2]

end ABCFlow.KAM.RecordedRate

