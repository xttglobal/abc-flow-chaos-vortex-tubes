/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState18
import ABCFlow.Leg8Data.Q0TangentState17
import ABCFlow.Leg8Trace.Q0Step17

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step17 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step17
  inputBox := box17
  outputBox := box18
  tubeBox := ![![⟨(444905231679 : ℚ) / 288230376151711744, (2047281117075 : ℚ) / 1152921504606846976⟩, ⟨(-497229463057 : ℚ) / 1152921504606846976, (-405430909623 : ℚ) / 1152921504606846976⟩, ⟨(2165319373517 : ℚ) / 1152921504606846976, (2358790051849 : ℚ) / 1152921504606846976⟩], ![⟨(-56218520071285 : ℚ) / 576460752303423488, (-96436500391673 : ℚ) / 1152921504606846976⟩, ⟨(-459266955816997 : ℚ) / 1152921504606846976, (-215854556041391 : ℚ) / 576460752303423488⟩, ⟨(-426620677938963 : ℚ) / 1152921504606846976, (-199563450052333 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step17_accepted : step17.check = true := by
  apply step17.check_of_parts ABCFlow.Leg8Trace.Q0.step17_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
