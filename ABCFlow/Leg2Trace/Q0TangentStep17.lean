/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState18
import ABCFlow.Leg2Data.Q0TangentState17
import ABCFlow.Leg2Trace.Q0Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(1559129584095 : ℚ) / 1152921504606846976, (896900955987 : ℚ) / 576460752303423488⟩, ⟨(-431777210117 : ℚ) / 1152921504606846976, (-351390781471 : ℚ) / 1152921504606846976⟩, ⟨(1899372748729 : ℚ) / 1152921504606846976, (1034594263903 : ℚ) / 576460752303423488⟩], ![⟨(-112545898770993 : ℚ) / 1152921504606846976, (-48265776497565 : ℚ) / 576460752303423488⟩, ⟨(-458524775145653 : ℚ) / 1152921504606846976, (-431163959612033 : ℚ) / 1152921504606846976⟩, ⟨(-425223603110623 : ℚ) / 1152921504606846976, (-397842524117815 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg2Trace.Q0.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
