/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState117
import ABCFlow.Leg8Data.Q0TangentState116
import ABCFlow.Leg8Trace.Q0Step116

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step116 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step116
  inputBox := box116
  outputBox := box117
  tubeBox := ![![⟨(126684800655715 : ℚ) / 1152921504606846976, (38224263729941 : ℚ) / 288230376151711744⟩, ⟨(-103094887686503 : ℚ) / 1152921504606846976, (-60697654748047 : ℚ) / 1152921504606846976⟩, ⟨(-298541595801771 : ℚ) / 1152921504606846976, (-291262898705035 : ℚ) / 1152921504606846976⟩], ![⟨(137946990172831 : ℚ) / 288230376151711744, (660898229145739 : ℚ) / 1152921504606846976⟩, ⟨(-144116394885181 : ℚ) / 576460752303423488, (-116150762858705 : ℚ) / 1152921504606846976⟩, ⟨(-277966985723791 : ℚ) / 288230376151711744, (-1053572343892441 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step116_accepted : step116.check = true := by
  apply step116.check_of_parts ABCFlow.Leg8Trace.Q0.step116_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
