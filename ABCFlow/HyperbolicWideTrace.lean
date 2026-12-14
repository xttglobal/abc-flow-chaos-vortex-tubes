/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.HyperbolicWideBlock32
import ABCFlow.DoubletonObservable
import ABCFlow.HyperbolicOrbitTrace
set_option autoImplicit false
set_option maxRecDepth 65536
set_option maxHeartbeats 8000000
noncomputable section
namespace ABCFlow.HyperbolicWide
open Set HyperbolicOrbit
def centerTime : ℚ := (1582797345331 : ℚ) / 200000000000
def trace : List (DoubletonEndpoint 2) := [step0,step1,step2,step3,step4,step5,step6,step7,step8,step9,step10,step11,step12,step13,step14,step15,step16,step17,step18,step19,step20,step21,step22,step23,step24,step25,step26,step27,step28,step29,step30,step31,step32,step33,step34,step35,step36,step37,step38,step39,step40,step41,step42,step43,step44,step45,step46,step47,step48,step49,step50,step51,step52,step53,step54,step55,step56,step57,step58,step59,step60,step61,step62,step63,step64,step65,step66,step67,step68,step69,step70,step71,step72,step73,step74,step75,step76,step77,step78,step79,step80,step81,step82,step83,step84,step85,step86,step87,step88,step89,step90,step91,step92,step93,step94,step95,step96,step97,step98,step99,step100,step101,step102,step103,step104,step105,step106,step107,step108,step109,step110,step111,step112,step113,step114,step115,step116,step117,step118,step119,step120,step121,step122,step123,step124,step125,step126]
theorem trace_accepted : DoubletonEndpointTrace.Accepted state0 trace := by exact ⟨rfl,step0_accepted,⟨rfl,step1_accepted,⟨rfl,step2_accepted,⟨rfl,step3_accepted,⟨rfl,step4_accepted,⟨rfl,step5_accepted,⟨rfl,step6_accepted,⟨rfl,step7_accepted,⟨rfl,step8_accepted,⟨rfl,step9_accepted,⟨rfl,step10_accepted,⟨rfl,step11_accepted,⟨rfl,step12_accepted,⟨rfl,step13_accepted,⟨rfl,step14_accepted,⟨rfl,step15_accepted,⟨rfl,step16_accepted,⟨rfl,step17_accepted,⟨rfl,step18_accepted,⟨rfl,step19_accepted,⟨rfl,step20_accepted,⟨rfl,step21_accepted,⟨rfl,step22_accepted,⟨rfl,step23_accepted,⟨rfl,step24_accepted,⟨rfl,step25_accepted,⟨rfl,step26_accepted,⟨rfl,step27_accepted,⟨rfl,step28_accepted,⟨rfl,step29_accepted,⟨rfl,step30_accepted,⟨rfl,step31_accepted,⟨rfl,step32_accepted,⟨rfl,step33_accepted,⟨rfl,step34_accepted,⟨rfl,step35_accepted,⟨rfl,step36_accepted,⟨rfl,step37_accepted,⟨rfl,step38_accepted,⟨rfl,step39_accepted,⟨rfl,step40_accepted,⟨rfl,step41_accepted,⟨rfl,step42_accepted,⟨rfl,step43_accepted,⟨rfl,step44_accepted,⟨rfl,step45_accepted,⟨rfl,step46_accepted,⟨rfl,step47_accepted,⟨rfl,step48_accepted,⟨rfl,step49_accepted,⟨rfl,step50_accepted,⟨rfl,step51_accepted,⟨rfl,step52_accepted,⟨rfl,step53_accepted,⟨rfl,step54_accepted,⟨rfl,step55_accepted,⟨rfl,step56_accepted,⟨rfl,step57_accepted,⟨rfl,step58_accepted,⟨rfl,step59_accepted,⟨rfl,step60_accepted,⟨rfl,step61_accepted,⟨rfl,step62_accepted,⟨rfl,step63_accepted,⟨rfl,step64_accepted,⟨rfl,step65_accepted,⟨rfl,step66_accepted,⟨rfl,step67_accepted,⟨rfl,step68_accepted,⟨rfl,step69_accepted,⟨rfl,step70_accepted,⟨rfl,step71_accepted,⟨rfl,step72_accepted,⟨rfl,step73_accepted,⟨rfl,step74_accepted,⟨rfl,step75_accepted,⟨rfl,step76_accepted,⟨rfl,step77_accepted,⟨rfl,step78_accepted,⟨rfl,step79_accepted,⟨rfl,step80_accepted,⟨rfl,step81_accepted,⟨rfl,step82_accepted,⟨rfl,step83_accepted,⟨rfl,step84_accepted,⟨rfl,step85_accepted,⟨rfl,step86_accepted,⟨rfl,step87_accepted,⟨rfl,step88_accepted,⟨rfl,step89_accepted,⟨rfl,step90_accepted,⟨rfl,step91_accepted,⟨rfl,step92_accepted,⟨rfl,step93_accepted,⟨rfl,step94_accepted,⟨rfl,step95_accepted,⟨rfl,step96_accepted,⟨rfl,step97_accepted,⟨rfl,step98_accepted,⟨rfl,step99_accepted,⟨rfl,step100_accepted,⟨rfl,step101_accepted,⟨rfl,step102_accepted,⟨rfl,step103_accepted,⟨rfl,step104_accepted,⟨rfl,step105_accepted,⟨rfl,step106_accepted,⟨rfl,step107_accepted,⟨rfl,step108_accepted,⟨rfl,step109_accepted,⟨rfl,step110_accepted,⟨rfl,step111_accepted,⟨rfl,step112_accepted,⟨rfl,step113_accepted,⟨rfl,step114_accepted,⟨rfl,step115_accepted,⟨rfl,step116_accepted,⟨rfl,step117_accepted,⟨rfl,step118_accepted,⟨rfl,step119_accepted,⟨rfl,step120_accepted,⟨rfl,step121_accepted,⟨rfl,step122_accepted,⟨rfl,step123_accepted,⟨rfl,step124_accepted,⟨rfl,step125_accepted,⟨rfl,step126_accepted,True.intro⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩
theorem elapsed_exact : DoubletonEndpointTrace.elapsed trace=centerTime := by decide +kernel
theorem finish_exact : DoubletonEndpointTrace.finish state0 trace=state127 := rfl
theorem final_mem (a : ℝ) (ha : a ∈ domain) :
    state127.MemAt (parameters a) (coverFlow (centerTime : ℝ) (physicalStart a)) := by
  have h := DoubletonEndpointTrace.sound state0 trace trace_accepted (initial_mem a ha)
  rw [elapsed_exact,finish_exact] at h
  exact h

