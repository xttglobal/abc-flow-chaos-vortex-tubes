/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState128
import ABCFlow.N0ReturnData.Q1TangentState127
import ABCFlow.N0ReturnTrace.Q1Step127

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step127 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step127
  inputBox := box127
  outputBox := box128
  tubeBox := ![![⟨(299451795911115 : ℚ) / 576460752303423488, (307086060041249 : ℚ) / 576460752303423488⟩, ⟨(463786231266637 : ℚ) / 1152921504606846976, (14907647033033 : ℚ) / 36028797018963968⟩, ⟨(-172251733806283 : ℚ) / 288230376151711744, (-672814119068977 : ℚ) / 1152921504606846976⟩], ![⟨(2614282785552229 : ℚ) / 1152921504606846976, (2711721970809953 : ℚ) / 1152921504606846976⟩, ⟨(1062409099146517 : ℚ) / 576460752303423488, (2207929262200227 : ℚ) / 1152921504606846976⟩, ⟨(-3057551342685691 : ℚ) / 1152921504606846976, (-2952645608878153 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step127_accepted : step127.check = true := by
  apply step127.check_of_parts ABCFlow.N0ReturnTrace.Q1.step127_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
