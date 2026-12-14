/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2TangentState109
import ABCFlow.Leg2Data.Q2TangentState108
import ABCFlow.Leg2Trace.Q2Step108

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def step108 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q2.step108
  inputBox := box108
  outputBox := box109
  tubeBox := ![![⟨(-5195359868561 : ℚ) / 288230376151711744, (350580824935 : ℚ) / 576460752303423488⟩, ⟨(-196051045646149 : ℚ) / 576460752303423488, (-167166310381255 : ℚ) / 576460752303423488⟩, ⟨(-444397944690355 : ℚ) / 1152921504606846976, (-96770632004385 : ℚ) / 288230376151711744⟩], ![⟨(16379339912697 : ℚ) / 576460752303423488, (117582577605043 : ℚ) / 1152921504606846976⟩, ⟨(-766676391950527 : ℚ) / 576460752303423488, (-648577064160187 : ℚ) / 576460752303423488⟩, ⟨(-845596374558739 : ℚ) / 576460752303423488, (-734738089537569 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step108_accepted : step108.check = true := by
  apply step108.check_of_parts ABCFlow.Leg2Trace.Q2.step108_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q2
