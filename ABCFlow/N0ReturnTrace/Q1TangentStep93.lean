/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState94
import ABCFlow.N0ReturnData.Q1TangentState93
import ABCFlow.N0ReturnTrace.Q1Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-97665325348773 : ℚ) / 576460752303423488, (-159366134827385 : ℚ) / 1152921504606846976⟩, ⟨(-1089673222127855 : ℚ) / 1152921504606846976, (-247805839002727 : ℚ) / 288230376151711744⟩, ⟨(-1122271565608729 : ℚ) / 1152921504606846976, (-512696571335007 : ℚ) / 576460752303423488⟩], ![⟨(-354017436660869 : ℚ) / 576460752303423488, (-73795410963951 : ℚ) / 144115188075855872⟩, ⟨(-3939082861075091 : ℚ) / 1152921504606846976, (-3572590172915651 : ℚ) / 1152921504606846976⟩, ⟨(-3903613861188023 : ℚ) / 1152921504606846976, (-441653779742709 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.N0ReturnTrace.Q1.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
