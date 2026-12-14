/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState101
import ABCFlow.Leg8Data.Q0TangentState100
import ABCFlow.Leg8Trace.Q0Step100

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step100 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step100
  inputBox := box100
  outputBox := box101
  tubeBox := ![![⟨(-245072674337391 : ℚ) / 1152921504606846976, (-218378488701849 : ℚ) / 1152921504606846976⟩, ⟨(-574255738882111 : ℚ) / 576460752303423488, (-261395211004339 : ℚ) / 288230376151711744⟩, ⟨(-1218233805253989 : ℚ) / 1152921504606846976, (-1117107758348119 : ℚ) / 1152921504606846976⟩], ![⟨(-739340228477875 : ℚ) / 1152921504606846976, (-633724167754561 : ℚ) / 1152921504606846976⟩, ⟨(-970783969387443 : ℚ) / 288230376151711744, (-3518211467977399 : ℚ) / 1152921504606846976⟩, ⟨(-999788599816091 : ℚ) / 288230376151711744, (-3644809236821381 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step100_accepted : step100.check = true := by
  apply step100.check_of_parts ABCFlow.Leg8Trace.Q0.step100_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
