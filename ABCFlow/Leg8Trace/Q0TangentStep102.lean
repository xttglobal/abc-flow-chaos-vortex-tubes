/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState103
import ABCFlow.Leg8Data.Q0TangentState102
import ABCFlow.Leg8Trace.Q0Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-192786370141557 : ℚ) / 1152921504606846976, (-159919525398319 : ℚ) / 1152921504606846976⟩, ⟨(-954116245772065 : ℚ) / 1152921504606846976, (-845505188334811 : ℚ) / 1152921504606846976⟩, ⟨(-512747906069609 : ℚ) / 576460752303423488, (-914343732731567 : ℚ) / 1152921504606846976⟩], ![⟨(-545928633646505 : ℚ) / 1152921504606846976, (-424763327746189 : ℚ) / 1152921504606846976⟩, ⟨(-101044844416835 : ℚ) / 36028797018963968, (-2852598789763873 : ℚ) / 1152921504606846976⟩, ⟨(-1683501361994821 : ℚ) / 576460752303423488, (-2983296312022387 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg8Trace.Q0.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
