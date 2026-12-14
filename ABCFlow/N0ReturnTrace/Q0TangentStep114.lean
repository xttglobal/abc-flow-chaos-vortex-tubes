/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState115
import ABCFlow.N0ReturnData.Q0TangentState114
import ABCFlow.N0ReturnTrace.Q0Step114

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step114 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step114
  inputBox := box114
  outputBox := box115
  tubeBox := ![![⟨(41975972815233 : ℚ) / 576460752303423488, (103858508965823 : ℚ) / 1152921504606846976⟩, ⟨(-161780432453429 : ℚ) / 1152921504606846976, (-123032172290317 : ℚ) / 1152921504606846976⟩, ⟨(-8989626603023 : ℚ) / 36028797018963968, (-270760522369187 : ℚ) / 1152921504606846976⟩], ![⟨(414747354757237 : ℚ) / 1152921504606846976, (498499651026911 : ℚ) / 1152921504606846976⟩, ⟨(-273578611815309 : ℚ) / 576460752303423488, (-193595947602099 : ℚ) / 576460752303423488⟩, ⟨(-1079068312395015 : ℚ) / 1152921504606846976, (-512127237460571 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step114_accepted : step114.check = true := by
  apply step114.check_of_parts ABCFlow.N0ReturnTrace.Q0.step114_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
