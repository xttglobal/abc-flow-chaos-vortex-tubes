/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState91
import ABCFlow.Leg8Data.Q2TangentState90
import ABCFlow.Leg8Trace.Q2Step90

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step90 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step90
  inputBox := box90
  outputBox := box91
  tubeBox := ![![⟨(-47814527597133 : ℚ) / 576460752303423488, (-58492382307269 : ℚ) / 1152921504606846976⟩, ⟨(-860639369689481 : ℚ) / 1152921504606846976, (-760122904223845 : ℚ) / 1152921504606846976⟩, ⟨(-225312422142351 : ℚ) / 288230376151711744, (-402728441702623 : ℚ) / 576460752303423488⟩], ![⟨(-375750663912977 : ℚ) / 1152921504606846976, (-129706389597951 : ℚ) / 576460752303423488⟩, ⟨(-1485171525069993 : ℚ) / 576460752303423488, (-1311026090322489 : ℚ) / 576460752303423488⟩, ⟨(-2924384034717885 : ℚ) / 1152921504606846976, (-2580559634212111 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step90_accepted : step90.check = true := by
  apply step90.check_of_parts ABCFlow.Leg8Trace.Q2.step90_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
