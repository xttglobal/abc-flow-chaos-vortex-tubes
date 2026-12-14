/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState14
import ABCFlow.Leg7Data.Q2TangentState13
import ABCFlow.Leg7Trace.Q2Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(796208018753 : ℚ) / 1152921504606846976, (1006866832699 : ℚ) / 1152921504606846976⟩, ⟨(-240202455503 : ℚ) / 288230376151711744, (-805931434687 : ℚ) / 1152921504606846976⟩, ⟨(382330524543 : ℚ) / 288230376151711744, (1619590407143 : ℚ) / 1152921504606846976⟩], ![⟨(-185897120384601 : ℚ) / 1152921504606846976, (-162683231965683 : ℚ) / 1152921504606846976⟩, ⟨(-87862967441465 : ℚ) / 288230376151711744, (-161757057947087 : ℚ) / 576460752303423488⟩, ⟨(-81518634927007 : ℚ) / 288230376151711744, (-297484458707183 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg7Trace.Q2.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
