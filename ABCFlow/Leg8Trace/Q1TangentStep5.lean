/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1TangentState6
import ABCFlow.Leg8Data.Q1TangentState5
import ABCFlow.Leg8Trace.Q1Step5

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def step5 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q1.step5
  inputBox := box5
  outputBox := box6
  tubeBox := ![![⟨(-327964404985 : ℚ) / 576460752303423488, (-538537606331 : ℚ) / 1152921504606846976⟩, ⟨(-2134534305569 : ℚ) / 1152921504606846976, (-2077174768135 : ℚ) / 1152921504606846976⟩, ⟨(523870239185 : ℚ) / 576460752303423488, (1211051676675 : ℚ) / 1152921504606846976⟩], ![⟨(-45600310028297 : ℚ) / 144115188075855872, (-351194987390443 : ℚ) / 1152921504606846976⟩, ⟨(-12635678119377 : ℚ) / 144115188075855872, (-27267170527327 : ℚ) / 576460752303423488⟩, ⟨(-96200850505289 : ℚ) / 1152921504606846976, (-37220818635475 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step5_accepted : step5.check = true := by
  apply step5.check_of_parts ABCFlow.Leg8Trace.Q1.step5_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q1