def tangentTrace : List (DoubletonTangent 2) := [tangent0,tangent1,tangent2,tangent3,tangent4,tangent5,tangent6,tangent7,tangent8,tangent9,tangent10,tangent11,tangent12,tangent13,tangent14,tangent15,tangent16,tangent17,tangent18,tangent19,tangent20,tangent21,tangent22,tangent23,tangent24,tangent25,tangent26,tangent27,tangent28,tangent29,tangent30,tangent31,tangent32,tangent33,tangent34,tangent35,tangent36,tangent37,tangent38,tangent39,tangent40,tangent41,tangent42,tangent43,tangent44,tangent45,tangent46,tangent47,tangent48,tangent49,tangent50,tangent51,tangent52,tangent53,tangent54,tangent55,tangent56,tangent57,tangent58,tangent59,tangent60,tangent61,tangent62,tangent63,tangent64,tangent65,tangent66,tangent67,tangent68,tangent69,tangent70,tangent71,tangent72,tangent73,tangent74,tangent75,tangent76,tangent77,tangent78,tangent79,tangent80,tangent81,tangent82,tangent83,tangent84,tangent85,tangent86,tangent87,tangent88,tangent89,tangent90,tangent91,tangent92,tangent93,tangent94,tangent95,tangent96,tangent97,tangent98,tangent99,tangent100,tangent101,tangent102,tangent103,tangent104,tangent105,tangent106,tangent107,tangent108,tangent109,tangent110,tangent111,tangent112,tangent113,tangent114,tangent115,tangent116,tangent117,tangent118,tangent119,tangent120,tangent121,tangent122,tangent123,tangent124,tangent125,tangent126]
theorem tangentTrace_accepted : DoubletonTangentTrace.Accepted state0 tangent0.inputBox tangentTrace := by exact ⟨rfl,rfl,step0_accepted,tangent0_valid,⟨rfl,rfl,step1_accepted,tangent1_valid,⟨rfl,rfl,step2_accepted,tangent2_valid,⟨rfl,rfl,step3_accepted,tangent3_valid,⟨rfl,rfl,step4_accepted,tangent4_valid,⟨rfl,rfl,step5_accepted,tangent5_valid,⟨rfl,rfl,step6_accepted,tangent6_valid,⟨rfl,rfl,step7_accepted,tangent7_valid,⟨rfl,rfl,step8_accepted,tangent8_valid,⟨rfl,rfl,step9_accepted,tangent9_valid,⟨rfl,rfl,step10_accepted,tangent10_valid,⟨rfl,rfl,step11_accepted,tangent11_valid,⟨rfl,rfl,step12_accepted,tangent12_valid,⟨rfl,rfl,step13_accepted,tangent13_valid,⟨rfl,rfl,step14_accepted,tangent14_valid,⟨rfl,rfl,step15_accepted,tangent15_valid,⟨rfl,rfl,step16_accepted,tangent16_valid,⟨rfl,rfl,step17_accepted,tangent17_valid,⟨rfl,rfl,step18_accepted,tangent18_valid,⟨rfl,rfl,step19_accepted,tangent19_valid,⟨rfl,rfl,step20_accepted,tangent20_valid,⟨rfl,rfl,step21_accepted,tangent21_valid,⟨rfl,rfl,step22_accepted,tangent22_valid,⟨rfl,rfl,step23_accepted,tangent23_valid,⟨rfl,rfl,step24_accepted,tangent24_valid,⟨rfl,rfl,step25_accepted,tangent25_valid,⟨rfl,rfl,step26_accepted,tangent26_valid,⟨rfl,rfl,step27_accepted,tangent27_valid,⟨rfl,rfl,step28_accepted,tangent28_valid,⟨rfl,rfl,step29_accepted,tangent29_valid,⟨rfl,rfl,step30_accepted,tangent30_valid,⟨rfl,rfl,step31_accepted,tangent31_valid,⟨rfl,rfl,step32_accepted,tangent32_valid,⟨rfl,rfl,step33_accepted,tangent33_valid,⟨rfl,rfl,step34_accepted,tangent34_valid,⟨rfl,rfl,step35_accepted,tangent35_valid,⟨rfl,rfl,step36_accepted,tangent36_valid,⟨rfl,rfl,step37_accepted,tangent37_valid,⟨rfl,rfl,step38_accepted,tangent38_valid,⟨rfl,rfl,step39_accepted,tangent39_valid,⟨rfl,rfl,step40_accepted,tangent40_valid,⟨rfl,rfl,step41_accepted,tangent41_valid,⟨rfl,rfl,step42_accepted,tangent42_valid,⟨rfl,rfl,step43_accepted,tangent43_valid,⟨rfl,rfl,step44_accepted,tangent44_valid,⟨rfl,rfl,step45_accepted,tangent45_valid,⟨rfl,rfl,step46_accepted,tangent46_valid,⟨rfl,rfl,step47_accepted,tangent47_valid,⟨rfl,rfl,step48_accepted,tangent48_valid,⟨rfl,rfl,step49_accepted,tangent49_valid,⟨rfl,rfl,step50_accepted,tangent50_valid,⟨rfl,rfl,step51_accepted,tangent51_valid,⟨rfl,rfl,step52_accepted,tangent52_valid,⟨rfl,rfl,step53_accepted,tangent53_valid,⟨rfl,rfl,step54_accepted,tangent54_valid,⟨rfl,rfl,step55_accepted,tangent55_valid,⟨rfl,rfl,step56_accepted,tangent56_valid,⟨rfl,rfl,step57_accepted,tangent57_valid,⟨rfl,rfl,step58_accepted,tangent58_valid,⟨rfl,rfl,step59_accepted,tangent59_valid,⟨rfl,rfl,step60_accepted,tangent60_valid,⟨rfl,rfl,step61_accepted,tangent61_valid,⟨rfl,rfl,step62_accepted,tangent62_valid,⟨rfl,rfl,step63_accepted,tangent63_valid,⟨rfl,rfl,step64_accepted,tangent64_valid,⟨rfl,rfl,step65_accepted,tangent65_valid,⟨rfl,rfl,step66_accepted,tangent66_valid,⟨rfl,rfl,step67_accepted,tangent67_valid,⟨rfl,rfl,step68_accepted,tangent68_valid,⟨rfl,rfl,step69_accepted,tangent69_valid,⟨rfl,rfl,step70_accepted,tangent70_valid,⟨rfl,rfl,step71_accepted,tangent71_valid,⟨rfl,rfl,step72_accepted,tangent72_valid,⟨rfl,rfl,step73_accepted,tangent73_valid,⟨rfl,rfl,step74_accepted,tangent74_valid,⟨rfl,rfl,step75_accepted,tangent75_valid,⟨rfl,rfl,step76_accepted,tangent76_valid,⟨rfl,rfl,step77_accepted,tangent77_valid,⟨rfl,rfl,step78_accepted,tangent78_valid,⟨rfl,rfl,step79_accepted,tangent79_valid,⟨rfl,rfl,step80_accepted,tangent80_valid,⟨rfl,rfl,step81_accepted,tangent81_valid,⟨rfl,rfl,step82_accepted,tangent82_valid,⟨rfl,rfl,step83_accepted,tangent83_valid,⟨rfl,rfl,step84_accepted,tangent84_valid,⟨rfl,rfl,step85_accepted,tangent85_valid,⟨rfl,rfl,step86_accepted,tangent86_valid,⟨rfl,rfl,step87_accepted,tangent87_valid,⟨rfl,rfl,step88_accepted,tangent88_valid,⟨rfl,rfl,step89_accepted,tangent89_valid,⟨rfl,rfl,step90_accepted,tangent90_valid,⟨rfl,rfl,step91_accepted,tangent91_valid,⟨rfl,rfl,step92_accepted,tangent92_valid,⟨rfl,rfl,step93_accepted,tangent93_valid,⟨rfl,rfl,step94_accepted,tangent94_valid,⟨rfl,rfl,step95_accepted,tangent95_valid,⟨rfl,rfl,step96_accepted,tangent96_valid,⟨rfl,rfl,step97_accepted,tangent97_valid,⟨rfl,rfl,step98_accepted,tangent98_valid,⟨rfl,rfl,step99_accepted,tangent99_valid,⟨rfl,rfl,step100_accepted,tangent100_valid,⟨rfl,rfl,step101_accepted,tangent101_valid,⟨rfl,rfl,step102_accepted,tangent102_valid,⟨rfl,rfl,step103_accepted,tangent103_valid,⟨rfl,rfl,step104_accepted,tangent104_valid,⟨rfl,rfl,step105_accepted,tangent105_valid,⟨rfl,rfl,step106_accepted,tangent106_valid,⟨rfl,rfl,step107_accepted,tangent107_valid,⟨rfl,rfl,step108_accepted,tangent108_valid,⟨rfl,rfl,step109_accepted,tangent109_valid,⟨rfl,rfl,step110_accepted,tangent110_valid,⟨rfl,rfl,step111_accepted,tangent111_valid,⟨rfl,rfl,step112_accepted,tangent112_valid,⟨rfl,rfl,step113_accepted,tangent113_valid,⟨rfl,rfl,step114_accepted,tangent114_valid,⟨rfl,rfl,step115_accepted,tangent115_valid,⟨rfl,rfl,step116_accepted,tangent116_valid,⟨rfl,rfl,step117_accepted,tangent117_valid,⟨rfl,rfl,step118_accepted,tangent118_valid,⟨rfl,rfl,step119_accepted,tangent119_valid,⟨rfl,rfl,step120_accepted,tangent120_valid,⟨rfl,rfl,step121_accepted,tangent121_valid,⟨rfl,rfl,step122_accepted,tangent122_valid,⟨rfl,rfl,step123_accepted,tangent123_valid,⟨rfl,rfl,step124_accepted,tangent124_valid,⟨rfl,rfl,step125_accepted,tangent125_valid,⟨rfl,rfl,step126_accepted,tangent126_valid,True.intro⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩⟩
theorem tangent_elapsed : DoubletonTangentTrace.elapsed tangentTrace=centerTime := by decide +kernel
theorem tangent_state : DoubletonTangentTrace.finishState state0 tangentTrace=state127 := rfl
theorem tangent_box : DoubletonTangentTrace.finishBox tangent0.inputBox tangentTrace=tangent126.outputBox := rfl

