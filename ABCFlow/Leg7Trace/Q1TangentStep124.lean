/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState125
import ABCFlow.Leg7Data.Q1TangentState124
import ABCFlow.Leg7Trace.Q1Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(196120498470609 : ℚ) / 576460752303423488, (117047149013665 : ℚ) / 288230376151711744⟩, ⟨(116841283651265 : ℚ) / 576460752303423488, (156842560566283 : ℚ) / 576460752303423488⟩, ⟨(-280544406802279 : ℚ) / 576460752303423488, (-485849024324757 : ℚ) / 1152921504606846976⟩], ![⟨(1674676621995913 : ℚ) / 1152921504606846976, (2026780735012815 : ℚ) / 1152921504606846976⟩, ⟨(1099687032493583 : ℚ) / 1152921504606846976, (731430290233135 : ℚ) / 576460752303423488⟩, ⟨(-2401243538289373 : ℚ) / 1152921504606846976, (-2030533271945549 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg7Trace.Q1.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
