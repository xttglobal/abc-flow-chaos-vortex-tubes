/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState5
import ABCFlow.Leg8Data.Q1TangentState4
import ABCFlow.Leg8Trace.Q1Step4

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step4 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step4
  inputBox := box4
  outputBox := box5
  tubeBox := ![![⟨(-739930968689 : ℚ) / 1152921504606846976, (-327744601871 : ℚ) / 576460752303423488⟩, ⟨(-1078979539305 : ℚ) / 576460752303423488, (-529665912705 : ℚ) / 288230376151711744⟩, ⟨(885985058405 : ℚ) / 1152921504606846976, (271006928903 : ℚ) / 288230376151711744⟩], ![⟨(-93342168311531 : ℚ) / 288230376151711744, (-364730789023345 : ℚ) / 1152921504606846976⟩, ⟨(-57041602686067 : ℚ) / 1152921504606846976, (-4413980388671 : ℚ) / 576460752303423488⟩, ⟨(-9314966095391 : ℚ) / 144115188075855872, (-55673926738141 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step4_accepted : step4.check = true := by
  apply step4.check_of_parts ABCFlow.Leg8Trace.Q1.step4_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
