/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState121
import ABCFlow.N0ReturnData.Q1TangentState120
import ABCFlow.N0ReturnTrace.Q1Step120

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step120 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step120
  inputBox := box120
  outputBox := box121
  tubeBox := ![![⟨(112386191819565 : ℚ) / 576460752303423488, (66943904741729 : ℚ) / 288230376151711744⟩, ⟨(31360253769249 : ℚ) / 576460752303423488, (57231766065527 : ℚ) / 576460752303423488⟩, ⟨(-180945607828181 : ℚ) / 576460752303423488, (-324274566600775 : ℚ) / 1152921504606846976⟩], ![⟨(1935211721843 : ℚ) / 2251799813685248, (297356942533833 : ℚ) / 288230376151711744⟩, ⟨(381851007211367 : ℚ) / 1152921504606846976, (306378712085475 : ℚ) / 576460752303423488⟩, ⟨(-1540711538010989 : ℚ) / 1152921504606846976, (-1344792166443701 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step120_accepted : step120.check = true := by
  apply step120.check_of_parts ABCFlow.N0ReturnTrace.Q1.step120_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
