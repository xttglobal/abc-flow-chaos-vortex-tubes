/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3TangentState110
import ABCFlow.Leg8Data.Q3TangentState109
import ABCFlow.Leg8Trace.Q3Step109

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def step109 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q3.step109
  inputBox := box109
  outputBox := box110
  tubeBox := ![![⟨(-2174985658953 : ℚ) / 576460752303423488, (18729581864019 : ℚ) / 1152921504606846976⟩, ⟨(-400803922990423 : ℚ) / 1152921504606846976, (-340221027939163 : ℚ) / 1152921504606846976⟩, ⟨(-463851487781921 : ℚ) / 1152921504606846976, (-203017649894647 : ℚ) / 576460752303423488⟩], ![⟨(49650195820329 : ℚ) / 576460752303423488, (179621570580875 : ℚ) / 1152921504606846976⟩, ⟨(-1379837110996521 : ℚ) / 1152921504606846976, (-1159476725829563 : ℚ) / 1152921504606846976⟩, ⟨(-781307932607003 : ℚ) / 576460752303423488, (-10671640373887 : ℚ) / 9007199254740992⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step109_accepted : step109.check = true := by
  apply step109.check_of_parts ABCFlow.Leg8Trace.Q3.step109_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q3
