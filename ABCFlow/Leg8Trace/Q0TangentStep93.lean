/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0TangentState94
import ABCFlow.Leg8Data.Q0TangentState93
import ABCFlow.Leg8Trace.Q0Step93

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def step93 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q0.step93
  inputBox := box93
  outputBox := box94
  tubeBox := ![![⟨(-206600346622885 : ℚ) / 1152921504606846976, (-167841931019371 : ℚ) / 1152921504606846976⟩, ⟨(-1161762096686869 : ℚ) / 1152921504606846976, (-1055591516444435 : ℚ) / 1152921504606846976⟩, ⟨(-1196527887046389 : ℚ) / 1152921504606846976, (-1092242022504255 : ℚ) / 1152921504606846976⟩], ![⟨(-10997865950487 : ℚ) / 18014398509481984, (-292410392854237 : ℚ) / 576460752303423488⟩, ⟨(-984403436952077 : ℚ) / 288230376151711744, (-3566905215617295 : ℚ) / 1152921504606846976⟩, ⟨(-1949834265570095 : ℚ) / 576460752303423488, (-110175470262285 : ℚ) / 36028797018963968⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step93_accepted : step93.check = true := by
  apply step93.check_of_parts ABCFlow.Leg8Trace.Q0.step93_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q0
