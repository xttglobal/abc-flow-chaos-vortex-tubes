/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState35
import ABCFlow.N0ReturnData.Q2TangentState34
import ABCFlow.N0ReturnTrace.Q2Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(15648349650297 : ℚ) / 1152921504606846976, (9034990723937 : ℚ) / 576460752303423488⟩, ⟨(-3971630560113 : ℚ) / 576460752303423488, (-3217858053957 : ℚ) / 576460752303423488⟩, ⟨(11416308667261 : ℚ) / 1152921504606846976, (12952516748787 : ℚ) / 1152921504606846976⟩], ![⟨(27743202920111 : ℚ) / 576460752303423488, (69884370648787 : ℚ) / 1152921504606846976⟩, ⟨(-397825087970821 : ℚ) / 576460752303423488, (-787814787937121 : ℚ) / 1152921504606846976⟩, ⟨(-341387915282633 : ℚ) / 576460752303423488, (-671076882456361 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.N0ReturnTrace.Q2.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
