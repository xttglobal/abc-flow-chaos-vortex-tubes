/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState13
import ABCFlow.Leg3Data.Q2TangentState12
import ABCFlow.Leg3Trace.Q2Step12

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step12 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step12
  inputBox := box12
  outputBox := box13
  tubeBox := ![![⟨(255063384179 : ℚ) / 576460752303423488, (86111209479 : ℚ) / 144115188075855872⟩, ⟨(-462973712405 : ℚ) / 576460752303423488, (-390591486075 : ℚ) / 576460752303423488⟩, ⟨(1269605712169 : ℚ) / 1152921504606846976, (166744012129 : ℚ) / 144115188075855872⟩], ![⟨(-26359882032171 : ℚ) / 144115188075855872, (-185816212376231 : ℚ) / 1152921504606846976⟩, ⟨(-324630271580923 : ℚ) / 1152921504606846976, (-148524963178115 : ℚ) / 576460752303423488⟩, ⟨(-18015064131679 : ℚ) / 72057594037927936, (-129843461999251 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step12_accepted : step12.check = true := by
  apply step12.check_of_parts ABCFlow.Leg3Trace.Q2.step12_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
