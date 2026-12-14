/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState11
import ABCFlow.Leg8Data.Q0TangentState10
import ABCFlow.Leg8Trace.Q0Step10

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step10 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step10
  inputBox := box10
  outputBox := box11
  tubeBox := ![![⟨(96071628417 : ℚ) / 576460752303423488, (204379595641 : ℚ) / 576460752303423488⟩, ⟨(-745554705379 : ℚ) / 576460752303423488, (-1306221376687 : ℚ) / 1152921504606846976⟩, ⟨(722747942273 : ℚ) / 576460752303423488, (11683093003 : ℚ) / 9007199254740992⟩], ![⟨(-260687325217215 : ℚ) / 1152921504606846976, (-29309087919769 : ℚ) / 144115188075855872⟩, ⟨(-270651238929387 : ℚ) / 1152921504606846976, (-239814324447607 : ℚ) / 1152921504606846976⟩, ⟨(-58048966246239 : ℚ) / 288230376151711744, (-203329421628807 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step10_accepted : step10.check = true := by
  apply step10.check_of_parts ABCFlow.Leg8Trace.Q0.step10_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
