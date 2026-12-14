/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1TangentState73
import ABCFlow.Leg4Data.Q1TangentState72
import ABCFlow.Leg4Trace.Q1Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg4Trace.Q1.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(278069136025665 : ℚ) / 1152921504606846976, (320468874637759 : ℚ) / 1152921504606846976⟩, ⟨(-157927803238967 : ℚ) / 576460752303423488, (-17254893078179 : ℚ) / 72057594037927936⟩, ⟨(4438600771699 : ℚ) / 72057594037927936, (123340121395263 : ℚ) / 1152921504606846976⟩], ![⟨(1302943755872569 : ℚ) / 1152921504606846976, (777967084210313 : ℚ) / 576460752303423488⟩, ⟨(-1801345905460251 : ℚ) / 1152921504606846976, (-772943417912967 : ℚ) / 576460752303423488⟩, ⟨(770139603806519 : ℚ) / 1152921504606846976, (130129534072681 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg4Trace.Q1.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg4Tangent.Q1
