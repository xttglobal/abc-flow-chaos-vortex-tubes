/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState89
import ABCFlow.Leg6Data.Q0TangentState88
import ABCFlow.Leg6Trace.Q0Step88

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step88 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step88
  inputBox := box88
  outputBox := box89
  tubeBox := ![![⟨(-15145446483521 : ℚ) / 1152921504606846976, (-14661996904973 : ℚ) / 1152921504606846976⟩, ⟨(-15145926767799 : ℚ) / 288230376151711744, (-60183343977491 : ℚ) / 1152921504606846976⟩, ⟨(-32537312518241 : ℚ) / 576460752303423488, (-61678078307409 : ℚ) / 1152921504606846976⟩], ![⟨(-3633944961077 : ℚ) / 576460752303423488, (5424018014183 : ℚ) / 1152921504606846976⟩, ⟨(-979620767895535 : ℚ) / 1152921504606846976, (-956137969660805 : ℚ) / 1152921504606846976⟩, ⟨(-879358689107955 : ℚ) / 1152921504606846976, (-421607185972337 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step88_accepted : step88.check = true := by
  apply step88.check_of_parts ABCFlow.Leg6Trace.Q0.step88_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
