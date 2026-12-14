/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState35
import ABCFlow.Leg8Data.Q0TangentState34
import ABCFlow.Leg8Trace.Q0Step34

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step34 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step34
  inputBox := box34
  outputBox := box35
  tubeBox := ![![⟨(4145421938533 : ℚ) / 288230376151711744, (9572457112819 : ℚ) / 576460752303423488⟩, ⟨(-4195443998669 : ℚ) / 576460752303423488, (-849833994885 : ℚ) / 144115188075855872⟩, ⟨(6048666949361 : ℚ) / 576460752303423488, (13722070453939 : ℚ) / 1152921504606846976⟩], ![⟨(54728452728819 : ℚ) / 1152921504606846976, (68991339531415 : ℚ) / 1152921504606846976⟩, ⟨(-800649177335821 : ℚ) / 1152921504606846976, (-396292847005517 : ℚ) / 576460752303423488⟩, ⟨(-344366815024051 : ℚ) / 576460752303423488, (-42337837483165 : ℚ) / 72057594037927936⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step34_accepted : step34.check = true := by
  apply step34.check_of_parts ABCFlow.Leg8Trace.Q0.step34_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
