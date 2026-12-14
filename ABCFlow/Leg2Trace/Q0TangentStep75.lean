/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState76
import ABCFlow.Leg2Data.Q0TangentState75
import ABCFlow.Leg2Trace.Q0Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(86832825890499 : ℚ) / 576460752303423488, (96998873489411 : ℚ) / 576460752303423488⟩, ⟨(-815756814247 : ℚ) / 4503599627370496, (-6117698981967 : ℚ) / 36028797018963968⟩, ⟨(-46930050565965 : ℚ) / 576460752303423488, (-29479686729593 : ℚ) / 576460752303423488⟩], ![⟨(748034476812907 : ℚ) / 1152921504606846976, (881690796481743 : ℚ) / 1152921504606846976⟩, ⟨(-1184566743850995 : ℚ) / 1152921504606846976, (-267386149522723 : ℚ) / 288230376151711744⟩, ⟨(-42918614792449 : ℚ) / 1152921504606846976, (136744475058611 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg2Trace.Q0.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
