/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0TangentState187
import ABCFlow.Leg6Data.Q0TangentState186
import ABCFlow.Leg6Trace.Q0Step186

/-! Both original N0 chart-direction derivatives through this physical step. -/

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def step186 : QuadraticTangentStepCertificate where
  position := ABCFlow.Leg6Trace.Q0.step186
  inputBox := box186
  outputBox := box187
  tubeBox := ![![⟨(-392717912826585 : ℚ) / 576460752303423488, (-642911945952751 : ℚ) / 1152921504606846976⟩, ⟨(-9034262308761 : ℚ) / 18014398509481984, (-440068770936361 : ℚ) / 1152921504606846976⟩, ⟨(742044576646969 : ℚ) / 1152921504606846976, (886120525055849 : ℚ) / 1152921504606846976⟩], ![⟨(1013987443699499 : ℚ) / 576460752303423488, (2564537758394241 : ℚ) / 1152921504606846976⟩, ⟨(1481423750079887 : ℚ) / 1152921504606846976, (1994394935194393 : ℚ) / 1152921504606846976⟩, ⟨(-177689963000769 : ℚ) / 72057594037927936, (-283658322349449 : ℚ) / 144115188075855872⟩]]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem step186_accepted : step186.check = true := by
  apply step186.check_of_parts ABCFlow.Leg6Trace.Q0.step186_accepted
  constructor
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel
  · intro j i
    fin_cases j <;> fin_cases i <;> decide +kernel

end ABCFlow.Leg6Tangent.Q0
