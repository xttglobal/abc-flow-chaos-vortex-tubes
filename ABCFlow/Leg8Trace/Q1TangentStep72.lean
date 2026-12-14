/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState73
import ABCFlow.Leg8Data.Q1TangentState72
import ABCFlow.Leg8Trace.Q1Step72

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step72 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step72
  inputBox := box72
  outputBox := box73
  tubeBox := ![![⟨(270800322224283 : ℚ) / 1152921504606846976, (309780687008095 : ℚ) / 1152921504606846976⟩, ⟨(-306173203121677 : ℚ) / 1152921504606846976, (-135508493417085 : ℚ) / 576460752303423488⟩, ⟨(7295723285933 : ℚ) / 576460752303423488, (16585268779207 : ℚ) / 288230376151711744⟩], ![⟨(289451351798769 : ℚ) / 288230376151711744, (1380245694874431 : ℚ) / 1152921504606846976⟩, ⟨(-1647137618641503 : ℚ) / 1152921504606846976, (-1426084394417285 : ℚ) / 1152921504606846976⟩, ⟨(511092514086169 : ℚ) / 1152921504606846976, (190374931740639 : ℚ) / 288230376151711744⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step72_accepted : step72.check = true := by
  apply step72.check_of_parts ABCFlow.Leg8Trace.Q1.step72_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
