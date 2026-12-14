/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState111
import ABCFlow.Leg8Data.Q3TangentState110
import ABCFlow.Leg8Trace.Q3Step110

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step110 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step110
  inputBox := box110
  outputBox := box111
  tubeBox := ![![⟨(7942432465291 : ℚ) / 576460752303423488, (2328722118003 : ℚ) / 72057594037927936⟩, ⟨(-348882788869361 : ℚ) / 1152921504606846976, (-147173480257593 : ℚ) / 576460752303423488⟩, ⟨(-208978559742825 : ℚ) / 576460752303423488, (-369149714019313 : ℚ) / 1152921504606846976⟩], ![⟨(10479178729123 : ℚ) / 72057594037927936, (242273222818679 : ℚ) / 1152921504606846976⟩, ⟨(-1197026835083147 : ℚ) / 1152921504606846976, (-996580845141027 : ℚ) / 1152921504606846976⟩, ⟨(-1417335545791283 : ℚ) / 1152921504606846976, (-1252402042965029 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step110_accepted : step110.check = true := by
  apply step110.check_of_parts ABCFlow.Leg8Trace.Q3.step110_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
