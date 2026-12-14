/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankALongCoordinates
import ABCFlow.TrigInterval
import ABCFlow.EventInterval

/-! The literal binary64 samples are rational real numbers. Their original and
reflected rational spatial coordinates are enclosed by exact Taylor gates. -/
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000
noncomputable section
namespace ABCFlow.BankASampleCoordinates
open RationalInterval

def shortSample : ℝ := 884279719003555/1125899906842624
def longSample : ℝ := 4421398595017775/1125899906842624
def shortBeta : ℝ := Real.tan (shortSample/2)
def shortAlpha : ℝ := Real.tan (Real.pi/4-shortSample/2)
def longBeta : ℝ := -Real.tan (longSample/2)
def longAlpha : ℝ := -Real.tan (5*Real.pi/4-longSample/2)
def shortBox : RationalInterval :=
  ⟨82842712474619/200000000000000,4142135623730951/10000000000000000⟩
def longBetaBox : RationalInterval :=
  ⟨4828427124746191/2000000000000000,6035533905932739/2500000000000000⟩
def longAlphaBox : RationalInterval :=
  ⟨4828427124746189/2000000000000000,12071067811865473/5000000000000000⟩
def shortInput : RationalInterval := point (884279719003555/2251799813685248)
def longInput : RationalInterval := point (4421398595017775/2251799813685248)
def shortReflectedInput : RationalInterval :=
  (TrigInterval.piBounds.divNat 4).add shortInput.neg
def longReflectedInput : RationalInterval :=
  ((point (5/4)).mul TrigInterval.piBounds).add longInput.neg
def tanEnclosure (I : RationalInterval) : RationalInterval :=
  (TrigInterval.sin 24 I).dividePositive (TrigInterval.cos 24 I)
def negTanEnclosure (I : RationalInterval) : RationalInterval :=
  (TrigInterval.sin 24 I).dividePositive (TrigInterval.cos 24 I).neg

theorem tan_mem {I : RationalInterval} {x : ℝ} (hx : x ∈ I)
    (hc : 0 < (TrigInterval.cos 24 I).lo) : Real.tan x ∈ tanEnclosure I := by
  rw [Real.tan_eq_sin_div_cos]
  exact dividePositive_mem hc (TrigInterval.sin_mem 24 hx) (TrigInterval.cos_mem 24 hx)

theorem neg_tan_mem {I : RationalInterval} {x : ℝ} (hx : x ∈ I)
    (hc : 0 < ((TrigInterval.cos 24 I).neg).lo) : -Real.tan x ∈ negTanEnclosure I := by
  simpa only [Real.tan_eq_sin_div_cos,div_neg,negTanEnclosure] using
    dividePositive_mem hc (TrigInterval.sin_mem 24 hx)
      (neg_mem (TrigInterval.cos_mem 24 hx))

theorem short_beta_mem : shortBeta ∈ shortBox := by
  have hx : shortSample/2 ∈ shortInput := by
    convert mem_point (884279719003555/2251799813685248) using 1 <;>
      norm_num [shortSample,shortInput]
  exact mem_of_included (show Included (tanEnclosure shortInput) shortBox by decide +kernel)
    (tan_mem hx (by decide +kernel))

theorem short_alpha_mem : shortAlpha ∈ shortBox := by
  have hx : shortSample/2 ∈ shortInput := by
    convert mem_point (884279719003555/2251799813685248) using 1 <;>
      norm_num [shortSample,shortInput]
  have hy : Real.pi/4-shortSample/2 ∈ shortReflectedInput :=
    add_mem (divNat_mem TrigInterval.pi_mem 4) (neg_mem hx)
  exact mem_of_included (show Included (tanEnclosure shortReflectedInput) shortBox by decide +kernel)
    (tan_mem hy (by decide +kernel))

theorem long_beta_mem : longBeta ∈ longBetaBox := by
  have hx : longSample/2 ∈ longInput := by
    convert mem_point (4421398595017775/2251799813685248) using 1 <;>
      norm_num [longSample,longInput]
  exact mem_of_included (show Included (negTanEnclosure longInput) longBetaBox by decide +kernel)
    (neg_tan_mem hx (by decide +kernel))

theorem long_alpha_mem : longAlpha ∈ longAlphaBox := by
  have hx : longSample/2 ∈ longInput := by
    convert mem_point (4421398595017775/2251799813685248) using 1 <;>
      norm_num [longSample,longInput]
  have hy : 5*Real.pi/4-longSample/2 ∈ longReflectedInput := by
    have hh := add_mem (mul_mem (mem_point (5/4)) TrigInterval.pi_mem) (neg_mem hx)
    convert hh using 1 <;> simp only [longReflectedInput,Rat.cast_div,Rat.cast_ofNat] <;> ring
  exact mem_of_included (show Included (negTanEnclosure longReflectedInput) longAlphaBox by decide +kernel)
    (neg_tan_mem hy (by decide +kernel))

theorem long_spatial_tan {s : ℝ} (hs : Real.pi < s) (hs' : s < 2*Real.pi) :
    BankARationalProjective.spatial (-Real.tan (s/2)) = s := by
  have ht := Real.arctan_tan (show -(Real.pi/2) < Real.pi-s/2 by linarith [Real.pi_pos])
    (show Real.pi-s/2 < Real.pi/2 by linarith)
  rw [Real.tan_pi_sub] at ht
  unfold BankARationalProjective.spatial
  rw [ht]
  ring

theorem long_beta_spatial : BankARationalProjective.spatial longBeta = longSample := by
  apply long_spatial_tan
  · norm_num [longSample]; linarith [Real.pi_lt_d20]
  · norm_num [longSample]; linarith [Real.pi_gt_three]

theorem long_alpha_spatial : BankARationalProjective.spatial longAlpha = 5*Real.pi/2-longSample := by
  have he : 5*Real.pi/4-longSample/2 = (5*Real.pi/2-longSample)/2 := by ring
  rw [longAlpha,he]
  apply long_spatial_tan
  · norm_num [longSample]; linarith [Real.pi_gt_three]
  · norm_num [longSample]; linarith [Real.pi_lt_d20]

theorem long_clocks_agree :
    BankALongCoordinates.reflectionTime-BankALongCoordinates.clock longAlpha =
      BankALongCoordinates.clock longBeta := by
  have hb : 0 < longBeta := lt_of_lt_of_le (by norm_num [longBetaBox]) long_beta_mem.1
  have ha : 0 < longAlpha := lt_of_lt_of_le (by norm_num [longAlphaBox]) long_alpha_mem.1
  apply BankA.parameter_injective (by norm_num : (1:ℝ) ≠ 0)
  rw [BankALongCoordinates.parameter_reflection,BankALongCoordinates.clock_parameter ha,
    BankALongCoordinates.clock_parameter hb,long_alpha_spatial,long_beta_spatial]
  ring

end ABCFlow.BankASampleCoordinates
