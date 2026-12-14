/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0TangentState21
import ABCFlow.Leg3Data.Q0TangentState20
import ABCFlow.Leg3Trace.Q0Step20

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def step20 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg3Trace.Q0.step20
  inputBox := box20
  outputBox := box21
  tubeBox := ![![⟨(2168760844169 : ℚ) / 1152921504606846976, (2460383775611 : ℚ) / 1152921504606846976⟩, ⟨(-296517303809 : ℚ) / 1152921504606846976, (-279758305123 : ℚ) / 1152921504606846976⟩, ⟨(2306029410363 : ℚ) / 1152921504606846976, (2532045160499 : ℚ) / 1152921504606846976⟩], ![⟨(-18385578842025 : ℚ) / 288230376151711744, (-1933344171971 : ℚ) / 36028797018963968⟩, ⟨(-541091055942513 : ℚ) / 1152921504606846976, (-256678703613963 : ℚ) / 576460752303423488⟩, ⟨(-505964679027181 : ℚ) / 1152921504606846976, (-239469551285291 : ℚ) / 576460752303423488⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step20_accepted : step20.check = true := by
  apply step20.check_of_parts ABCFlow.Leg3Trace.Q0.step20_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg3Tangent.Q0
