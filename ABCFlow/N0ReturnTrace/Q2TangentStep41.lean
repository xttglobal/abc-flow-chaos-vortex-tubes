/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2TangentState42
import ABCFlow.N0ReturnData.Q2TangentState41
import ABCFlow.N0ReturnTrace.Q2Step41

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def step41 : QuadraticTangentStepCertificate where
  position := ABCFlow.N0ReturnTrace.Q2.step41
  inputBox := box41
  outputBox := box42
  tubeBox := ![![⟨(22100318571085 : ℚ) / 576460752303423488, (51588929122221 : ℚ) / 1152921504606846976⟩, ⟨(-31330252296803 : ℚ) / 1152921504606846976, (-25909218725491 : ℚ) / 1152921504606846976⟩, ⟨(15106406736363 : ℚ) / 576460752303423488, (35309477453141 : ℚ) / 1152921504606846976⟩], ![⟨(214957397516571 : ℚ) / 1152921504606846976, (128024929861899 : ℚ) / 576460752303423488⟩, ⟨(-825269850214579 : ℚ) / 1152921504606846976, (-407391602020673 : ℚ) / 576460752303423488⟩, ⟨(-489890399664545 : ℚ) / 1152921504606846976, (-27323002972571 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step41_accepted : step41.check = true := by
  apply step41.check_of_parts ABCFlow.N0ReturnTrace.Q2.step41_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.N0ReturnTangent.Q2
