/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState179
import ABCFlow.Leg6Data.Q0TangentState178
import ABCFlow.Leg6Trace.Q0Step178

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step178 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step178
  inputBox := box178
  outputBox := box179
  tubeBox := ![![⟨(-7429968045603 : ℚ) / 36028797018963968, (-191310065902425 : ℚ) / 1152921504606846976⟩, ⟨(28222710390925 : ℚ) / 576460752303423488, (123252526618271 : ℚ) / 1152921504606846976⟩, ⟨(394170795813143 : ℚ) / 1152921504606846976, (418597764965327 : ℚ) / 1152921504606846976⟩], ![⟨(682756998429513 : ℚ) / 1152921504606846976, (424110549744351 : ℚ) / 576460752303423488⟩, ⟨(-259599949130623 : ℚ) / 1152921504606846976, (-16567663485919 : ℚ) / 576460752303423488⟩, ⟨(-1177416165035579 : ℚ) / 1152921504606846976, (-1042052372791311 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step178_accepted : step178.check = true := by
  apply step178.check_of_parts ABCFlow.Leg6Trace.Q0.step178_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
