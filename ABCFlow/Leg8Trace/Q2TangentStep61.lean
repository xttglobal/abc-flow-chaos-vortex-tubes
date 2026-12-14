/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState62
import ABCFlow.Leg8Data.Q2TangentState61
import ABCFlow.Leg8Trace.Q2Step61

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step61 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step61
  inputBox := box61
  outputBox := box62
  tubeBox := ![![⟨(90121250107519 : ℚ) / 144115188075855872, (188970591941231 : ℚ) / 288230376151711744⟩, ⟨(-702405721518151 : ℚ) / 1152921504606846976, (-661323742348055 : ℚ) / 1152921504606846976⟩, ⟨(553619333603753 : ℚ) / 1152921504606846976, (289655893674767 : ℚ) / 576460752303423488⟩], ![⟨(3719815717324021 : ℚ) / 1152921504606846976, (1952609420666181 : ℚ) / 576460752303423488⟩, ⟨(-506745530737221 : ℚ) / 144115188075855872, (-1920341290622341 : ℚ) / 576460752303423488⟩, ⟨(3015099917948001 : ℚ) / 1152921504606846976, (400654485486519 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step61_accepted : step61.check = true := by
  apply step61.check_of_parts ABCFlow.Leg8Trace.Q2.step61_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
