/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0TangentState37
import ABCFlow.Leg7Data.Q0TangentState36
import ABCFlow.Leg7Trace.Q0Step36

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def step36 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q0.step36
  inputBox := box36
  outputBox := box37
  tubeBox := ![![⟨(10102771405833 : ℚ) / 576460752303423488, (23371416118233 : ℚ) / 1152921504606846976⟩, ⟨(-2777547091685 : ℚ) / 288230376151711744, (-9080099147025 : ℚ) / 1152921504606846976⟩, ⟨(14250249708915 : ℚ) / 1152921504606846976, (16262497021123 : ℚ) / 1152921504606846976⟩], ![⟨(78760869645061 : ℚ) / 1152921504606846976, (48186679492749 : ℚ) / 576460752303423488⟩, ⟨(-874602044245105 : ℚ) / 1152921504606846976, (-433733000121355 : ℚ) / 576460752303423488⟩, ⟨(-738631079267439 : ℚ) / 1152921504606846976, (-360405651573405 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step36_accepted : step36.check = true := by
  apply step36.check_of_parts ABCFlow.Leg7Trace.Q0.step36_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q0
