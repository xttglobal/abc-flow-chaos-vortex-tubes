/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState88
import ABCFlow.Leg7Data.Q1TangentState87
import ABCFlow.Leg7Trace.Q1Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(15781810083059 : ℚ) / 576460752303423488, (57236513494231 : ℚ) / 1152921504606846976⟩, ⟨(-549214966901639 : ℚ) / 1152921504606846976, (-470670102669 : ℚ) / 1125899906842624⟩, ⟨(-606994366837557 : ℚ) / 1152921504606846976, (-540137962940453 : ℚ) / 1152921504606846976⟩], ![⟨(1297050427161 : ℚ) / 72057594037927936, (28296971455759 : ℚ) / 288230376151711744⟩, ⟨(-2037003389957337 : ℚ) / 1152921504606846976, (-1798543851052103 : ℚ) / 1152921504606846976⟩, ⟨(-123871971588083 : ℚ) / 72057594037927936, (-1726154561890317 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg7Trace.Q1.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
