/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState115
import ABCFlow.Leg8Data.Q1TangentState114
import ABCFlow.Leg8Trace.Q1Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(22031906023499 : ℚ) / 288230376151711744, (109510521951741 : ℚ) / 1152921504606846976⟩, ⟨(-178422388719551 : ℚ) / 1152921504606846976, (-34101480342107 : ℚ) / 288230376151711744⟩, ⟨(-310617373832831 : ℚ) / 1152921504606846976, (-291481510504307 : ℚ) / 1152921504606846976⟩], ![⟨(206523720806911 : ℚ) / 576460752303423488, (62242166677173 : ℚ) / 144115188075855872⟩, ⟨(-573452675874013 : ℚ) / 1152921504606846976, (-409710096645701 : ℚ) / 1152921504606846976⟩, ⟨(-549089609931849 : ℚ) / 576460752303423488, (-1038637347664411 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.Leg8Trace.Q1.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
