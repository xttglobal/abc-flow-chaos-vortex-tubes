/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicHalf.Step126
import ABCFlow.HyperbolicHalfSource
import ABCFlow.DoubletonObservable
set_option autoImplicit false
set_option maxHeartbeats 32000000
set_option maxRecDepth 65536
noncomputable section
namespace ABCFlow.HyperbolicHalf
open Set HyperbolicOrbit
def centerTime : ℚ := (1582797345331 : ℚ) / 200000000000
def trace : List (DoubletonEndpoint 2) := [step0,step1,step2,step3,step4,step5,step6,step7,step8,step9,step10,step11,step12,step13,step14,step15,step16,step17,step18,step19,step20,step21,step22,step23,step24,step25,step26,step27,step28,step29,step30,step31,step32,step33,step34,step35,step36,step37,step38,step39,step40,step41,step42,step43,step44,step45,step46,step47,step48,step49,step50,step51,step52,step53,step54,step55,step56,step57,step58,step59,step60,step61,step62,step63,step64,step65,step66,step67,step68,step69,step70,step71,step72,step73,step74,step75,step76,step77,step78,step79,step80,step81,step82,step83,step84,step85,step86,step87,step88,step89,step90,step91,step92,step93,step94,step95,step96,step97,step98,step99,step100,step101,step102,step103,step104,step105,step106,step107,step108,step109,step110,step111,step112,step113,step114,step115,step116,step117,step118,step119,step120,step121,step122,step123,step124,step125,step126]
theorem trace_accepted : DoubletonEndpointTrace.Accepted state0 trace := by
  exact ⟨rfl,step0_accepted,⟨rfl,step1_accepted,⟨rfl,step2_accepted,⟨rfl,step3_accepted,⟨rfl,step4_accepted,⟨rfl,step5_accepted,⟨rfl,step6_accepted,⟨rfl,step7_accepted,⟨rfl,step8_accepted,⟨rfl,step9_accepted,⟨rfl,step10_accepted,⟨rfl,step11_accepted,⟨rfl,step12_accepted,⟨rfl,step13_accepted,⟨rfl,step14_accepted,⟨rfl,step15_accepted,⟨rfl,step16_accepted,⟨rfl,step17_accepted,⟨rfl,step18_accepted,⟨rfl,step19_accepted,⟨rfl,step20_accepted,⟨rfl,step21_accepted,⟨rfl,step22_accepted,⟨rfl,step23_accepted,⟨rfl,step24_accepted,⟨rfl,step25_accepted,⟨rfl,step26_accepted,⟨rfl,step27_accepted,⟨rfl,step28_accepted,⟨rfl,step29_accepted,⟨rfl,step30_accepted,⟨rfl,step31_accepted,⟨rfl,step32_accepted,⟨rfl,step33_accepted,⟨rfl,step34_accepted,⟨rfl,step35_accepted,⟨rfl,step36_accepted,⟨rfl,step37_accepted,⟨rfl,step38_accepted,⟨rfl,step39_accepted,⟨rfl,step40_accepted,⟨rfl,step41_accepted,⟨rfl,step42_accepted,⟨rfl,step43_accepted,⟨rfl,step44_accepted,⟨rfl,step45_accepted,⟨rfl,step46_accepted,⟨rfl,step47_accepted,⟨rfl,step48_accepted,⟨rfl,step49_accepted,⟨rfl,step50_accepted,⟨rfl,step51_accepted,⟨rfl,step52_accepted,⟨rfl,step53_accepted,⟨rfl,step54_accepted,⟨rfl,step55_accepted,⟨rfl,step56_accepted,⟨rfl,step57_accepted,⟨rfl,step58_accepted,⟨rfl,step59_accepted,⟨rfl,step60_accepted,⟨rfl,step61_accepted,⟨rfl,step62_accepted,⟨rfl,step63_accepted,⟨rfl,step64_accepted,⟨rfl,step65_accepted,⟨rfl,step66_accepted,⟨rfl,step67_accepted,⟨rfl,step68_accepted,⟨rfl,step69_accepted,⟨rfl,step70_accepted,⟨rfl,step71_accepted,⟨rfl,step72_accepted,⟨rfl,step73_accepted,⟨rfl,step74_accepted,⟨rfl,step75_accepted,⟨rfl,step76_accepted,⟨rfl,step77_accepted,⟨rfl,step78_accepted,⟨rfl,step79_accepted,⟨rfl,step80_accepted,⟨rfl,step81_accepted,⟨rfl,step82_accepted,⟨rfl,step83_accepted,⟨rfl,step84_accepted,⟨rfl,step85_accepted,⟨rfl,step86_accepted,⟨rfl,step87_accepted,⟨rfl,step88_accepted,⟨rfl,step89_accepted,⟨rfl,step90_accepted,⟨rfl,step91_accepted,⟨rfl,step92_accepted,⟨rfl,step93_accepted,⟨rfl,step94_accepted,⟨rfl,step95_accepted,⟨rfl,step96_accepted,⟨rfl,step97_accepted,⟨rfl,step98_accepted,⟨rfl,step99_accepted,⟨rfl,step100_accepted,⟨rfl,step101_accepted,⟨rfl,step102_accepted,⟨rfl,step103_accepted,⟨rfl,step104_accepted,⟨rfl,step105_accepted,⟨rfl,step106_accepted,⟨rfl,step107_accepted,⟨rfl,step108_accepted,⟨rfl,step109_accepted,⟨rfl,step110_accepted,⟨rfl,step111_accepted,⟨rfl,step112_accepted,⟨rfl,step113_accepted,⟨rfl,step114_accepted,⟨rfl,step115_accepted,⟨rfl,step116_accepted,⟨rfl,step117_accepted,⟨rfl,step118_accepted,⟨rfl,step119_accepted,⟨rfl,step120_accepted,⟨rfl,step121_accepted,⟨rfl,step122_accepted,⟨rfl,step123_accepted,⟨rfl,step124_accepted,⟨rfl,step125_accepted,⟨rfl,step126_accepted,True.intro⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩
theorem elapsed_exact : DoubletonEndpointTrace.elapsed trace=centerTime := by decide +kernel
theorem finish_exact : DoubletonEndpointTrace.finish state0 trace=state127 := rfl

theorem final_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1) :
    state127.MemAt (parameters u) (coverFlow (centerTime : ℝ) (source u)) := by
  have h := DoubletonEndpointTrace.sound state0 trace trace_accepted (initial_mem u hu)
  rw [elapsed_exact,finish_exact] at h
  exact h

theorem projected_mem (u : ℝ) (hu : u ∈ Icc (-1 : ℝ) 1)
    (a : RationalVector) (c : ℚ) (P : Fin 2 → RationalInterval)
    (hP : ∀ j, parameters u j ∈ P j) :
    rationalRow a (coverFlow (centerTime : ℝ) (source u))+Real.pi*(c : ℝ) ∈
      DoubletonObservable.enclosure state127 a piHat c (fun _ => 0) P := by
  have h := DoubletonObservable.mem state127 a piHat c (fun _ => 0) P (final_mem u hu) hP
  simpa only [Rat.cast_zero,zero_mul,Finset.sum_const_zero,add_zero] using h
end ABCFlow.HyperbolicHalf
