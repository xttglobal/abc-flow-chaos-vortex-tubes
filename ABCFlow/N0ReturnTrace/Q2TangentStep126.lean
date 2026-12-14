/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState127
import ABCFlow.N0ReturnData.Q2TangentState126
import ABCFlow.N0ReturnTrace.Q2Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(276027086733857 : ℚ) / 576460752303423488, (38153830451607 : ℚ) / 72057594037927936⟩, ⟨(418484094563569 : ℚ) / 1152921504606846976, (14796025390093 : ℚ) / 36028797018963968⟩, ⟨(-171405584696759 : ℚ) / 288230376151711744, (-19621484188233 : ℚ) / 36028797018963968⟩], ![⟨(2416238809515599 : ℚ) / 1152921504606846976, (2703866729190471 : ℚ) / 1152921504606846976⟩, ⟨(1931847744004569 : ℚ) / 1152921504606846976, (549700331565409 : ℚ) / 288230376151711744⟩, ⟨(-3051540566432085 : ℚ) / 1152921504606846976, (-2756396911551647 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.N0ReturnTrace.Q2.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
