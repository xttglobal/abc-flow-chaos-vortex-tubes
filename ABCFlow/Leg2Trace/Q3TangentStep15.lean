/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState16
import ABCFlow.Leg2Data.Q3TangentState15
import ABCFlow.Leg2Trace.Q3Step15

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step15 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step15
  inputBox := box15
  outputBox := box16
  tubeBox := ![![⟨(70839721545 : ℚ) / 72057594037927936, (167550126717 : ℚ) / 144115188075855872⟩, ⟨(-304303311407 : ℚ) / 576460752303423488, (-493325427847 : ℚ) / 1152921504606846976⟩, ⟨(812506401241 : ℚ) / 576460752303423488, (218929216079 : ℚ) / 144115188075855872⟩], ![⟨(-146331086634181 : ℚ) / 1152921504606846976, (-126641971886351 : ℚ) / 1152921504606846976⟩, ⟨(-404321285203723 : ℚ) / 1152921504606846976, (-377488238761209 : ℚ) / 1152921504606846976⟩, ⟨(-370962739495735 : ℚ) / 1152921504606846976, (-85824690206733 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step15_accepted : step15.check = true := by
  apply step15.check_of_parts ABCFlow.Leg2Trace.Q3.step15_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
