/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState113
import ABCFlow.N0ReturnData.Q1TangentState112
import ABCFlow.N0ReturnTrace.Q1Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(51129294765775 : ℚ) / 1152921504606846976, (69236883629533 : ℚ) / 1152921504606846976⟩, ⟨(-117701532280435 : ℚ) / 576460752303423488, (-3016165172227 : ℚ) / 18014398509481984⟩, ⟨(-322585609141217 : ℚ) / 1152921504606846976, (-146508956479353 : ℚ) / 576460752303423488⟩], ![⟨(295199209911275 : ℚ) / 1152921504606846976, (45691714015925 : ℚ) / 144115188075855872⟩, ⟨(-836327612521487 : ℚ) / 1152921504606846976, (-10421329739697 : ℚ) / 18014398509481984⟩, ⟨(-1178356390690583 : ℚ) / 1152921504606846976, (-134481217336267 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.N0ReturnTrace.Q1.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
