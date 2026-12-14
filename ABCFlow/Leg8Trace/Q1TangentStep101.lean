/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState102
import ABCFlow.Leg8Data.Q1TangentState101
import ABCFlow.Leg8Trace.Q1Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-110757482974451 : ℚ) / 576460752303423488, (-23818907062857 : ℚ) / 144115188075855872⟩, ⟨(-528439852526403 : ℚ) / 576460752303423488, (-236818659341189 : ℚ) / 288230376151711744⟩, ⟨(-1128679633501439 : ℚ) / 1152921504606846976, (-1018376950079609 : ℚ) / 1152921504606846976⟩], ![⟨(-326611099130487 : ℚ) / 576460752303423488, (-267714742755305 : ℚ) / 576460752303423488⟩, ⟨(-3591536688091509 : ℚ) / 1152921504606846976, (-1602102937917561 : ℚ) / 576460752303423488⟩, ⟨(-1860472811757349 : ℚ) / 576460752303423488, (-1668201958824423 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg8Trace.Q1.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
