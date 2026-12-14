/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState15
import ABCFlow.Leg2Data.Q1TangentState14
import ABCFlow.Leg2Trace.Q1Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(29204331337 : ℚ) / 36028797018963968, (141714391011 : ℚ) / 144115188075855872⟩, ⟨(-180616461219 : ℚ) / 288230376151711744, (-147866087033 : ℚ) / 288230376151711744⟩, ⟨(1519715914765 : ℚ) / 1152921504606846976, (50805534313 : ℚ) / 36028797018963968⟩], ![⟨(-41513387865971 : ℚ) / 288230376151711744, (-36109315340365 : ℚ) / 288230376151711744⟩, ⟨(-94369506226599 : ℚ) / 288230376151711744, (-350862823204537 : ℚ) / 1152921504606846976⟩, ⟨(-343453937715171 : ℚ) / 1152921504606846976, (-315553117117543 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg2Trace.Q1.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
