/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1TangentState119
import ABCFlow.N0ReturnData.Q1TangentState118
import ABCFlow.N0ReturnTrace.Q1Step118

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def step118 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q1.step118
  inputBox := box118
  outputBox := box119
  tubeBox := ![![⟨(5157458867835 : ℚ) / 36028797018963968, (98502078773053 : ℚ) / 576460752303423488⟩, ⟨(-19467966493567 : ℚ) / 1152921504606846976, (23819130143467 : ℚ) / 1152921504606846976⟩, ⟨(-306312895351769 : ℚ) / 1152921504606846976, (-284942081845265 : ℚ) / 1152921504606846976⟩], ![⟨(739629427992875 : ℚ) / 1152921504606846976, (442618283737053 : ℚ) / 576460752303423488⟩, ⟨(8200361831643 : ℚ) / 288230376151711744, (27801299277877 : ℚ) / 144115188075855872⟩, ⟨(-1265659002399991 : ℚ) / 1152921504606846976, (-1143736974133441 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step118_accepted : step118.check = true := by
  apply step118.check_of_parts ABCFlow.N0ReturnTrace.Q1.step118_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q1
