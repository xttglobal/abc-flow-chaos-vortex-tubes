/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState61
import ABCFlow.Leg8Data.Q1TangentState60
import ABCFlow.Leg8Trace.Q1Step60

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step60 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step60
  inputBox := box60
  outputBox := box61
  tubeBox := ![![⟨(345301664656775 : ℚ) / 576460752303423488, (185272694374551 : ℚ) / 288230376151711744⟩, ⟨(-169980541842281 : ℚ) / 288230376151711744, (-156311118178831 : ℚ) / 288230376151711744⟩, ⟨(532162527576453 : ℚ) / 1152921504606846976, (4464622351093 : ℚ) / 9007199254740992⟩], ![⟨(3558362607302633 : ℚ) / 1152921504606846976, (239221724564485 : ℚ) / 72057594037927936⟩, ⟨(-3941767177485137 : ℚ) / 1152921504606846976, (-3654460400042593 : ℚ) / 1152921504606846976⟩, ⟨(2847891924482829 : ℚ) / 1152921504606846976, (3110815814912431 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step60_accepted : step60.check = true := by
  apply step60.check_of_parts ABCFlow.Leg8Trace.Q1.step60_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
