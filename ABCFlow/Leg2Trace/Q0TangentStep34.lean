/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState35
import ABCFlow.Leg2Data.Q0TangentState34
import ABCFlow.Leg2Trace.Q0Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(3643152312617 : ℚ) / 288230376151711744, (8414220141441 : ℚ) / 576460752303423488⟩, ⟨(-7403927718641 : ℚ) / 1152921504606846976, (-187462830555 : ℚ) / 36028797018963968⟩, ⟨(10630987079945 : ℚ) / 1152921504606846976, (3015591700687 : ℚ) / 288230376151711744⟩], ![⟨(858888540953 : ℚ) / 18014398509481984, (69288980011485 : ℚ) / 1152921504606846976⟩, ⟨(-12405344513383 : ℚ) / 18014398509481984, (-393113855454409 : ℚ) / 576460752303423488⟩, ⟨(-681712621542237 : ℚ) / 1152921504606846976, (-669989413088939 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg2Trace.Q0.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
