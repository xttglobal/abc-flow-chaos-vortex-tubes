/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0TangentState81
import ABCFlow.Leg4Data.Q0TangentState80
import ABCFlow.Leg4Trace.Q0Step80

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def step80 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q0.step80
  inputBox := box80
  outputBox := box81
  tubeBox := ![![⟨(133785808979197 : ℚ) / 1152921504606846976, (146176426559477 : ℚ) / 1152921504606846976⟩, ⟨(-108905321757621 : ℚ) / 576460752303423488, (-51960886108429 : ℚ) / 288230376151711744⟩, ⟨(-207595313546103 : ℚ) / 1152921504606846976, (-175588522571597 : ℚ) / 1152921504606846976⟩], ![⟨(453023504906207 : ℚ) / 1152921504606846976, (526275443716583 : ℚ) / 1152921504606846976⟩, ⟨(-471467797978869 : ℚ) / 576460752303423488, (-114880310132475 : ℚ) / 144115188075855872⟩, ⟨(-252854946251115 : ℚ) / 576460752303423488, (-368260499269679 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step80_accepted : step80.check = true := by
  apply step80.check_of_parts ABCFlow.Leg4Trace.Q0.step80_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q0
