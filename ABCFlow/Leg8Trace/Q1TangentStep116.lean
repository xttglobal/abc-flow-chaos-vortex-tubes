/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState117
import ABCFlow.Leg8Data.Q1TangentState116
import ABCFlow.Leg8Trace.Q1Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(126594125706495 : ℚ) / 1152921504606846976, (152817740659737 : ℚ) / 1152921504606846976⟩, ⟨(-103552944398701 : ℚ) / 1152921504606846976, (-61111991756231 : ℚ) / 1152921504606846976⟩, ⟨(-298745039307185 : ℚ) / 1152921504606846976, (-291507267237937 : ℚ) / 1152921504606846976⟩], ![⟨(138303792102829 : ℚ) / 288230376151711744, (331361725965351 : ℚ) / 576460752303423488⟩, ⟨(-291372687990527 : ℚ) / 1152921504606846976, (-59269546383801 : ℚ) / 576460752303423488⟩, ⟨(-139554801902005 : ℚ) / 144115188075855872, (-1058166843428023 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg8Trace.Q1.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
