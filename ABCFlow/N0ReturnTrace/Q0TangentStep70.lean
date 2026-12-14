/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState71
import ABCFlow.N0ReturnData.Q0TangentState70
import ABCFlow.N0ReturnTrace.Q0Step70

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step70 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step70
  inputBox := box70
  outputBox := box71
  tubeBox := ![![⟨(156098518668659 : ℚ) / 576460752303423488, (179569402739113 : ℚ) / 576460752303423488⟩, ⟨(-174664110373603 : ℚ) / 576460752303423488, (-152447659558431 : ℚ) / 576460752303423488⟩, ⟨(98132703187203 : ℚ) / 1152921504606846976, (77102001341517 : ℚ) / 576460752303423488⟩], ![⟨(1502172136631619 : ℚ) / 1152921504606846976, (892348488257197 : ℚ) / 576460752303423488⟩, ⟨(-2047153840990285 : ℚ) / 1152921504606846976, (-1761669982949559 : ℚ) / 1152921504606846976⟩, ⟨(934088494990389 : ℚ) / 1152921504606846976, (1228571071314063 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step70_accepted : step70.check = true := by
  apply step70.check_of_parts ABCFlow.N0ReturnTrace.Q0.step70_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
