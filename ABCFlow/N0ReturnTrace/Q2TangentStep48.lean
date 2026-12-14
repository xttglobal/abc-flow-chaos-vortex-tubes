/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState49
import ABCFlow.N0ReturnData.Q2TangentState48
import ABCFlow.N0ReturnTrace.Q2Step48

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step48 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step48
  inputBox := box48
  outputBox := box49
  tubeBox := ![![⟨(132382956380971 : ℚ) / 1152921504606846976, (4850760239733 : ℚ) / 36028797018963968⟩, ⟨(-57163505289203 : ℚ) / 576460752303423488, (-47611947538743 : ℚ) / 576460752303423488⟩, ⟨(94349098676415 : ℚ) / 1152921504606846976, (111712319999399 : ℚ) / 1152921504606846976⟩], ![⟨(174791312680751 : ℚ) / 288230376151711744, (413484744593321 : ℚ) / 576460752303423488⟩, ⟨(-283613780306213 : ℚ) / 288230376151711744, (-1046588307447127 : ℚ) / 1152921504606846976⟩, ⟨(36514065502789 : ℚ) / 576460752303423488, (102722631730441 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step48_accepted : step48.check = true := by
  apply step48.check_of_parts ABCFlow.N0ReturnTrace.Q2.step48_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
