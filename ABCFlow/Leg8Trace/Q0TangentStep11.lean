/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState12
import ABCFlow.Leg8Data.Q0TangentState11
import ABCFlow.Leg8Trace.Q0Step11

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step11 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step11
  inputBox := box11
  outputBox := box12
  tubeBox := ![![⟨(203780725629 : ℚ) / 576460752303423488, (625960161029 : ℚ) / 1152921504606846976⟩, ⟨(-328041237613 : ℚ) / 288230376151711744, (-563972156077 : ℚ) / 576460752303423488⟩, ⟨(1495052908209 : ℚ) / 1152921504606846976, (1556871041411 : ℚ) / 1152921504606846976⟩], ![⟨(-117650518517135 : ℚ) / 576460752303423488, (-209221883562507 : ℚ) / 1152921504606846976⟩, ⟨(-297946121244441 : ℚ) / 1152921504606846976, (-134523692117191 : ℚ) / 576460752303423488⟩, ⟨(-65187046421605 : ℚ) / 288230376151711744, (-231936268579713 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step11_accepted : step11.check = true := by
  apply step11.check_of_parts ABCFlow.Leg8Trace.Q0.step11_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
