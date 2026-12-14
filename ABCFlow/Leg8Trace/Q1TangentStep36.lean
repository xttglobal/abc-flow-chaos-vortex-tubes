/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState37
import ABCFlow.Leg8Data.Q1TangentState36
import ABCFlow.Leg8Trace.Q1Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(11057729778237 : ℚ) / 576460752303423488, (25623160958925 : ℚ) / 1152921504606846976⟩, ⟨(-12588199596951 : ℚ) / 1152921504606846976, (-10285485821181 : ℚ) / 1152921504606846976⟩, ⟨(975914465571 : ℚ) / 72057594037927936, (17871569417033 : ℚ) / 1152921504606846976⟩], ![⟨(42491128263555 : ℚ) / 576460752303423488, (51917518698747 : ℚ) / 576460752303423488⟩, ⟨(-403803877287171 : ℚ) / 576460752303423488, (-401465388219257 : ℚ) / 576460752303423488⟩, ⟨(-662414990824231 : ℚ) / 1152921504606846976, (-640760778061543 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg8Trace.Q1.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
