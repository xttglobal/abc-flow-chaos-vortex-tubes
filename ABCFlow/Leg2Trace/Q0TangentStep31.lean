/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState32
import ABCFlow.Leg2Data.Q0TangentState31
import ABCFlow.Leg2Trace.Q0Step31

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step31 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step31
  inputBox := box31
  outputBox := box32
  tubeBox := ![![⟨(9580930709053 : ℚ) / 1152921504606846976, (11001611510891 : ℚ) / 1152921504606846976⟩, ⟨(-1941739466565 : ℚ) / 576460752303423488, (-3090912461163 : ℚ) / 1152921504606846976⟩, ⟨(7469923622271 : ℚ) / 1152921504606846976, (4186413827681 : ℚ) / 576460752303423488⟩], ![⟨(21625078274805 : ℚ) / 1152921504606846976, (991793536443 : ℚ) / 36028797018963968⟩, ⟨(-772688577618369 : ℚ) / 1152921504606846976, (-379181605163457 : ℚ) / 576460752303423488⟩, ⟨(-43259499371001 : ℚ) / 72057594037927936, (-685400105183131 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step31_accepted : step31.check = true := by
  apply step31.check_of_parts ABCFlow.Leg2Trace.Q0.step31_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
