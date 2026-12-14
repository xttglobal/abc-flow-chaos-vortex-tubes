/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0TangentState113
import ABCFlow.N0ReturnData.Q0TangentState112
import ABCFlow.N0ReturnTrace.Q0Step112

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def step112 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q0.step112
  inputBox := box112
  outputBox := box113
  tubeBox := ![![⟨(25616959864627 : ℚ) / 576460752303423488, (69319391762821 : ℚ) / 1152921504606846976⟩, ⟨(-234829611280949 : ℚ) / 1152921504606846976, (-96267498354383 : ℚ) / 576460752303423488⟩, ⟨(-80520500665577 : ℚ) / 288230376151711744, (-146306645991847 : ℚ) / 576460752303423488⟩], ![⟨(9210641089433 : ℚ) / 36028797018963968, (364772893106027 : ℚ) / 1152921504606846976⟩, ⟨(-830782113718929 : ℚ) / 1152921504606846976, (-662306166886255 : ℚ) / 1152921504606846976⟩, ⟨(-1172076053590583 : ℚ) / 1152921504606846976, (-1070376113981695 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step112_accepted : step112.check = true := by
  apply step112.check_of_parts ABCFlow.N0ReturnTrace.Q0.step112_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q0
