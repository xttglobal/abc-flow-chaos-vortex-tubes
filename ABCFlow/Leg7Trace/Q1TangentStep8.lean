/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q1TangentState9
import ABCFlow.Leg7Data.Q1TangentState8
import ABCFlow.Leg7Trace.Q1Step8

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q1

def step8 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg7Trace.Q1.step8
  inputBox := box8
  outputBox := box9
  tubeBox := ![![⟨(-54017481171 : ℚ) / 288230376151711744, (-24274679527 : ℚ) / 1152921504606846976⟩, ⟨(-1768288050661 : ℚ) / 1152921504606846976, (-402055893947 : ℚ) / 288230376151711744⟩, ⟨(1266280432559 : ℚ) / 1152921504606846976, (1326789815053 : ℚ) / 1152921504606846976⟩], ![⟨(-154269826395873 : ℚ) / 576460752303423488, (-283562781474971 : ℚ) / 1152921504606846976⟩, ⟨(-51969398894073 : ℚ) / 288230376151711744, (-170991643601711 : ℚ) / 1152921504606846976⟩, ⟨(-182858899434903 : ℚ) / 1152921504606846976, (-154434834497869 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step8_accepted : step8.check = true := by
  apply step8.check_of_parts ABCFlow.Leg7Trace.Q1.step8_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg7Tangent.Q1
