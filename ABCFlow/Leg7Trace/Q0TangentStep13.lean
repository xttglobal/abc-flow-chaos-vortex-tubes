/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState14
import ABCFlow.Leg7Data.Q0TangentState13
import ABCFlow.Leg7Trace.Q0Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(796300283475 : ℚ) / 1152921504606846976, (62937874725 : ℚ) / 72057594037927936⟩, ⟨(-960562665761 : ℚ) / 1152921504606846976, (-402823093191 : ℚ) / 576460752303423488⟩, ⟨(764869268809 : ℚ) / 576460752303423488, (1620062504743 : ℚ) / 1152921504606846976⟩], ![⟨(-92974128684763 : ℚ) / 576460752303423488, (-162736480659383 : ℚ) / 1152921504606846976⟩, ⟨(-351422673311363 : ℚ) / 1152921504606846976, (-161748619764219 : ℚ) / 576460752303423488⟩, ⟨(-325964446389977 : ℚ) / 1152921504606846976, (-148689003015597 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg7Trace.Q0.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
