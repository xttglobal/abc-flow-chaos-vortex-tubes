/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState84
import ABCFlow.Leg3Data.Q0TangentState83
import ABCFlow.Leg3Trace.Q0Step83

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step83 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step83
  inputBox := box83
  outputBox := box84
  tubeBox := ![![⟨(75710017378173 : ℚ) / 1152921504606846976, (88863512252953 : ℚ) / 1152921504606846976⟩, ⟨(-18202223249047 : ℚ) / 72057594037927936, (-260499459810707 : ℚ) / 1152921504606846976⟩, ⟨(-331314936158675 : ℚ) / 1152921504606846976, (-147055815357851 : ℚ) / 576460752303423488⟩], ![⟨(234534311853455 : ℚ) / 1152921504606846976, (297814925387097 : ℚ) / 1152921504606846976⟩, ⟨(-646384788858487 : ℚ) / 576460752303423488, (-73557894191775 : ℚ) / 72057594037927936⟩, ⟨(-584884690891097 : ℚ) / 576460752303423488, (-1003203736236649 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step83_accepted : step83.check = true := by
  apply step83.check_of_parts ABCFlow.Leg3Trace.Q0.step83_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
