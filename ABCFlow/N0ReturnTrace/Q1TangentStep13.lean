/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState14
import ABCFlow.N0ReturnData.Q1TangentState13
import ABCFlow.N0ReturnTrace.Q1Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(795521290983 : ℚ) / 1152921504606846976, (251137150561 : ℚ) / 288230376151711744⟩, ⟨(-457876557407 : ℚ) / 576460752303423488, (-760102376499 : ℚ) / 1152921504606846976⟩, ⟨(770221538461 : ℚ) / 576460752303423488, (1633668738967 : ℚ) / 1152921504606846976⟩], ![⟨(-93790291198837 : ℚ) / 576460752303423488, (-164091983529899 : ℚ) / 1152921504606846976⟩, ⟨(-351037830799331 : ℚ) / 1152921504606846976, (-162084864547583 : ℚ) / 576460752303423488⟩, ⟨(-157970150837149 : ℚ) / 576460752303423488, (-143861942073547 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.N0ReturnTrace.Q1.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
