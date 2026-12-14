/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIC0.Family.Consumer
import ABCFlow.KAMCoreIC0.Lower.Consumer
import ABCFlow.KAMCoreIC0.Upper.Consumer
import ABCFlow.KAMReturnNeighborhood

/-! Actual core-i existence from three kernel-checked position-only traces.
This does not claim primitive period, ellipticity, a twist coefficient or KAM. -/
set_option autoImplicit false
noncomputable section
namespace ABCFlow.KAMCoreIC0
open Set KAM

def bLo : ℚ := 7050456708732225 / 18014398509481984
def bHi : ℚ := 7050456708732477 / 18014398509481984
def periodBox : RationalInterval := ⟨323527732097 / 100000000000, 323527732099 / 100000000000⟩

theorem lower_sign (t : ℝ)
    (ht : t ∈ Icc ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta))
    (hhit : coverFlow t (physicalCoreIStart bLo) 0 = 0) :
    coverFlow t (physicalCoreIStart bLo) 2 ≤ Real.pi/2 := by
  have hb : (bLo : ℝ) ∈ Lower.bracket := by
    constructor
    · exact_mod_cast (show Lower.bracket.lo ≤ bLo by decide +kernel)
    · exact_mod_cast (show bLo ≤ Lower.bracket.hi by decide +kernel)
  have hz := Lower.event_z_mem bLo hb t ht hhit
  have hp := RationalInterval.mul_mem (RationalInterval.mem_point (1/2)) TrigInterval.pi_mem
  have hq : ((Lower.finalBox 2).add ((Lower.fieldBox 2).mul
      ((Lower.finalBox 0).neg.dividePositive (Lower.fieldBox 0)))).hi ≤
      ((RationalInterval.point (1/2)).mul TrigInterval.piBounds).lo := by decide +kernel
  have hc : (((Lower.finalBox 2).add ((Lower.fieldBox 2).mul
      ((Lower.finalBox 0).neg.dividePositive (Lower.fieldBox 0)))).hi : ℝ) ≤
      (((RationalInterval.point (1/2)).mul TrigInterval.piBounds).lo : ℝ) := by exact_mod_cast hq
  have h := hz.2.trans (hc.trans hp.1)
  norm_num only [Rat.cast_div, Rat.cast_one, Rat.cast_ofNat] at h
  nlinarith

theorem upper_sign (t : ℝ)
    (ht : t ∈ Icc ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta))
    (hhit : coverFlow t (physicalCoreIStart bHi) 0 = 0) :
    Real.pi/2 ≤ coverFlow t (physicalCoreIStart bHi) 2 := by
  have hb : (bHi : ℝ) ∈ Upper.bracket := by
    constructor
    · exact_mod_cast (show Upper.bracket.lo ≤ bHi by decide +kernel)
    · exact_mod_cast (show bHi ≤ Upper.bracket.hi by decide +kernel)
  have hz := Upper.event_z_mem bHi hb t ht hhit
  have hp := RationalInterval.mul_mem (RationalInterval.mem_point (1/2)) TrigInterval.pi_mem
  have hq : ((RationalInterval.point (1/2)).mul TrigInterval.piBounds).hi ≤
      ((Upper.finalBox 2).add ((Upper.fieldBox 2).mul
        ((Upper.finalBox 0).neg.dividePositive (Upper.fieldBox 0)))).lo := by decide +kernel
  have hc : (((RationalInterval.point (1/2)).mul TrigInterval.piBounds).hi : ℝ) ≤
      (((Upper.finalBox 2).add ((Upper.fieldBox 2).mul
        ((Upper.finalBox 0).neg.dividePositive (Upper.fieldBox 0)))).lo : ℝ) := by exact_mod_cast hq
  have h := hp.2.trans (hc.trans hz.1)
  norm_num only [Rat.cast_div, Rat.cast_one, Rat.cast_ofNat] at h
  nlinarith

theorem period_mem_of_hit (b : ℝ) (hb : b ∈ Family.bracket) (t : ℝ)
    (ht : t ∈ Icc ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta))
    (hhit : coverFlow t (physicalCoreIStart b) 0 = 0) : 4*t ∈ periodBox := by
  have hd : (0 : ℝ) ≤ Family.delta := by exact_mod_cast (show 0 ≤ Family.delta by decide +kernel)
  have he := coverFlow_event_delta_mem (physicalCoreIStart b) 0
    (show (Family.centerTime : ℝ) ∈ Icc ((Family.centerTime : ℝ)-Family.delta)
      ((Family.centerTime : ℝ)+Family.delta) from ⟨by linarith, by linarith⟩)
    ht hhit (Family.final_mem b hb 0) (fun r hr => Family.field_mem b hb r hr 0)
    (by decide +kernel)
  have ht' := RationalInterval.mul_mem (RationalInterval.mem_point 4)
    (RationalInterval.add_mem (RationalInterval.mem_point Family.centerTime) he)
  have hm : 4*t ∈ (RationalInterval.point 4).mul ((RationalInterval.point Family.centerTime).add
      ((Family.finalBox 0).neg.dividePositive (Family.fieldBox 0))) := by
    convert ht' using 1 <;> push_cast <;> ring
  exact RationalInterval.mem_of_included (by decide +kernel) hm

theorem core_i_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ periodBox, 0 < T ∧
      scaledFlow T (chart .i m) = chart .i m + scaledDeck (winding .i) := by
  have hb : (bLo : ℝ) ≤ bHi := by exact_mod_cast (show bLo ≤ bHi by decide +kernel)
  have hp : (0 : ℝ) < (Family.centerTime : ℝ)-Family.delta := by
    exact_mod_cast (show 0 < Family.centerTime-Family.delta by decide +kernel)
  obtain ⟨b, hb', t, ht, hzero, _, hpositive, hclose⟩ := core_i_exists_of_quarter_family
    bLo bHi ((Family.centerTime : ℝ)-Family.delta) ((Family.centerTime : ℝ)+Family.delta)
    hb hp (fun b hb => Family.crossing b hb) lower_sign upper_sign
  have hm : ![0,b] ∈ recordedFixedBox .i := by
    constructor
    · change ((recordedFixedA .i).lo : ℝ) ≤ 0 ∧ 0 ≤ ((recordedFixedA .i).hi : ℝ)
      norm_num [recordedFixedA]
    · exact hb'
  exact ⟨![0,b], hm, 4*t, period_mem_of_hit b hb' t ht hzero, hpositive, hclose⟩

theorem core_i_analytic_area_return_exists :
    ∃ m ∈ recordedFixedBox .i, ∃ T ∈ periodBox, 0 < T ∧
      Nonempty (AnalyticAreaReturnNeighborhood .i m T) := by
  obtain ⟨m, hm, T, hT, hp, hc⟩ := core_i_exists
  exact ⟨m, hm, T, hT, hp, exists_analytic_area_return_neighborhood .i m T
    (recordedFixedBox_subset_fluxBox .i hm) hp hc⟩

end ABCFlow.KAMCoreIC0
