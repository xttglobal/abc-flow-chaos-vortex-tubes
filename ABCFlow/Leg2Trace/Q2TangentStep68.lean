/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState69
import ABCFlow.Leg2Data.Q2TangentState68
import ABCFlow.Leg2Trace.Q2Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(93147648806821 : ℚ) / 288230376151711744, (425078510728567 : ℚ) / 1152921504606846976⟩, ⟨(-205276190687905 : ℚ) / 576460752303423488, (-180451759820873 : ℚ) / 576460752303423488⟩, ⟨(95939679259557 : ℚ) / 576460752303423488, (249725003603395 : ℚ) / 1152921504606846976⟩], ![⟨(253933470312469 : ℚ) / 144115188075855872, (2371312465541247 : ℚ) / 1152921504606846976⟩, ⟨(-164671144253089 : ℚ) / 72057594037927936, (-1148086117704423 : ℚ) / 576460752303423488⟩, ⟨(1498504782449677 : ℚ) / 1152921504606846976, (457162604491699 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg2Trace.Q2.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
