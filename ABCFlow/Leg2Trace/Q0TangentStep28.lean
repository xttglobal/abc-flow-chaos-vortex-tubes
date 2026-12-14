/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState29
import ABCFlow.Leg2Data.Q0TangentState28
import ABCFlow.Leg2Trace.Q0Step28

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step28 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step28
  inputBox := box28
  outputBox := box29
  tubeBox := ![![⟨(3204261942353 : ℚ) / 576460752303423488, (7316225698067 : ℚ) / 1152921504606846976⟩, ⟨(-1919121202241 : ℚ) / 1152921504606846976, (-746245104715 : ℚ) / 576460752303423488⟩, ⟨(5410827009933 : ℚ) / 1152921504606846976, (6010025696751 : ℚ) / 1152921504606846976⟩], ![⟨(-1979453496153 : ℚ) / 576460752303423488, (4188434825047 : ℚ) / 1152921504606846976⟩, ⟨(-22847621894613 : ℚ) / 36028797018963968, (-710399128056277 : ℚ) / 1152921504606846976⟩, ⟨(-673149693671889 : ℚ) / 1152921504606846976, (-328326057732211 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step28_accepted : step28.check = true := by
  apply step28.check_of_parts ABCFlow.Leg2Trace.Q0.step28_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
