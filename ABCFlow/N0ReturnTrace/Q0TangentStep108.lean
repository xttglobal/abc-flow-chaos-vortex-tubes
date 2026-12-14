/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState109
import ABCFlow.N0ReturnData.Q0TangentState108
import ABCFlow.N0ReturnTrace.Q0Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-21681120166101 : ℚ) / 1152921504606846976, (330406066023 : ℚ) / 288230376151711744⟩, ⟨(-104562251302211 : ℚ) / 288230376151711744, (-356481546897097 : ℚ) / 1152921504606846976⟩, ⟨(-474316436625073 : ℚ) / 1152921504606846976, (-51635976184799 : ℚ) / 144115188075855872⟩], ![⟨(8880923621145 : ℚ) / 288230376151711744, (119630039001405 : ℚ) / 1152921504606846976⟩, ⟨(-756761249442257 : ℚ) / 576460752303423488, (-639811661713673 : ℚ) / 576460752303423488⟩, ⟨(-835107493054511 : ℚ) / 576460752303423488, (-1451034835832517 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.N0ReturnTrace.Q0.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
