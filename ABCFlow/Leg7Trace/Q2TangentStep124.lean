/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2TangentState125
import ABCFlow.Leg7Data.Q2TangentState124
import ABCFlow.Leg7Trace.Q2Step124

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def step124 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q2.step124
  inputBox := box124
  outputBox := box125
  tubeBox := ![![⟨(195989496822549 : ℚ) / 576460752303423488, (467952698190641 : ℚ) / 1152921504606846976⟩, ⟨(233198737813329 : ℚ) / 1152921504606846976, (313255161055555 : ℚ) / 1152921504606846976⟩, ⟨(-280488870724751 : ℚ) / 576460752303423488, (-485705110739589 : ℚ) / 1152921504606846976⟩], ![⟨(1679767866125495 : ℚ) / 1152921504606846976, (2033227434959393 : ℚ) / 1152921504606846976⟩, ⟨(550667838508905 : ℚ) / 576460752303423488, (1466019831126797 : ℚ) / 1152921504606846976⟩, ⟨(-75296949363407 : ℚ) / 36028797018963968, (-2037362682944309 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step124_accepted : step124.check = true := by
  apply step124.check_of_parts ABCFlow.Leg7Trace.Q2.step124_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q2
