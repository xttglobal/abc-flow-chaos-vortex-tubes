/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2TangentState79
import ABCFlow.Leg3Data.Q2TangentState78
import ABCFlow.Leg3Trace.Q2Step78

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def step78 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q2.step78
  inputBox := box78
  outputBox := box79
  tubeBox := ![![⟨(32566430514141 : ℚ) / 288230376151711744, (142938728362039 : ℚ) / 1152921504606846976⟩, ⟨(-96254672746705 : ℚ) / 576460752303423488, (-186466925740353 : ℚ) / 1152921504606846976⟩, ⟨(-42610736385879 : ℚ) / 288230376151711744, (-70629667599705 : ℚ) / 576460752303423488⟩], ![⟨(526327499300463 : ℚ) / 1152921504606846976, (612663371868175 : ℚ) / 1152921504606846976⟩, ⟨(-1023796791396173 : ℚ) / 1152921504606846976, (-984216976047669 : ℚ) / 1152921504606846976⟩, ⟨(-456190917587681 : ℚ) / 1152921504606846976, (-307026267351199 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step78_accepted : step78.check = true := by
  apply step78.check_of_parts ABCFlow.Leg3Trace.Q2.step78_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q2
