/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2TangentState80
import ABCFlow.Leg6Data.Q2TangentState79
import ABCFlow.Leg6Trace.Q2Step79

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def step79 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q2.step79
  inputBox := box79
  outputBox := box80
  tubeBox := ![![⟨(-28480665854343 : ℚ) / 1152921504606846976, (-24148509283807 : ℚ) / 1152921504606846976⟩, ⟨(-3968690989017 : ℚ) / 72057594037927936, (-60834638406067 : ℚ) / 1152921504606846976⟩, ⟨(-6602328206301 : ℚ) / 288230376151711744, (-9663499014449 : ℚ) / 576460752303423488⟩], ![⟨(-202307853141803 : ℚ) / 1152921504606846976, (-159192319733621 : ℚ) / 1152921504606846976⟩, ⟨(-835727312930657 : ℚ) / 1152921504606846976, (-51484429490837 : ℚ) / 72057594037927936⟩, ⟨(-441110101153431 : ℚ) / 1152921504606846976, (-360064274530789 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step79_accepted : step79.check = true := by
  apply step79.check_of_parts ABCFlow.Leg6Trace.Q2.step79_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q2
