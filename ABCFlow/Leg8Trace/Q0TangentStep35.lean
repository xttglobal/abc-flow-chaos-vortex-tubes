/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState36
import ABCFlow.Leg8Data.Q0TangentState35
import ABCFlow.Leg8Trace.Q0Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(19136601261363 : ℚ) / 1152921504606846976, (22134226536665 : ℚ) / 1152921504606846976⟩, ⟨(-5150531418565 : ℚ) / 576460752303423488, (-4192062100057 : ℚ) / 576460752303423488⟩, ⟨(6858077735551 : ℚ) / 576460752303423488, (7814007159081 : ℚ) / 576460752303423488⟩], ![⟨(17180092843155 : ℚ) / 288230376151711744, (21261859749119 : ℚ) / 288230376151711744⟩, ⟨(-804356221633995 : ℚ) / 1152921504606846976, (-399091963622901 : ℚ) / 576460752303423488⟩, ⟨(-338939888792913 : ℚ) / 576460752303423488, (-661500213031641 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg8Trace.Q0.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
