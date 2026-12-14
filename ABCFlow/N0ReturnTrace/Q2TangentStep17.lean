/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState18
import ABCFlow.N0ReturnData.Q2TangentState17
import ABCFlow.N0ReturnTrace.Q2Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(418854602635 : ℚ) / 288230376151711744, (963766185981 : ℚ) / 576460752303423488⟩, ⟨(-232257866699 : ℚ) / 576460752303423488, (-189053916695 : ℚ) / 576460752303423488⟩, ⟨(2040715472527 : ℚ) / 1152921504606846976, (2223136418229 : ℚ) / 1152921504606846976⟩], ![⟨(-112464090158213 : ℚ) / 1152921504606846976, (-96444357237643 : ℚ) / 1152921504606846976⟩, ⟨(-458694178279375 : ℚ) / 1152921504606846976, (-431293974506517 : ℚ) / 1152921504606846976⟩, ⟨(-106360155354937 : ℚ) / 288230376151711744, (-398041314255479 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.N0ReturnTrace.Q2.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
