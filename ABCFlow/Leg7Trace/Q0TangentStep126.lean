/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState127
import ABCFlow.Leg7Data.Q0TangentState126
import ABCFlow.Leg7Trace.Q0Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(528610707686635 : ℚ) / 1152921504606846976, (625337426744541 : ℚ) / 1152921504606846976⟩, ⟨(378272067100041 : ℚ) / 1152921504606846976, (472836577034671 : ℚ) / 1152921504606846976⟩, ⟨(-177995928267063 : ℚ) / 288230376151711744, (-615906191250619 : ℚ) / 1152921504606846976⟩], ![⟨(2243319039896343 : ℚ) / 1152921504606846976, (1347269866150543 : ℚ) / 576460752303423488⟩, ⟨(427020622893903 : ℚ) / 288230376151711744, (2143082445486397 : ℚ) / 1152921504606846976⟩, ⟨(-767213811108329 : ℚ) / 288230376151711744, (-1300811078323845 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg7Trace.Q0.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
