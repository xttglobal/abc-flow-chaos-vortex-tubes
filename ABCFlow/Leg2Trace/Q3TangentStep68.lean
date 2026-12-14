/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q3TangentState69
import ABCFlow.Leg2Data.Q3TangentState68
import ABCFlow.Leg2Trace.Q3Step68

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q3

def step68 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q3.step68
  inputBox := box68
  outputBox := box69
  tubeBox := ![![⟨(23333710793741 : ℚ) / 72057594037927936, (425903543983675 : ℚ) / 1152921504606846976⟩, ⟨(-411343618856597 : ℚ) / 1152921504606846976, (-361626961135939 : ℚ) / 1152921504606846976⟩, ⟨(192538228007839 : ℚ) / 1152921504606846976, (250450411774355 : ℚ) / 1152921504606846976⟩], ![⟨(2041504084754973 : ℚ) / 1152921504606846976, (1191311281156645 : ℚ) / 576460752303423488⟩, ⟨(-1323007957958377 : ℚ) / 576460752303423488, (-2306265861866171 : ℚ) / 1152921504606846976⟩, ⟨(752685628564625 : ℚ) / 576460752303423488, (1836759532201363 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step68_accepted : step68.check = true := by
  apply step68.check_of_parts ABCFlow.Leg2Trace.Q3.step68_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q3
