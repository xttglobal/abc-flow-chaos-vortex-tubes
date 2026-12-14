/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState88
import ABCFlow.Leg7Data.Q2TangentState87
import ABCFlow.Leg7Trace.Q2Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(31853820054355 : ℚ) / 1152921504606846976, (57521625889357 : ℚ) / 1152921504606846976⟩, ⟨(-549071233483871 : ℚ) / 1152921504606846976, (-481849043589639 : ℚ) / 1152921504606846976⟩, ⟨(-18966122957285 : ℚ) / 36028797018963968, (-8438486978605 : ℚ) / 18014398509481984⟩], ![⟨(1385407038125 : ℚ) / 72057594037927936, (115040678590743 : ℚ) / 1152921504606846976⟩, ⟨(-1022783772758399 : ℚ) / 576460752303423488, (-451529930336341 : ℚ) / 288230376151711744⟩, ⟨(-1991290199220197 : ℚ) / 1152921504606846976, (-108399443500273 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg7Trace.Q2.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
