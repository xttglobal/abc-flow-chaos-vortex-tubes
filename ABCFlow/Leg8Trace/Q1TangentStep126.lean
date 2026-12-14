/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState127
import ABCFlow.Leg8Data.Q1TangentState126
import ABCFlow.Leg8Trace.Q1Step126

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step126 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step126
  inputBox := box126
  outputBox := box127
  tubeBox := ![![⟨(583875510669239 : ℚ) / 1152921504606846976, (656295156372821 : ℚ) / 1152921504606846976⟩, ⟨(440822342245933 : ℚ) / 1152921504606846976, (254613412775019 : ℚ) / 576460752303423488⟩, ⟨(-368429465919469 : ℚ) / 576460752303423488, (-665344487976071 : ℚ) / 1152921504606846976⟩], ![⟨(2394601617932155 : ℚ) / 1152921504606846976, (681391629536241 : ℚ) / 288230376151711744⟩, ⟨(954134202448555 : ℚ) / 576460752303423488, (2216862045579145 : ℚ) / 1152921504606846976⟩, ⟨(-3074654766694203 : ℚ) / 1152921504606846976, (-2735439310385979 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step126_accepted : step126.check = true := by
  apply step126.check_of_parts ABCFlow.Leg8Trace.Q1.step126_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
