/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState76
import ABCFlow.Leg6Data.Q0TangentState75
import ABCFlow.Leg6Trace.Q0Step75

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step75 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step75
  inputBox := box75
  outputBox := box76
  tubeBox := ![![⟨(-1597252314439 : ℚ) / 36028797018963968, (-21424554291289 : ℚ) / 576460752303423488⟩, ⟨(-20007752458701 : ℚ) / 288230376151711744, (-72964017326615 : ℚ) / 1152921504606846976⟩, ⟨(763297329103 : ℚ) / 288230376151711744, (6841620127739 : ℚ) / 576460752303423488⟩], ![⟨(-418073199159585 : ℚ) / 1152921504606846976, (-340184622930153 : ℚ) / 1152921504606846976⟩, ⟨(-940238434500947 : ℚ) / 1152921504606846976, (-441655868054409 : ℚ) / 576460752303423488⟩, ⟨(-106790796977251 : ℚ) / 1152921504606846976, (1237173951291 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step75_accepted : step75.check = true := by
  apply step75.check_of_parts ABCFlow.Leg6Trace.Q0.step75_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
