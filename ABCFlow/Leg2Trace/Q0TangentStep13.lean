/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState14
import ABCFlow.Leg2Data.Q0TangentState13
import ABCFlow.Leg2Trace.Q0Step13

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step13 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step13
  inputBox := box13
  outputBox := box14
  tubeBox := ![![⟨(92522939961 : ℚ) / 144115188075855872, (934683421129 : ℚ) / 1152921504606846976⟩, ⟨(-425879943389 : ℚ) / 576460752303423488, (-706924058571 : ℚ) / 1152921504606846976⟩, ⟨(716723410013 : ℚ) / 576460752303423488, (190027550247 : ℚ) / 144115188075855872⟩], ![⟨(-46905370328291 : ℚ) / 288230376151711744, (-82067036262527 : ℚ) / 576460752303423488⟩, ⟨(-351014041388769 : ℚ) / 1152921504606846976, (-324156335636101 : ℚ) / 1152921504606846976⟩, ⟨(-157922345225279 : ℚ) / 576460752303423488, (-143815750866845 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step13_accepted : step13.check = true := by
  apply step13.check_of_parts ABCFlow.Leg2Trace.Q0.step13_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
