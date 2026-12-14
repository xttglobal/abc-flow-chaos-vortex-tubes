/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState86
import ABCFlow.Leg6Data.Q0TangentState85
import ABCFlow.Leg6Trace.Q0Step85

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step85 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step85
  inputBox := box85
  outputBox := box86
  tubeBox := ![![⟨(-968677492061 : ℚ) / 72057594037927936, (-7276229044295 : ℚ) / 576460752303423488⟩, ⟨(-59668913901251 : ℚ) / 1152921504606846976, (-59248671402263 : ℚ) / 1152921504606846976⟩, ⟨(-1718405012253 : ℚ) / 36028797018963968, (-25381275441547 : ℚ) / 576460752303423488⟩], ![⟨(-48356719395435 : ℚ) / 1152921504606846976, (-31126258124889 : ℚ) / 1152921504606846976⟩, ⟨(-913948931019911 : ℚ) / 1152921504606846976, (-891209261449143 : ℚ) / 1152921504606846976⟩, ⟨(-773738123358517 : ℚ) / 1152921504606846976, (-181149152063487 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step85_accepted : step85.check = true := by
  apply step85.check_of_parts ABCFlow.Leg6Trace.Q0.step85_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
