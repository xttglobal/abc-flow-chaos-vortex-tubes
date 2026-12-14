/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState18
import ABCFlow.Leg8Data.Q1TangentState17
import ABCFlow.Leg8Trace.Q1Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(444861477091 : ℚ) / 288230376151711744, (2047054196269 : ℚ) / 1152921504606846976⟩, ⟨(-31086660893 : ℚ) / 72057594037927936, (-202793652399 : ℚ) / 576460752303423488⟩, ⟨(1082487004815 : ℚ) / 576460752303423488, (2358401643275 : ℚ) / 1152921504606846976⟩], ![⟨(-112405652612235 : ℚ) / 1152921504606846976, (-12050381274923 : ℚ) / 144115188075855872⟩, ⟨(-459331081380801 : ℚ) / 1152921504606846976, (-431758526620757 : ℚ) / 1152921504606846976⟩, ⟨(-213350735412967 : ℚ) / 576460752303423488, (-399200891248919 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg8Trace.Q1.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
