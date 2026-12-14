/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q1TangentState76
import ABCFlow.Leg2Data.Q1TangentState75
import ABCFlow.Leg2Trace.Q1Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q1

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q1.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(173952424572521 : ℚ) / 1152921504606846976, (97167651382367 : ℚ) / 576460752303423488⟩, ⟨(-52279631041065 : ℚ) / 288230376151711744, (-97995699157899 : ℚ) / 576460752303423488⟩, ⟨(-93664779127037 : ℚ) / 1152921504606846976, (-58709756781313 : ℚ) / 1152921504606846976⟩], ![⟨(752176513668585 : ℚ) / 1152921504606846976, (443233519881595 : ℚ) / 576460752303423488⟩, ⟨(-1189637672000253 : ℚ) / 1152921504606846976, (-1074047127894767 : ℚ) / 1152921504606846976⟩, ⟨(-43074678948065 : ℚ) / 1152921504606846976, (68718062726323 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg2Trace.Q1.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q1
