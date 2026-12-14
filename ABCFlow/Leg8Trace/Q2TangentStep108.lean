/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState109
import ABCFlow.Leg8Data.Q2TangentState108
import ABCFlow.Leg8Trace.Q2Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-6509710117635 : ℚ) / 288230376151711744, (-468421451495 : ℚ) / 576460752303423488⟩, ⟨(-457589092128667 : ℚ) / 1152921504606846976, (-194989705142375 : ℚ) / 576460752303423488⟩, ⟨(-517523392305751 : ℚ) / 1152921504606846976, (-450201513948657 : ℚ) / 1152921504606846976⟩], ![⟨(26249732549859 : ℚ) / 1152921504606846976, (56766781713695 : ℚ) / 576460752303423488⟩, ⟨(-785765600253355 : ℚ) / 576460752303423488, (-332181029507217 : ℚ) / 288230376151711744⟩, ⟨(-864016974255289 : ℚ) / 576460752303423488, (-1498901824892269 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg8Trace.Q2.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