theorem initial_direction_mem : FrameMem state0.remainderFrame tangent0.inputBox plusDirection := by
  refine ⟨plusDirection,?_,?_⟩
  · intro i
    change ((tangent0.inputBox i).lo : ℝ) ≤ plusDirection i ∧
      plusDirection i ≤ ((tangent0.inputBox i).hi : ℝ)
    fin_cases i <;> norm_num [tangent0,plusDirection,RationalInterval.Mem,
      Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail]
  · ext i
    fin_cases i <;> norm_num [state0,HyperbolicHalf.state0,affineCombination,rationalVector,
      Fin.sum_univ_three,plusDirection,Matrix.cons_val_two,Matrix.vecHead,Matrix.vecTail]

theorem tangent_frame_mem (a : ℝ) (ha : a ∈ domain) :
    FrameMem state127.remainderFrame tangent126.outputBox
      (flowDerivative (centerTime : ℝ) (physicalStart a) plusDirection) := by
  have h := DoubletonTangentTrace.sound state0 tangent0.inputBox tangentTrace tangentTrace_accepted
    (initial_mem a ha) initial_direction_mem
  rwa [tangent_elapsed,tangent_state,tangent_box] at h

theorem trace_speed (a : ℝ) (ha : a ∈ domain) (t : ℝ)
    (ht : t ∈ Icc 0 (centerTime : ℝ)) :
    (speedLower : ℝ) ≤ event (field (coverFlow t (physicalStart a))) := by
  refine ShortFlowTube.trace_speed state0 trace trace_accepted (by simp [trace]) event
    (speedLower : ℝ) ?_ (initial_mem a ha) ?_
  · intro c hc ξ x hx s hs
    simp only [trace,List.mem_cons,List.not_mem_nil,or_false] at hc
    rcases hc with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14 | h15 | h16 | h17 | h18 | h19 | h20 | h21 | h22 | h23 | h24 | h25 | h26 | h27 | h28 | h29 | h30 | h31 | h32 | h33 | h34 | h35 | h36 | h37 | h38 | h39 | h40 | h41 | h42 | h43 | h44 | h45 | h46 | h47 | h48 | h49 | h50 | h51 | h52 | h53 | h54 | h55 | h56 | h57 | h58 | h59 | h60 | h61 | h62 | h63 | h64 | h65 | h66 | h67 | h68 | h69 | h70 | h71 | h72 | h73 | h74 | h75 | h76 | h77 | h78 | h79 | h80 | h81 | h82 | h83 | h84 | h85 | h86 | h87 | h88 | h89 | h90 | h91 | h92 | h93 | h94 | h95 | h96 | h97 | h98 | h99 | h100 | h101 | h102 | h103 | h104 | h105 | h106 | h107 | h108 | h109 | h110 | h111 | h112 | h113 | h114 | h115 | h116 | h117 | h118 | h119 | h120 | h121 | h122 | h123 | h124 | h125 | h126
    · subst c
      exact speed0 hx hs
    · subst c
      exact speed1 hx hs
    · subst c
      exact speed2 hx hs
    · subst c
      exact speed3 hx hs
    · subst c
      exact speed4 hx hs
    · subst c
      exact speed5 hx hs
    · subst c
      exact speed6 hx hs
    · subst c
      exact speed7 hx hs
    · subst c
      exact speed8 hx hs
    · subst c
      exact speed9 hx hs
    · subst c
      exact speed10 hx hs
    · subst c
      exact speed11 hx hs
    · subst c
      exact speed12 hx hs
    · subst c
      exact speed13 hx hs
    · subst c
      exact speed14 hx hs
    · subst c
      exact speed15 hx hs
    · subst c
      exact speed16 hx hs
    · subst c
      exact speed17 hx hs
    · subst c
      exact speed18 hx hs
    · subst c
      exact speed19 hx hs
    · subst c
      exact speed20 hx hs
    · subst c
      exact speed21 hx hs
    · subst c
      exact speed22 hx hs
    · subst c
      exact speed23 hx hs
    · subst c
      exact speed24 hx hs
    · subst c
      exact speed25 hx hs
    · subst c
      exact speed26 hx hs
    · subst c
      exact speed27 hx hs
    · subst c
      exact speed28 hx hs
    · subst c
      exact speed29 hx hs
    · subst c
      exact speed30 hx hs
    · subst c
      exact speed31 hx hs
    · subst c
      exact speed32 hx hs
    · subst c
      exact speed33 hx hs
    · subst c
      exact speed34 hx hs
    · subst c
      exact speed35 hx hs
    · subst c
      exact speed36 hx hs
    · subst c
      exact speed37 hx hs
    · subst c
      exact speed38 hx hs
    · subst c
      exact speed39 hx hs
    · subst c
      exact speed40 hx hs
    · subst c
      exact speed41 hx hs
    · subst c
      exact speed42 hx hs
    · subst c
      exact speed43 hx hs
    · subst c
      exact speed44 hx hs
    · subst c
      exact speed45 hx hs
    · subst c
      exact speed46 hx hs
    · subst c
      exact speed47 hx hs
    · subst c
      exact speed48 hx hs
    · subst c
      exact speed49 hx hs
    · subst c
      exact speed50 hx hs
    · subst c
      exact speed51 hx hs
    · subst c
      exact speed52 hx hs
    · subst c
      exact speed53 hx hs
    · subst c
      exact speed54 hx hs
    · subst c
      exact speed55 hx hs
    · subst c
      exact speed56 hx hs
    · subst c
      exact speed57 hx hs
    · subst c
      exact speed58 hx hs
    · subst c
      exact speed59 hx hs
    · subst c
      exact speed60 hx hs
    · subst c
      exact speed61 hx hs
    · subst c
      exact speed62 hx hs
    · subst c
      exact speed63 hx hs
    · subst c
      exact speed64 hx hs
    · subst c
      exact speed65 hx hs
    · subst c
      exact speed66 hx hs
    · subst c
      exact speed67 hx hs
    · subst c
      exact speed68 hx hs
    · subst c
      exact speed69 hx hs
    · subst c
      exact speed70 hx hs
    · subst c
      exact speed71 hx hs
    · subst c
      exact speed72 hx hs
    · subst c
      exact speed73 hx hs
    · subst c
      exact speed74 hx hs
    · subst c
      exact speed75 hx hs
    · subst c
      exact speed76 hx hs
    · subst c
      exact speed77 hx hs
    · subst c
      exact speed78 hx hs
    · subst c
      exact speed79 hx hs
    · subst c
      exact speed80 hx hs
    · subst c
      exact speed81 hx hs
    · subst c
      exact speed82 hx hs
    · subst c
      exact speed83 hx hs
    · subst c
      exact speed84 hx hs
    · subst c
      exact speed85 hx hs
    · subst c
      exact speed86 hx hs
    · subst c
      exact speed87 hx hs
    · subst c
      exact speed88 hx hs
    · subst c
      exact speed89 hx hs
    · subst c
      exact speed90 hx hs
    · subst c
      exact speed91 hx hs
    · subst c
      exact speed92 hx hs
    · subst c
      exact speed93 hx hs
    · subst c
      exact speed94 hx hs
    · subst c
      exact speed95 hx hs
    · subst c
      exact speed96 hx hs
    · subst c
      exact speed97 hx hs
    · subst c
      exact speed98 hx hs
    · subst c
      exact speed99 hx hs
    · subst c
      exact speed100 hx hs
    · subst c
      exact speed101 hx hs
    · subst c
      exact speed102 hx hs
    · subst c
      exact speed103 hx hs
    · subst c
      exact speed104 hx hs
    · subst c
      exact speed105 hx hs
    · subst c
      exact speed106 hx hs
    · subst c
      exact speed107 hx hs
    · subst c
      exact speed108 hx hs
    · subst c
      exact speed109 hx hs
    · subst c
      exact speed110 hx hs
    · subst c
      exact speed111 hx hs
    · subst c
      exact speed112 hx hs
    · subst c
      exact speed113 hx hs
    · subst c
      exact speed114 hx hs
    · subst c
      exact speed115 hx hs
    · subst c
      exact speed116 hx hs
    · subst c
      exact speed117 hx hs
    · subst c
      exact speed118 hx hs
    · subst c
      exact speed119 hx hs
    · subst c
      exact speed120 hx hs
    · subst c
      exact speed121 hx hs
    · subst c
      exact speed122 hx hs
    · subst c
      exact speed123 hx hs
    · subst c
      exact speed124 hx hs
    · subst c
      exact speed125 hx hs
    · subst c
      exact speed126 hx hs
  · simpa only [elapsed_exact] using ht
end ABCFlow.HyperbolicWide
