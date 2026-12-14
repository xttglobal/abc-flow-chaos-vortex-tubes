/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q0TangentState102
import ABCFlow.Leg2Data.Q0TangentState101
import ABCFlow.Leg2Trace.Q0Step101

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q0

def step101 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg2Trace.Q0.step101
  inputBox := box101
  outputBox := box102
  tubeBox := ![![⟨(-94836057914047 : ℚ) / 576460752303423488, (-162767454850357 : ℚ) / 1152921504606846976⟩, ⟨(-907375051894315 : ℚ) / 1152921504606846976, (-406370071833421 : ℚ) / 576460752303423488⟩, ⟨(-969711978820179 : ℚ) / 1152921504606846976, (-437155664419209 : ℚ) / 576460752303423488⟩], ![⟨(-632319820348251 : ℚ) / 1152921504606846976, (-516736131143755 : ℚ) / 1152921504606846976⟩, ⟨(-874698469890911 : ℚ) / 288230376151711744, (-3119911272005915 : ℚ) / 1152921504606846976⟩, ⟨(-906779372460715 : ℚ) / 288230376151711744, (-3250509498447905 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step101_accepted : step101.check = true := by
  apply step101.check_of_parts ABCFlow.Leg2Trace.Q0.step101_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg2Tangent.Q0
