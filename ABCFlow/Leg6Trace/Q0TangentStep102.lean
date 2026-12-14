/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState103
import ABCFlow.Leg6Data.Q0TangentState102
import ABCFlow.Leg6Trace.Q0Step102

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step102 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step102
  inputBox := box102
  outputBox := box103
  tubeBox := ![![⟨(-9803141309223 : ℚ) / 144115188075855872, (-67258602450713 : ℚ) / 1152921504606846976⟩, ⟨(-2268713866197 : ℚ) / 144115188075855872, (-8084153548843 : ℚ) / 1152921504606846976⟩, ⟨(-105220739127965 : ℚ) / 1152921504606846976, (-49862089836657 : ℚ) / 576460752303423488⟩], ![⟨(262075332015585 : ℚ) / 1152921504606846976, (311466345246403 : ℚ) / 1152921504606846976⟩, ⟨(-548200635992977 : ℚ) / 576460752303423488, (-542298573873165 : ℚ) / 576460752303423488⟩, ⟨(-710920185027407 : ℚ) / 1152921504606846976, (-642641945261049 : ℚ) / 1152921504606846976⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step102_accepted : step102.check = true := by
  apply step102.check_of_parts ABCFlow.Leg6Trace.Q0.step102_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
