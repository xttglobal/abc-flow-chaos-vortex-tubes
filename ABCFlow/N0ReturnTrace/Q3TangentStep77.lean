/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3TangentState78
import ABCFlow.N0ReturnData.Q3TangentState77
import ABCFlow.N0ReturnTrace.Q3Step77

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def step77 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q3.step77
  inputBox := box77
  outputBox := box78
  tubeBox := ![![⟨(4965837000521 : ℚ) / 36028797018963968, (43778724942961 : ℚ) / 288230376151711744⟩, ⟨(-106864947513203 : ℚ) / 576460752303423488, (-210093460815189 : ℚ) / 1152921504606846976⟩, ⟨(-82937445453679 : ℚ) / 576460752303423488, (-131886908309469 : ℚ) / 1152921504606846976⟩], ![⟨(592218535144391 : ℚ) / 1152921504606846976, (691340383746385 : ℚ) / 1152921504606846976⟩, ⟨(-265794870454643 : ℚ) / 288230376151711744, (-500763100675987 : ℚ) / 576460752303423488⟩, ⟨(-341180277792801 : ℚ) / 1152921504606846976, (-183791286156225 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step77_accepted : step77.check = true := by
  apply step77.check_of_parts ABCFlow.N0ReturnTrace.Q3.step77_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q3
