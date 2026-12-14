/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState11
import ABCFlow.Leg8Data.Q2TangentState10
import ABCFlow.Leg8Trace.Q2Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(192144666235 : ℚ) / 1152921504606846976, (408740588129 : ℚ) / 1152921504606846976⟩, ⟨(-1491250515909 : ℚ) / 1152921504606846976, (-653201000767 : ℚ) / 576460752303423488⟩, ⟨(722599759115 : ℚ) / 576460752303423488, (1495101886873 : ℚ) / 1152921504606846976⟩], ![⟨(-260642558849153 : ℚ) / 1152921504606846976, (-117212906712845 : ℚ) / 576460752303423488⟩, ⟨(-135322782946193 : ℚ) / 576460752303423488, (-234184650253 : ℚ) / 1125899906842624⟩, ⟨(-232297503434511 : ℚ) / 1152921504606846976, (-203429413735505 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg8Trace.Q2.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
