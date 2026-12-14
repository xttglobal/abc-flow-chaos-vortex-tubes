/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState77
import ABCFlow.Leg8Data.Q2TangentState76
import ABCFlow.Leg8Trace.Q2Step76

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step76 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step76
  inputBox := box76
  outputBox := box77
  tubeBox := ![![⟨(186178078784313 : ℚ) / 1152921504606846976, (206650440306011 : ℚ) / 1152921504606846976⟩, ⟨(-233425935202397 : ℚ) / 1152921504606846976, (-111706067614827 : ℚ) / 576460752303423488⟩, ⟨(-4378660393907 : ℚ) / 36028797018963968, (-50903408660755 : ℚ) / 576460752303423488⟩], ![⟨(681679624065269 : ℚ) / 1152921504606846976, (400018633556273 : ℚ) / 576460752303423488⟩, ⟨(-566539638248351 : ℚ) / 576460752303423488, (-520763112018871 : ℚ) / 576460752303423488⟩, ⟨(-22975469917159 : ℚ) / 144115188075855872, (-13427157732265 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step76_accepted : step76.check = true := by
  apply step76.check_of_parts ABCFlow.Leg8Trace.Q2.step76_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
