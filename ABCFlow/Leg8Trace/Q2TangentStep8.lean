/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState9
import ABCFlow.Leg8Data.Q2TangentState8
import ABCFlow.Leg8Trace.Q2Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-213954658627 : ℚ) / 1152921504606846976, (-14487303903 : ℚ) / 1152921504606846976⟩, ⟨(-229596589725 : ℚ) / 144115188075855872, (-1666533189697 : ℚ) / 1152921504606846976⟩, ⟨(671239644707 : ℚ) / 576460752303423488, (352132820773 : ℚ) / 288230376151711744⟩], ![⟨(-311121839350239 : ℚ) / 1152921504606846976, (-285986362879193 : ℚ) / 1152921504606846976⟩, ⟨(-211581480351651 : ℚ) / 1152921504606846976, (-43711440698123 : ℚ) / 288230376151711744⟩, ⟨(-175137630229147 : ℚ) / 1152921504606846976, (-36734887678917 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg8Trace.Q2.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
