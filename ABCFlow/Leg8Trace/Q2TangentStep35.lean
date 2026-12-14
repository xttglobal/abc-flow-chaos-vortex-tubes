/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2TangentState36
import ABCFlow.Leg8Data.Q2TangentState35
import ABCFlow.Leg8Trace.Q2Step35

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def step35 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg8Trace.Q2.step35
  inputBox := box35
  outputBox := box36
  tubeBox := ![![⟨(4780506621051 : ℚ) / 288230376151711744, (22116724180797 : ℚ) / 1152921504606846976⟩, ⟨(-10286407316865 : ℚ) / 1152921504606846976, (-4186066167991 : ℚ) / 576460752303423488⟩, ⟨(6853053826417 : ℚ) / 576460752303423488, (7807866146057 : ℚ) / 576460752303423488⟩], ![⟨(8644099243963 : ℚ) / 144115188075855872, (42771181257027 : ℚ) / 576460752303423488⟩, ⟨(-100714214488247 : ℚ) / 144115188075855872, (-799453986085017 : ℚ) / 1152921504606846976⟩, ⟨(-21209947920567 : ℚ) / 36028797018963968, (-82793877785347 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step35_accepted : step35.check = true := by
  apply step35.check_of_parts ABCFlow.Leg8Trace.Q2.step35_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg8Tangent.Q2
