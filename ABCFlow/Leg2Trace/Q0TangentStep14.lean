/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState15
import ABCFlow.Leg2Data.Q0TangentState14
import ABCFlow.Leg2Trace.Q0Step14

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step14 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step14
  inputBox := box14
  outputBox := box15
  tubeBox := ![![⟨(934596786599 : ℚ) / 1152921504606846976, (283449721277 : ℚ) / 288230376151711744⟩, ⟨(-722341124651 : ℚ) / 1152921504606846976, (-591324959269 : ℚ) / 1152921504606846976⟩, ⟨(759962764405 : ℚ) / 576460752303423488, (406503453529 : ℚ) / 288230376151711744⟩], ![⟨(-41519933526523 : ℚ) / 288230376151711744, (-144464474098155 : ℚ) / 1152921504606846976⟩, ⟨(-188726171611761 : ℚ) / 576460752303423488, (-175423202302281 : ℚ) / 576460752303423488⟩, ⟨(-343393415495435 : ℚ) / 1152921504606846976, (-157747721876589 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step14_accepted : step14.check = true := by
  apply step14.check_of_parts ABCFlow.Leg2Trace.Q0.step14_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
