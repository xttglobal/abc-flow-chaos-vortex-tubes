/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1TangentState88
import ABCFlow.Leg3Data.Q1TangentState87
import ABCFlow.Leg3Trace.Q1Step87

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def step87 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q1.step87
  inputBox := box87
  outputBox := box88
  tubeBox := ![![⟨(2321045530689 : ℚ) / 576460752303423488, (13429819647117 : ℚ) / 576460752303423488⟩, ⟨(-120152099076075 : ℚ) / 288230376151711744, (-105304014529529 : ℚ) / 288230376151711744⟩, ⟨(-524377547776923 : ℚ) / 1152921504606846976, (-466861006476325 : ℚ) / 1152921504606846976⟩], ![⟨(-27613069776481 : ℚ) / 576460752303423488, (33114548264377 : ℚ) / 1152921504606846976⟩, ⟨(-2020839504822223 : ℚ) / 1152921504606846976, (-111238065303421 : ℚ) / 72057594037927936⟩, ⟨(-991479052202967 : ℚ) / 576460752303423488, (-1734132395793533 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step87_accepted : step87.check = true := by
  apply step87.check_of_parts ABCFlow.Leg3Trace.Q1.step87_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q1
