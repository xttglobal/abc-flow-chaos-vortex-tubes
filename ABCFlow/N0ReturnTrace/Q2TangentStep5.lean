/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState6
import ABCFlow.N0ReturnData.Q2TangentState5
import ABCFlow.N0ReturnTrace.Q2Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-615289321591 : ℚ) / 1152921504606846976, (-505047511393 : ℚ) / 1152921504606846976⟩, ⟨(-501678868653 : ℚ) / 288230376151711744, (-488143922055 : ℚ) / 288230376151711744⟩, ⟨(493086863519 : ℚ) / 576460752303423488, (569976420933 : ℚ) / 576460752303423488⟩], ![⟨(-365041359942247 : ℚ) / 1152921504606846976, (-351447224217047 : ℚ) / 1152921504606846976⟩, ⟨(-101480369859097 : ℚ) / 1152921504606846976, (-13726839259133 : ℚ) / 288230376151711744⟩, ⟨(-95558755485945 : ℚ) / 1152921504606846976, (-73873932611041 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.N0ReturnTrace.Q2.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
