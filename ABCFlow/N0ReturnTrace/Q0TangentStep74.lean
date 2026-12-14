/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState75
import ABCFlow.N0ReturnData.Q0TangentState74
import ABCFlow.N0ReturnTrace.Q0Step74

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step74 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step74
  inputBox := box74
  outputBox := box75
  tubeBox := ![![⟨(50945256897277 : ℚ) / 288230376151711744, (229530670218225 : ℚ) / 1152921504606846976⟩, ⟨(-118778822064233 : ℚ) / 576460752303423488, (-217870592596899 : ℚ) / 1152921504606846976⟩, ⟨(-66699291313699 : ℚ) / 1152921504606846976, (-26430482672047 : ℚ) / 1152921504606846976⟩], ![⟨(426393183987845 : ℚ) / 576460752303423488, (31567888900049 : ℚ) / 36028797018963968⟩, ⟨(-1293933664334269 : ℚ) / 1152921504606846976, (-1148250126052355 : ℚ) / 1152921504606846976⟩, ⟨(28992876198257 : ℚ) / 288230376151711744, (314236160533743 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step74_accepted : step74.check = true := by
  apply step74.check_of_parts ABCFlow.N0ReturnTrace.Q0.step74_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
